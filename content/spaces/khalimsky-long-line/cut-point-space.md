---
value: true
status: lean
lean: TopologyByExample.KhalimskyLongLine.cut
---
The two [connected rays](../khalimsky-omega-one-open/connected.md)
meet at $o$, so their union is connected. Each ray is closed in
the union, since zero is closed in the other ray. Removing $o$
separates the punctured rays.

On either ray, removing $\alpha>0$ separates the ordinals below
$\alpha$ from those above it. Indeed, for $\beta<\alpha$ the least
odd ordinal at least $\beta$ is at most $\alpha$. The initial
segment ending there is open. On the other side, take $\gamma=\alpha$
when $\alpha$ is even, and take its predecessor when $\alpha$ is
odd. The open final segment $(\gamma,\omega_1)$ gives exactly the
upper side after deleting $\alpha$.

Collapsing the opposite ray to $o$ maps the punctured space
continuously onto the disconnected punctured ray. Thus $\alpha$
cuts the whole space. $\blacksquare$
