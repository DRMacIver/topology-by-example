---
name: Sequence limits among the limits of an ultrafilter
kind: general
concerns: {properties: [pseudoradial, countable-fan-tightness, lindelof]}
status: lean
lean: TopologyByExample.FanTightness.sequence_at_filter_limit
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Suppose an [ultrafilter](../glossary/filter-and-ultrafilter.md) $p$ converges to $x$ and contains $A\subseteq X$.
Let $L$ be the set of all limits of $p$.
If $\overline A\setminus L$ is [Lindelöf](../properties/lindelof.md),
then each open neighbourhood of $x$ contains a point of $L$
to which some sequence in $A$ converges.

## Proof

If $x\in\overline{\{z\}}$ for some $z\in A$, use the constant
sequence at $z$. Otherwise no finite subset of $A$ has $x$ in
its closure.

Each point outside $L$ has an open neighbourhood not belonging to $p$.
Choose countably many such open sets $V_i$ covering $\overline A\setminus L$,
adding empty sets if necessary. The sets
$$
A_n=A\setminus\bigcup_{i\le n}V_i
$$
belong to $p$, so each has $x$ in its closure. Choose finite
$D_n\subseteq A_n$ with $x\in\overline{\bigcup_n D_n}$.

Enumerate the union without repetitions. The resulting sequence
has cluster point $x$, since every neighbourhood of $x$ contains
infinitely many terms. Thus every open neighbourhood of $x$
contains a [subsequential limit](pseudoradial-cluster-subsequence.md).
Any such limit belongs to $\overline A$ and lies outside every
$V_i$, since only finitely many terms can belong to $V_i$.
It therefore belongs to $L$. $\blacksquare$
