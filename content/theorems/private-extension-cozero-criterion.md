---
name: Cozero complements and closed cozero sets in private extensions
kind: general
concerns:
  properties: [cozero-complemented]
  operators: [private-extension]
status: lean
lean: TopologyByExample.PrivateExtension.cozero_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[cozero complemented](../properties/cozero-complemented.md) if and only
if every cozero set in $X$ is closed.

## Proof

Write $\pi$ for the projection onto $X$. Each leaf specialises to
its original point, so a continuous real function has the same
value at all three points of each fibre. The cozero sets upstairs
are therefore precisely the inverse images of cozero sets in $X$.

Suppose the private extension is cozero complemented. For each
cozero set $U$ in $X$, choose a cozero set $\pi^{-1}(V)$ disjoint
from $\pi^{-1}(U)$ with dense union. Every leaf is isolated, so
the union contains every leaf. Thus $U\cup V=X$, and $U$ is closed
since its complement $V$ is open.

Conversely, if all cozero sets in $X$ are closed, their inverse
images are clopen. The complement of a clopen set is cozero, as
witnessed by its characteristic function. $\blacksquare$
