---
name: Large subcontinua are invariant under bounded connected families of homeomorphisms
status: lean
lean: TopologyByExample.PseudoArcConstruction.preserves_of_displacement
---
## Statement

Let $T$ be connected and let $h_c$ for $c\in T$ be homeomorphisms
of the pseudo-arc $P$ with both $(c,x)\mapsto h_c(x)$ and
$(c,x)\mapsto h_c^{-1}(x)$ continuous. Suppose $h_a$ is the
identity for some $a\in T$, and $d(x,h_c(x))\le r$ for every
$x\in P$ and $c\in T$. Then $h_c(B)=B$ for every $c$ and every
subcontinuum $B$ of diameter greater than $r$.

## Proof

The same displacement bound holds for the inverses by substituting
$h_c^{-1}(x)$ for $x$. Applying the
[coverage theorem](connected-families-displacement.md) to both
families gives $B\subseteq h_c(B)$ and $B\subseteq h_c^{-1}(B)$.
Together these imply the equality. $\blacksquare$
