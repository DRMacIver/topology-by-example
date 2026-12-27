---
name: Rigidity of the identity in uniformly equicontinuous connected families
status: lean
lean: TopologyByExample.PseudoArcConstruction.identity_of_family
---
## Statement

Let $T$ be connected and $H:T\times P\to P$ continuous. Suppose
the maps $H_b=H(b,\cdot)$ are uniformly equicontinuous. Thus for
each $\eta>0$ there is a $\delta>0$ such that $d(s,t)<\delta$
implies $d(H_b(s),H_b(t))<\eta$ for every $b\in T$. If one $H_b$
is the identity of the pseudo-arc, then all are.

## Proof

Suppose some $H_c$ moves a point. Applying the
[moving subcontinuum lemma](moving-a-subcontinuum.md) with both
maps equal to $H_c$ gives a subcontinuum $B$ of diameter greater
than $8\eta$ whose image under $H_c$ is at distance at least $\eta$
from $B$. Take the corresponding $\delta$ from uniform equicontinuity
and decrease it if necessary so $\delta\le\eta$.

Choose a [local fold](local-fold.md) in $B$ at these scales.
The [family argument](folded-families.md) gives a continuous
logarithm on the diagonal component for the field of each map.
At the identity this contradicts the [winding obstruction](fold-winding.md).
$\blacksquare$
