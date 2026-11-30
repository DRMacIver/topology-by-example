---
name: Locally homeomorphic to the real line
status: lean
lean: TopologyByExample.LineWithOrigins.exists_isOpen_homeomorph_real
order: 4
---
## Statement

Every point of the space has an open neighbourhood homeomorphic to the real line.

## Proof

Every point lies in a set $U_i$ obtained by
[removing every origin but $0_i$](removing-all-but-one-origin.md): a point $x \ne 0$ in all of
them, an origin $0_i$ in $U_i$. Each $U_i$ is open and homeomorphic to the real line.
$\blacksquare$
