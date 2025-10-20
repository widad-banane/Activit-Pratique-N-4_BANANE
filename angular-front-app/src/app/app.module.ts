import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { HttpClientModule } from '@angular/common/http';
import { AppRoutingModule } from './app-routing.module';
import { AppComponent } from './app.component';
import { KeynotesComponent } from './keynotes/keynotes.component';
import { ConferencesComponent } from './conferences/conferences.component';

@NgModule({
  declarations: [
    AppComponent,
    KeynotesComponent,
    ConferencesComponent
  ],
  imports: [
    BrowserModule,
    AppRoutingModule,
    HttpClientModule
  ],
  providers: [],
  bootstrap: [AppComponent]
})
export class AppModule { }
