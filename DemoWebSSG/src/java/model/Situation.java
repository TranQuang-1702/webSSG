/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author ASUS
 */
public class Situation {
    private int id;
    private String content;
    private String imageUrl;
    private int isEnding;
    private int healthScore; // Cột mới thêm
    private int storyId;

    public Situation() {}

    public Situation(int id, String content, String imageUrl, int isEnding, int healthScore) {
        this.id = id;
        this.content = content;
        this.imageUrl = imageUrl;
        this.isEnding = isEnding;
        this.healthScore = healthScore;
    }

    public Situation(int id, String content, String imageUrl, int isEnding, int healthScore, int storyId) {
        this.id = id;
        this.content = content;
        this.imageUrl = imageUrl;
        this.isEnding = isEnding;
        this.healthScore = healthScore;
        this.storyId = storyId;
    }
    

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public int getIsEnding() {
        return isEnding;
    }

    public void setIsEnding(int isEnding) {
        this.isEnding = isEnding;
    }

    public int getStoryId() {
        return storyId;
    }

    public void setStoryId(int storyId) {
        this.storyId = storyId;
    }


    public int getHealthScore() {
        return healthScore;
    }

    public void setHealthScore(int healthScore) {
        this.healthScore = healthScore;
    }

    
}
