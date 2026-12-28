---
name: Endomorphisms of the permuted power of the triangle fibre product
kind: general
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.classify
---
## Statement

Let $G=\Gamma^L\rtimes\Gamma$ be the
[permuted power](permuted-power-perfect.md), with projection
$p\colon G\to\Gamma$. Every endomorphism $F$ of $G$ is inner
or factors through $p$.

## Proof

*Maps into a single copy.* The group $\Gamma$ has trivial centre.
Indeed its projections onto the two even triangle groups are
surjective. Each group is perfect, so a central element in
either group is trivial by the
[commuting normal subgroups theorem](triangle-group-commuting.md)
applied to that element twice. Also $\Gamma$ is nontrivial,
since it maps onto $A_{17}$.

A homomorphism $G\to\Gamma$ restricts on each coordinate
of $N=\Gamma^L$ to a [trivial or inner endomorphism](triangle-fibre-product-endomorphisms.md).
If one restriction is nontrivial then all are, since the
coordinates are conjugate in $G$. They would all be onto,
and the images of distinct coordinates commute. This would
make $\Gamma$ abelian, a contradiction. Thus every such
homomorphism factors through $p$.

*The quotient.* In particular $pF=\alpha p$ for an endomorphism
$\alpha$ of $\Gamma$. If $\alpha$ is trivial then $F$ takes values
in $N$ and every coordinate factors through $p$. Otherwise
$\alpha$ is inner. Composing $F$ with an inner automorphism of $G$,
we may assume $pF=p$.

*The coordinates.* Now $F$ restricts to an endomorphism of $N$.
At each output coordinate at most one input coordinate can act
nontrivially, again because two commuting surjections would make
$\Gamma$ abelian. Each nontrivial restriction is inner.
For $g\in\Gamma$ write $F(1,g)=(a_g,g)$. Then
$$
F(g\cdot n)=a_g\,(g\cdot F(n))\,a_g^{-1}
\qquad(n\in N).
$$
Hence the set of nontrivial output coordinates is invariant under
$A_{17}$. If it is empty then $F$ kills $N$, as required.
Otherwise it is all of $L$ and the function assigning each output
its unique active input commutes with every permutation in $A_{17}$.
It is the identity, since the stabilizer of each letter fixes
only that letter.

Conjugating by a tuple in $N$ now makes $F$ the identity on $N$
without changing $pF=p$. For each $z\in G$ the elements $F(z)$
and $z$ induce the same conjugation on $N$, since $F$ fixes both
$n$ and $znz^{-1}$ for every $n\in N$. Thus $z^{-1}F(z)$ lies
in the centre of $N$, which is trivial. This proves the assertion. $\blacksquare$
