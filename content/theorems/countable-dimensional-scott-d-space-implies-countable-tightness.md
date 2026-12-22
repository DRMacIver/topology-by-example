---
name: Countable tightness in countable-dimensional Scott d-spaces
kind: implication
hypotheses: [countable-dimensional, scott, d-space]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.ScottDimension.countablyTight
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) has
[countable tightness](../properties/countable-tightness.md).

## Proof

Use the specialisation order. Every chain is countable. Indeed, the
space is $T_0$, so each zero-dimensional subspace is Hausdorff and
meets the chain in at most one point.

For $A\subseteq X$ put
$$
C(A)=\bigcup\{\overline B:B\subseteq A,\ B\text{ countable}\}.
$$
This is a lower set. Every countable subset of $C(A)$ is contained in
the closure of a single countable subset of $A$, by taking the union of
countably many witnesses. Thus $C(A)$ contains the closures of all its
countable subsets.

*Directed suprema.* Let $D$ be nonempty and directed. Every countable
subset of $C(D)$ has an upper bound in $C(D)$. To see this, take a
countable subset of $D$ whose closure contains the given points. Add
one element of $D$ if necessary to make this subset nonempty and
enumerate it, allowing repetitions. Successively take an upper bound
in $D$ of the preceding bound and the next term. The resulting increasing
sequence has a supremum in its closure by the $d$-space property.
This supremum belongs to $C(D)$ and bounds the enumerated set, hence
also its closure.

Every chain in $C(D)$ is countable, so Zorn's lemma gives a maximal
element of $C(D)$. The upper bound property for pairs makes it a
greatest element. It bounds $D$, so $\sup D$ belongs to the lower
set $C(D)$.

*Closedness.* If $D$ is a nonempty directed subset of $C(A)$, we have
$\sup D\in C(D)\subseteq C(A)$. Thus $C(A)$ is Scott closed. Since it
contains $A$ and lies in $\overline A$, it equals $\overline A$.
$\blacksquare$

## Notes

Such a space is [sequential](countable-tightness-scott-implies-sequential.md).
If it is also a [$C$-space](../properties/c-space.md), it is
[first countable](countable-tightness-c-space-implies-first-countable.md).
