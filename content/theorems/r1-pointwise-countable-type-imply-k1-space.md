---
name: R₁ spaces of pointwise countable type are compactly coherent
kind: implication
hypotheses: [r1, pointwise-countable-type]
conclusion: k1-space
status: lean
lean: TopologyByExample.PointwiseCountableType.coherent_of_r1
---
## Statement

Every [R₁](../properties/r1.md) space
[of pointwise countable type](../properties/pointwise-countable-type.md)
is [compactly coherent](../properties/k1-space.md).

## Proof

Suppose $A$ is relatively closed on every compact subspace and
$x\in\overline A\setminus A$. Take a compact set $K$ containing $x$
with a countable outer base of open sets $B_n$, made decreasing by
successive finite intersections.

The set $K\cap A$ is closed in $K$, hence compact. Its relative
complement in $K$ is the trace of an open neighbourhood of $x$.
Thus $x$ is distinguishable from each point of $K\cap A$. By R₁,
each such point has an open neighbourhood disjoint from some open
neighbourhood of $x$. Take a finite subcover of $K\cap A$ and
intersect the corresponding neighbourhoods of $x$ to obtain an
open set $V$ containing $x$ with $\overline V\cap K\cap A=\varnothing$.

Choose $a_n\in A\cap V\cap B_n$. The set
$L=K\cup\{a_n:n\in\mathbb N\}$ is compact. Indeed, finitely many
members of any open cover suffice on $K$. Their union contains
some $B_n$ and hence all but finitely many terms.

Now $L\cap A\cap\overline V$ is closed in $L$ and misses $K$.
Its complement in $L$ is the trace of an open set containing $K$.
This open set must contain some $B_n$ and thus $a_n$, contradicting
$a_n\in L\cap A\cap\overline V$. $\blacksquare$

The [Arens–Fort space with a second limit point](../spaces/split-arens-fort-space/index.md)
shows that $k_1$-Hausdorffness cannot replace R₁. It is
[of countable type](../spaces/split-arens-fort-space/countable-type.md),
hence [of pointwise countable type](countable-type-implies-pointwise-countable-type.md),
and [each compact subspace is Hausdorff](../spaces/split-arens-fort-space/k1-hausdorff.md).
Yet it [fails compact coherence](../spaces/split-arens-fort-space/k1-space.md).
