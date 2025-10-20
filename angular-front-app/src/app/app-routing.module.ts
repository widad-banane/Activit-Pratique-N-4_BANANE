import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { KeynotesComponent } from './keynotes/keynotes.component';
import { ConferencesComponent } from './conferences/conferences.component';

const routes: Routes = [
  { path: 'keynotes', component: KeynotesComponent },
  { path: 'conferences', component: ConferencesComponent },
  { path: '', redirectTo: '/conferences', pathMatch: 'full' }
];

@NgModule({
  imports: [RouterModule.forRoot(routes)],
  exports: [RouterModule]
})
export class AppRoutingModule { }
