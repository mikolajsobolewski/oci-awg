FROM amneziavpn/amneziawg-go:0.2.13

RUN apk add --no-cache sudo bash && \
  addgroup -g 1000 amneziawg && \
  adduser -u 1000 -G amneziawg -h /home/amneziawg -D amneziawg && \
  echo '%wheel ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/wheel && \
  adduser amneziawg wheel && \
  install -o amneziawg -g amneziawg -m 0700 -d /etc/amneziawg && \
  ln -s /etc/amneziawg /etc/wireguard 

COPY etc/ /etc/

USER amneziawg
WORKDIR /home/amneziawg
COPY entrypoint.sh /home/amneziawg/entrypoint.sh
CMD ["/bin/sh", "-c", "/home/amneziawg/entrypoint.sh"] 
