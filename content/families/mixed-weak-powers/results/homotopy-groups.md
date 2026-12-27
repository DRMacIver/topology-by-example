---
name: 'Positive homotopy groups'
order: 5
status: lean
lean: TopologyByExample.WeakProduct.Switch.trivial_homotopy
---
## Statement

If $G$ is contractible then $\pi_n(M(G,I,L),x)$ is trivial for
every basepoint $x$ and every $n\ge1$.

## Proof

A based map from a positive-dimensional sphere takes values in
the connected component of $x$. The
[contraction of that component](component-contractions.md)
fixes $x$ throughout, giving a based nullhomotopy. $\blacksquare$
