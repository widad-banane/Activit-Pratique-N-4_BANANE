package ma.enset.conferenceservice.clients;

import ma.enset.conferenceservice.model.Keynote;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import io.github.resilience4j.circuitbreaker.annotation.CircuitBreaker;
import java.util.List;

@FeignClient(name = "keynote-service")
public interface KeynoteRestClient {
    @GetMapping("/api/keynotes/{id}")
    @CircuitBreaker(name = "keynoteService", fallbackMethod = "getDefaultKeynote")
    Keynote getKeynoteById(@PathVariable Long id);

    @GetMapping("/api/keynotes")
    @CircuitBreaker(name = "keynoteService", fallbackMethod = "getAllKeynotesFallback")
    List<Keynote> getAllKeynotes();

    default Keynote getDefaultKeynote(Long id, Exception exception) {
        Keynote keynote = new Keynote();
        keynote.setId(id);
        keynote.setNom("Unavailable");
        keynote.setPrenom("Unavailable");
        keynote.setEmail("unavailable@mail.com");
        return keynote;
    }

    default List<Keynote> getAllKeynotesFallback(Exception exception) {
        return List.of();
    }
}
