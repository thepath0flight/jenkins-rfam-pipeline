pipeline {
    agent any

    stages {
        stage('Execute SQL') {
            steps {
                sh '''
                    mysql --user rfamro \
                      --host mysql-rfam-public.ebi.ac.uk \
                      --port 4497 \
                      --database Rfam \
                      < sql/rfam_query.sql
                '''
            }
        }
    }
}
