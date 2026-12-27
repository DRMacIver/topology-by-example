---
name: Blow-down away from the centre
kind: general
concerns: {properties: [compact, topological-manifold]}
status: lean
lean: TopologyByExample.BlowUp.down_over
---
## Statement

In the [blow-up of a point](blow-up-side.md), put $c=b(0)$.
The blow-down $d:B\to M$ is a homeomorphism over $M\setminus\{c\}$.

## Proof

Over $x\notin U$ the unique point is $(x,o)$. For
$x\in U\setminus\{c\}$ write $x=b(tu)$ with $0<t<1$ and
$\|u\|=1$. Injectivity on the interior determines $tu$, hence
both $t$ and $u$ and so the entire point. The map $d$ is closed
by compactness, and a restriction to the full preimage of a
subspace is still closed. $\blacksquare$
