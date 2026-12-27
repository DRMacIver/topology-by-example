---
name: Permutations of isolated points in Fréchet–Urysohn spaces
kind: general
concerns:
  properties: [frechet-urysohn, t2, has-isolated-point, countable-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.CountableDeletion.IsolatedActions.frechet_actions
---
## Statement

A [Hausdorff](../properties/t2.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space with infinitely
many isolated points has an uncountable, nonabelian homeomorphism group
containing an element of infinite order. All its
[point stabilizers](../properties/nontrivial-point-stabilizers.md) are
nontrivial.

## Proof

*Choosing the points.* Let $A$ be the set of isolated points. If $A$
is closed, put $S=A$. Otherwise take $p\in\overline A\setminus A$
and a sequence in $A$ converging to $p$. Let $S$ be its range, which
is infinite as finite subsets are closed. The set $S\cup\{p\}$ is
compact, hence closed. Every neighbourhood of $p$ contains all but
finitely many points of $S$.

*Extending permutations.* Extend any permutation of $S$ by fixing the
complement pointwise. The map is continuous at isolated points and
outside $\overline S$. If $S$ came from a sequence, continuity at $p$
follows too. Given an open neighbourhood $U$ of $p$, remove from $U$
the finitely many points of $S$ sent outside $U$. The result is a
neighbourhood mapped into $U$. The inverse is continuous by the same
argument.

*The group.* Swapping infinitely many disjoint pairs independently
gives uncountably many homeomorphisms. Two transpositions sharing just
one point fail to commute. Shifting a subset indexed by $\mathbb Z$
gives infinite order, fixing every point outside this subset. For any
point of the space a transposition of two other points of $S$ gives a
nonidentity homeomorphism fixing that point. $\blacksquare$
