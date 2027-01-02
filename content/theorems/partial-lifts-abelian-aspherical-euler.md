---
name: 'Euler characteristic of aspherical spaces with abelian fundamental groups and partial lifts'
kind: implication
hypotheses: [partial-lifts, aspherical, path-connected, abelian-fundamental-group, '~trivial-first-homology']
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.LiftedGroups.euler_of_abelian
---
## Statement

Let $X$ be [aspherical](../properties/aspherical.md) and
[path connected](../properties/path-connected.md). Suppose its
[abelian fundamental groups](../properties/abelian-fundamental-group.md)
admit [partial lifts](../properties/partial-lifts.md).
If its [first integral homology](../properties/trivial-first-homology.md)
is nonzero, then $X$ has
[Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

The space is nonempty. Fix $x\in X$ and identify $H_1(X;\mathbb Z)$
with $\pi_1(X,x)$ by the [degree-one Hurewicz theorem](degree-one-hurewicz.md) and commutativity.
Every pair of elements generates a free group by
[local freeness](partial-lifts-locally-free.md). An abelian free group
is cyclic, so the two elements are integer multiples of a common one.

Clearing denominators expresses every rational first homology class
as a rational multiple of an integral class. Consequently any pair
of rational classes spans a space of dimension at most one.
The [higher integral homology vanishes](partial-lifts-higher-homology.md)
and hence so does the higher rational homology. If rational first
homology also vanished, rational acyclicity would give
[trivial integral first homology](partial-lifts-rationally-acyclic-trivial-first-homology.md).
Thus the only nonzero rational Betti numbers are $b_0=b_1=1$,
and their contributions cancel. $\blacksquare$
