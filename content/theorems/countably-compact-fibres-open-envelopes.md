---
name: Countably compact fibres over spaces in which every subset is a $G_\delta$
kind: general
concerns:
  properties:
  - countably-compact
  - countably-metacompact
status: lean
lean: TopologyByExample.countablyMetacompact_of_countablyCompact_fibres
---
## Statement

Suppose $f:X\to Y$ is continuous, every fibre is
[countably compact](../properties/countably-compact.md) and every
subset of $Y$ is $G_\delta$. Then $X$ is
[countably metacompact](../properties/countably-metacompact.md).

## Proof

Take decreasing closed sets $F_n$ with empty intersection. Their
images have empty intersection too. Indeed the increasing open sets
$X\setminus F_n$ cover each fibre, so one of them contains that fibre
by countable compactness. Write $f(F_n)=\bigcap_m G_{n,m}$ with
$G_{n,m}$ open. List the pairs $(n,m)$ by increasing sum, starting
from position $0$. At position $k$ take $f^{-1}(G_{n,m})$. This
contains $F_k$ since $k\ge n$, and the intersection of all these
open sets is empty. The [open envelope criterion](countably-metacompact-open-envelopes-converse.md)
now gives the result.
$\blacksquare$
