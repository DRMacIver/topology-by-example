---
name: Anticompact spaces of pointwise countable type are locally finite
kind: implication
hypotheses: [anticompact, pointwise-countable-type]
conclusion: locally-finite
status: lean
lean: TopologyByExample.PointwiseCountableType.locallyFinite
---
## Statement

Every [anticompact](../properties/anticompact.md) space
[of pointwise countable type](../properties/pointwise-countable-type.md)
is [locally finite](../properties/locally-finite.md).

## Proof

For each point $x$ choose a compact set $K$ containing $x$
with a decreasing outer base $(B_n)$ of open sets. Its saturation
$S=\bigcap_n B_n$ is compact, since finitely many members of any open
cover of $S$ cover $K$, so their union contains some $B_n$ and covers $S$.
Hence $S$ is finite.

If no $B_n$ is contained in $S$, choose $x_n\in B_n\setminus S$.
The set $K\cup\{x_n:n\in\mathbb N\}$ is compact. Indeed, finitely many
members of an open cover cover $K$, so their union contains some
$B_n$ and covers all but finitely many terms of the sequence.
Thus the sequence has finite range and some value occurs infinitely often.
This value lies in every $B_n$ by monotonicity, contradicting the choice
outside $S$. Therefore $S$ is a finite neighbourhood of $x$. $\blacksquare$
