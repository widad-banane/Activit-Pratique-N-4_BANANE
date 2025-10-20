import { Component, OnInit } from '@angular/core';
import { ConferenceService } from '../services/conference.service';

@Component({
  selector: 'app-conferences',
  templateUrl: './conferences.component.html',
  styleUrls: ['./conferences.component.css']
})
export class ConferencesComponent implements OnInit {
  conferences: any;

  constructor(private conferenceService: ConferenceService) { }

  ngOnInit(): void {
    this.conferenceService.getAllConferences().subscribe({
      next: (data) => {
        this.conferences = data;
      },
      error: (err) => {
        console.log(err);
      }
    });
  }
}
