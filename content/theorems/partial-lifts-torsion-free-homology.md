---
name: Torsion-free homology of aspherical spaces with partial lifts of fundamental groups
kind: implication
hypotheses: [partial-lifts, aspherical]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.LiftedGroups.torsionFree
---
## Statement

Suppose $X$ is [aspherical](../properties/aspherical.md) and its
fundamental group at every basepoint admits
[partial lifts through a free group](../properties/partial-lifts.md).
Then $X$ has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

It suffices to consider [one path component](torsion-free-homology-of-path-components.md)
at a time. Passing to a path component preserves the homotopy groups
at its points, since based spheres of positive dimension and their
homotopies have path connected images. The component has zeroth
homology $\mathbb Z$ and
[vanishing homology above degree one](partial-lifts-higher-homology.md).
Its first homology is the [abelianisation](degree-one-hurewicz.md) of its fundamental group $G$.

Write $q:F(G)\to G$ for the free group projection and $\ell_S$ for
the partial lift associated to a finite set $S\subseteq G$. A formula
holds eventually if it holds for every $S$ containing some fixed
finite subset. Products and inverses of fixed elements are preserved
eventually, by applying the defining property also to $1\cdot 1$
and $a\cdot a^{-1}$.

Suppose $g^k\in[G,G]$ with $k>0$. Express $g^k$ as a finite product
of commutators. Eventually $\ell_S(g)^k=\ell_S(g^k)$ is a product
of commutators in $F(G)$, using the chosen expression. The
abelianisation of $F(G)$ is free abelian and hence torsion-free,
so $\ell_S(g)$ belongs to the commutator subgroup eventually.
Take such an $S$ containing $g$ and project by $q$ to get
$g\in[G,G]$. This proves torsion-freeness in degree one as well.
$\blacksquare$
