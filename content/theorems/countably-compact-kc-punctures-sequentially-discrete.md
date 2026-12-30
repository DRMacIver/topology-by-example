---
name: 'A countably compact KC space is sequentially discrete exactly when every puncture is countably compact'
kind: general
concerns:
  properties: [countably-compact, kc-space, sequentially-discrete]
status: lean
lean: TopologyByExample.HalfLineBridges.Toronto.punctures_iff
---
## Statement

A [countably compact](../properties/countably-compact.md)
[KC space](../properties/kc-space.md) $X$ is
[sequentially discrete](../properties/sequentially-discrete.md)
if and only if $X\setminus\{x\}$ is countably compact for every $x\in X$.

## Proof

In a sequentially discrete space,
[deleting one point preserves countable compactness](sequentially-discrete-countably-compact-deletion.md).

Conversely, suppose $u_n\to x$ and infinitely many terms differ
from $x$. Pass to a subsequence avoiding $x$. By countable
compactness in the punctured space, the subsequence has a cluster
point $y\ne x$ there.

The singleton $\{y\}$ is compact and hence closed, so a tail of
the subsequence avoids $y$. The range of this tail together with
$x$ is compact by convergence and therefore closed by the KC
property. It must contain the cluster point $y$, a contradiction.
$\blacksquare$
