---
name: First homology of rationally acyclic spaces with partial lifts
kind: implication
hypotheses: [partial-lifts, rationally-acyclic]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.LiftedGroups.trivialFirstHomology_of_rationallyAcyclic
---
## Statement

Suppose $X$ is [rationally acyclic](../properties/rationally-acyclic.md)
and its fundamental groups admit
[partial lifts through a free group](../properties/partial-lifts.md).
Then $X$ has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

Every integral $1$-cycle bounds a rational $2$-chain. Clearing
denominators shows that some positive multiple of the cycle bounds
an integral chain. Thus $H_1(X;\mathbb Z)$ is a torsion group.

By the [degree-one Hurewicz theorem](degree-one-hurewicz.md) this group is the abelianisation
of $G=\pi_1(X,x)$, where $x$ is any basepoint. We show that the
abelianisation is torsion-free. Suppose $g^k$ is a product of
commutators for some $k>0$. Choose a partial lift to $F(G)$ on a
finite set containing $1$, all elements in this equality, their
inverses and all intermediate products. The lift respects the given
equality, including inverses by the equalities $aa^{-1}=1$.
Thus the $k$th power of the lift of $g$ lies in the commutator
subgroup of $F(G)$. The abelianisation of a free group is free
abelian, so the lift itself lies in the commutator subgroup.
Projecting to $G$ proves $g\in[G,G]$.

Hence $H_1(X;\mathbb Z)$ is both torsion and torsion-free, so it is
trivial. $\blacksquare$
