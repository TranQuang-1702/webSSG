/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Services;

import dal.gameDAO;
import java.util.ArrayList;
import model.Choice;
import model.Situation;

/**
 *
 * @author ASUS
 */
public class GameServices {
    private gameDAO gameDao;

    public GameServices() {
        gameDao= new gameDAO();
    }
    
    public Situation getSituation(int id)
    {
        return gameDao.getSituationById(id);
    }
    
    public ArrayList<Choice> getChoiceBySituation(int situationId)
    {
        return gameDao.getChoicesBySituationId(situationId);
    }
    
    public ArrayList<Situation> getAllEnding(int storyID){
        return gameDao.getAllEndings(storyID);
    }
}
