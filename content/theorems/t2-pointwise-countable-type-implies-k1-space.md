---
name: Hausdorff spaces of pointwise countable type are compactly coherent
kind: implication
hypotheses: [t2, pointwise-countable-type]
conclusion: k1-space
status: lean
lean: TopologyByExample.PointwiseCountableType.coherent
---
## Statement

Every [Hausdorff](../properties/t2.md) space
[of pointwise countable type](../properties/pointwise-countable-type.md)
is [compactly coherent](../properties/k1-space.md).

## Proof

Let $A$ be relatively closed on every compact subset and suppose
$x\in\overline A\setminus A$. Take a compact set $K$ through $x$ with
a decreasing countable outer base $(B_n)$ of open sets, obtained by
taking successive finite intersections. Choose an open set $U$ with
$K\cap U=K\setminus A$.
The set $K\setminus U$ is compact. Separate it from $x$ by disjoint
open sets to obtain an open neighbourhood $V$ of $x$ with
$K\cap\overline V\subseteq U$.

Pick $x_n\in A\cap V\cap B_n$.
The set $L=K\cup\{x_n:n\in\mathbb N\}$ is compact. Indeed, finitely many
members of any open cover cover $K$, hence their union contains some
$B_n$ and covers all but finitely many terms of the sequence.
Now $L\cap A\cap\overline V$ is relatively closed in $L$ and misses $K$.
Its relative complement is the trace of an open set containing $K$,
so this open set contains some $B_n$. Yet it misses $x_n$, a contradiction. $\blacksquare$
