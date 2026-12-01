---
name: A nondegenerate continuum embedded in the line is an arc
kind: general
status: lean
lean: TopologyByExample.exists_homeomorph_unitInterval_of_injective_real
---
## Statement

If a nondegenerate compact connected space admits a continuous injective
map into $\mathbb R$, then it is homeomorphic to $[0,1]$.

## Proof

The image is nonempty, compact and connected, so it is a closed bounded
interval $[a,b]$. Injectivity and nondegeneracy give $a<b$. The map is a
continuous bijection from a compact space onto a Hausdorff space, hence
a homeomorphism onto $[a,b]$. Composing with $t\mapsto(t-a)/(b-a)$ gives
the required homeomorphism. $\blacksquare$
