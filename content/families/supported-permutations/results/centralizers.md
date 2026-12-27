---
name: 'Open centralizers'
order: 3
status: lean
lean: TopologyByExample.PointwisePerm.Data.central_open_iff
references:
  - source: banakh-guran-protasov-permutation-topologies
    locator: 'Proof of Theorem 5.3, arXiv p. 6'
---
## Statement

The centralizer $C(g)=\{f\in G:fg=gf\}$ is open if and only if
$g$ has finite support.

## Proof

*Finite support implies openness.* The permutations fixing
$\operatorname{supp}(g)$ pointwise commute with $g$, since their
supports are disjoint from its support. Thus $C(g)$ contains a
neighbourhood of the identity. Translates by members of $C(g)$
give neighbourhoods of all its points.

*Openness implies finite support.* Suppose $[1|_D]\subseteq C(g)$
for some finite $D$. If $x\notin D$ is moved by $g$, choose
$y\notin D\cup\{x,g(x)\}$. The transposition $(x\,y)$ belongs
to the cylinder. Its conjugate $(g(x)\,g(y))$ differs from it,
a contradiction. Hence $\operatorname{supp}(g)\subseteq D$. $\blacksquare$
