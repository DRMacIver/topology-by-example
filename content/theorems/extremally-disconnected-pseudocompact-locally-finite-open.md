---
name: Locally finite open families in extremally disconnected pseudocompact spaces
kind: general
concerns:
  properties: [extremally-disconnected, pseudocompact]
status: lean
lean: TopologyByExample.finite_nonempty_locallyFinite_open_of_extremallyDisconnected
---
## Statement

In an [extremally disconnected](../properties/extremally-disconnected.md)
[pseudocompact](../properties/pseudocompact.md) space, every locally finite
indexed family of open sets has only finitely many nonempty members,
counting indices.

## Proof

Otherwise choose a sequence $(U_n)$ of nonempty members with distinct
indices. Their closures are clopen and still locally finite, since an
open set meeting a closure meets the corresponding open set. Thus
$$f(x)=\sum_{n\ge 0} n\,\mathbf 1_{\overline{U_n}}(x)$$
is locally a finite sum of continuous functions. It is unbounded,
since $f(x)\ge n$ on $U_n$, contradicting pseudocompactness. $\blacksquare$
