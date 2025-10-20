import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
    providedIn: 'root'
})
export class ConferenceService {
    private apiUrl = 'http://localhost:8888/CONFERENCE-SERVICE/api/conferences';

    constructor(private http: HttpClient) { }

    getAllConferences(): Observable<any> {
        return this.http.get(this.apiUrl);
    }
}
