package ma.enset.conferenceservice;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.openfeign.EnableFeignClients;
import org.springframework.context.annotation.Bean;
import org.springframework.boot.CommandLineRunner;
import ma.enset.conferenceservice.entities.Conference;
import ma.enset.conferenceservice.repositories.ConferenceRepository;
import java.time.LocalDate;

@SpringBootApplication
@EnableFeignClients
public class ConferenceServiceApplication {
    public static void main(String[] args) {
        SpringApplication.run(ConferenceServiceApplication.class, args);
    }

    @Bean
    CommandLineRunner commandLineRunner(ConferenceRepository conferenceRepository) {
        return args -> {
            conferenceRepository.save(new Conference(null, "Big Data Analysis",
                    ma.enset.conferenceservice.entities.ConferenceType.COMMERCIALE,
                    java.sql.Date.valueOf(LocalDate.now()), 120, 150, 4.5, 1L, null));
            conferenceRepository.save(new Conference(null, "Microservices Architecture",
                    ma.enset.conferenceservice.entities.ConferenceType.ACADEMIQUE,
                    java.sql.Date.valueOf(LocalDate.now().plusDays(1)), 90, 200, 4.8, 2L, null));
            conferenceRepository.save(new Conference(null, "Cloud Native Java",
                    ma.enset.conferenceservice.entities.ConferenceType.COMMERCIALE,
                    java.sql.Date.valueOf(LocalDate.now().plusDays(2)), 60, 100, 4.2, 3L, null));
        };
    }
}
