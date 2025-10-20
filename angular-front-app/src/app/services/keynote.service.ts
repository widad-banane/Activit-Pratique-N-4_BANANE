import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
    providedIn: 'root'
})
export class KeynoteService {
    private apiUrl = 'http://localhost:8888/KEYNOTE-SERVICE/api/keynotes';

    constructor(private http: HttpClient) { }

    getAllKeynotes(): Observable<any> {
        return this.http.get(this.apiUrl);
    }
}
