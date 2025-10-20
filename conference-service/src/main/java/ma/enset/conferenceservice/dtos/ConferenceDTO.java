package ma.enset.conferenceservice.dtos;

import ma.enset.conferenceservice.entities.ConferenceType;
import ma.enset.conferenceservice.model.Keynote;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.Date;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ConferenceDTO {
    private Long id;
    private String titre;
    private ConferenceType type;
    private Date date;
    private int duree;
    private int inscrits;
    private double score;
    private Long keynoteId;
    private Keynote keynote;
    private List<ReviewDTO> reviews;
}
