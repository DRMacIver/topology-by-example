---
value: false
status: lean
lean: TopologyByExample.NovakSpace.not_scatteredSpace
---
## Proof

The nonempty subspace $P$ has no isolated points. Let $p\in P$ and let
$\widehat A=\{u:A\in u\}$ be a basic neighbourhood of $p$.
Because $p$ is nonprincipal, $A$ is infinite. Split a countably infinite
subset of $A$ into two disjoint infinite sets. At least one of them, say
$T$, does not belong to $p$.

Apply the construction to the principal ultrafilters on $T$. It gives a
point $q\in P$ in their closure. The closed set $\widehat T$ contains
these principal points, so $T\in q$. Thus $A\in q$ and $q\ne p$.
Every neighbourhood of $p$ therefore contains another point of $P$.
$\blacksquare$
