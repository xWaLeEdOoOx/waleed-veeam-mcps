# Build context layout (assembled by build.sh into ./sources/):
#   sources/waleed-vbr-mcp/   (repo)
#   sources/waleed-vone-mcp/  (repo)
FROM python:3.12-slim

COPY sources/waleed-vbr-mcp /opt/vbr
COPY sources/waleed-vone-mcp /opt/vone
RUN pip install --no-cache-dir /opt/vbr /opt/vone

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8801 8802

ENTRYPOINT ["/entrypoint.sh"]