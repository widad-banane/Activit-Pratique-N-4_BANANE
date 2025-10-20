import { Component, OnInit } from '@angular/core';
import { KeynoteService } from '../services/keynote.service';

@Component({
  selector: 'app-keynotes',
  templateUrl: './keynotes.component.html',
  styleUrls: ['./keynotes.component.css']
})
export class KeynotesComponent implements OnInit {
  keynotes: any;

  constructor(private keynoteService: KeynoteService) { }

  ngOnInit(): void {
    this.keynoteService.getAllKeynotes().subscribe({
      next: (data) => {
        this.keynotes = data;
      },
      error: (err) => {
        console.log(err);
      }
    });
  }
}
