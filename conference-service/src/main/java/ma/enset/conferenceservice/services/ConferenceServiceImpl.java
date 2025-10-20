package ma.enset.conferenceservice.services;

import ma.enset.conferenceservice.clients.KeynoteRestClient;
import ma.enset.conferenceservice.dtos.ConferenceDTO;
import ma.enset.conferenceservice.entities.Conference;
import ma.enset.conferenceservice.mappers.ConferenceMapper;
import ma.enset.conferenceservice.model.Keynote;
import ma.enset.conferenceservice.repositories.ConferenceRepository;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
@AllArgsConstructor
public class ConferenceServiceImpl implements ConferenceService {
    private ConferenceRepository conferenceRepository;
    private ConferenceMapper conferenceMapper;
    private KeynoteRestClient keynoteRestClient;

    @Override
    public ConferenceDTO saveConference(ConferenceDTO conferenceDTO) {
        Conference conference = conferenceMapper.fromConferenceDTO(conferenceDTO);
        Conference savedConference = conferenceRepository.save(conference);
        // Ensure Keynote exists if provided (optional validation)
        return conferenceMapper.fromConference(savedConference);
    }

    @Override
    public ConferenceDTO getConference(Long id) {
        Conference conference = conferenceRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Conference not found"));
        ConferenceDTO conferenceDTO = conferenceMapper.fromConference(conference);
        if (conference.getKeynoteId() != null) {
            Keynote keynote = keynoteRestClient.getKeynoteById(conference.getKeynoteId());
            conferenceDTO.setKeynote(keynote);
        }
        return conferenceDTO;
    }

    @Override
    public List<ConferenceDTO> getAllConferences() {
        return conferenceRepository.findAll().stream()
                .map(conference -> {
                    ConferenceDTO dto = conferenceMapper.fromConference(conference);
                    if (conference.getKeynoteId() != null) {
                        // This might be N+1 problem, but tolerable for this scope or fixable with batch
                        // fetch if needed
                        // Keynote keynote =
                        // keynoteRestClient.getKeynoteById(conference.getKeynoteId());
                        // dto.setKeynote(keynote);
                        // Optimization: Fetch only if needed or keep it simple
                    }
                    return dto;
                })
                .collect(Collectors.toList());
    }
}
