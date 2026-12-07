FROM ctfd/ctfd:3.8.5

ENV PATH="/opt/venv/bin:$PATH"
COPY ./plugin /opt/CTFd/CTFd/plugins/lab_manager
COPY ./plugin-tournaments /opt/CTFd/CTFd/plugins/hidden_tournaments
COPY ./theme/alfa /opt/CTFd/CTFd/themes/alfa
COPY ./theme/alfa/templates /opt/CTFd/CTFd/themes/malibu/templates
COPY ./theme/malibu /opt/CTFd/CTFd/themes/malibu
USER root
RUN cd /opt/CTFd/CTFd/themes/malibu/static && \
    ln -s ../../alfa/static/assets assets && \
    ln -s ../../alfa/static/webfonts webfonts && \
    ln -s ../../alfa/static/manifest.json manifest.json

USER 1001
EXPOSE 8000
ENTRYPOINT ["/opt/CTFd/docker-entrypoint.sh"]
