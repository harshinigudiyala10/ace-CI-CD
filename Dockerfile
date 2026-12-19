FROM ace-base:12

COPY --chown=aceuser:mqbrkrs CICD_APP /tmp/src/CICD_APP

RUN bash -c ". /opt/ibm/ace-12/server/bin/mqsiprofile \
 && ibmint package --input-path /tmp/src --output-bar-file /home/aceuser/CICD_APP.bar --project CICD_APP \
 && ibmint deploy --input-bar-file /home/aceuser/CICD_APP.bar --output-work-directory /home/aceuser/ace-server"

EXPOSE 7600 7800

CMD ["bash", "-c", ". /opt/ibm/ace-12/server/bin/mqsiprofile && exec IntegrationServer --work-dir /home/aceuser/ace-server"]
