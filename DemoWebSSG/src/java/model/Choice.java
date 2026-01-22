/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author ASUS
 */
public class Choice {
    private int id;
    private int currentSituationId;
    private String choiceText;
    private int nextSituationId;

    public Choice() {}

    public Choice(int id, int currentSituationId, String choiceText, int nextSituationId) {
        this.id = id;
        this.currentSituationId = currentSituationId;
        this.choiceText = choiceText;
        this.nextSituationId = nextSituationId;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getCurrentSituationId() {
        return currentSituationId;
    }

    public void setCurrentSituationId(int currentSituationId) {
        this.currentSituationId = currentSituationId;
    }

    public String getChoiceText() {
        return choiceText;
    }

    public void setChoiceText(String choiceText) {
        this.choiceText = choiceText;
    }

    public int getNextSituationId() {
        return nextSituationId;
    }

    public void setNextSituationId(int nextSituationId) {
        this.nextSituationId = nextSituationId;
    }
    
    
}
