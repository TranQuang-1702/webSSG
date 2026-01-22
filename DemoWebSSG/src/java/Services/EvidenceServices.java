/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Services;

import dal.evidenceDAO;
import model.Evidence;

/**
 *
 * @author ASUS
 */
public class EvidenceServices {
    private evidenceDAO evidenceDao;

    public EvidenceServices() {
        evidenceDao= new evidenceDAO();
    }
    
    public Evidence getEvidenceBySituation(int situationId)
    {
        return evidenceDao.getEvidenceBySituationId(situationId);
    }
}
