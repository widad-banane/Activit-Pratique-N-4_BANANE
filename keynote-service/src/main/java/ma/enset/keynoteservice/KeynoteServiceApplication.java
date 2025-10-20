package ma.enset.keynoteservice;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.boot.CommandLineRunner;
import ma.enset.keynoteservice.entities.Keynote;
import ma.enset.keynoteservice.repositories.KeynoteRepository;

@SpringBootApplication
public class KeynoteServiceApplication {
    public static void main(String[] args) {
        SpringApplication.run(KeynoteServiceApplication.class, args);
    }

    @Bean
    CommandLineRunner commandLineRunner(KeynoteRepository keynoteRepository) {
        return args -> {
            keynoteRepository.save(new Keynote(null, "Hassan", "El Houmi", "hassan@gmail.com", "DevOps Engineer"));
            keynoteRepository
                    .save(new Keynote(null, "Mohamed", "El Idrissi", "mohamed@gmail.com", "Software Architect"));
            keynoteRepository
                    .save(new Keynote(null, "Yassine", "Benjelloun", "yassine@gmail.com", "Big Data Engineer"));
        };
    }
}
