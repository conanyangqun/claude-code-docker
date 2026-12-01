FROM node:20-slim

RUN useradd -m -u 1001 claude

RUN npm install -g @anthropic-ai/claude-code

ENV ANTHROPIC_BASE_URL=""

COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh


WORKDIR /workspace

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["claude"]
