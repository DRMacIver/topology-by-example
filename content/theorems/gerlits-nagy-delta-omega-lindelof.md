---
name: The Gerlits–Nagy δ property implies ω-Lindelöfness
kind: implication
hypotheses: [delta-space]
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.omegaLindelof
---
## Statement

A space with the [Gerlits–Nagy $\delta$ property](gerlits-nagy-delta.md)
is [$\omega$-Lindelöf](../properties/omega-lindelof.md).

## Proof

Given an open [$\omega$-cover](gamma-and-omega-covers.md) $\mathcal U$ of $X$,
let $\mathcal L$ consist of those $A\subseteq X$ for which some countable
subfamily of $\mathcal U$ contains a superset of each finite subset of $A$.
Every member of $\mathcal U$ belongs to $\mathcal L$.

For a sequence $(A_n)$ in $\mathcal L$, take the union of the witnessing
families. It is countable. Each finite subset of $\liminf_n A_n$ lies in
$A_n$ for all sufficiently large $n$, so some member of this union contains
it. Thus $\mathcal L$ is closed under lower limits. The $\delta$ property
gives $X\in\mathcal L$, as required. $\blacksquare$
