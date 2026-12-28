---
name: A star-compact space with a σ-locally finite π-base cannot consist of cut points
kind: implication
hypotheses: [sigma-locally-finite-pi-base, star-compact]
conclusion: ~cut-point-space
status: lean
lean: TopologyByExample.CutPointSpace.not_of_sigmaLocallyFinitePiBase_starCompact
---
## Statement

No [star-compact](../properties/star-compact.md) space with a
[σ-locally finite π-base](../properties/sigma-locally-finite-pi-base.md)
is a [cut-point space](../properties/cut-point-space.md).

## Proof

Suppose otherwise. Write the $\pi$-base as a union of locally finite
families $\mathcal B_n$, and take the [chain of closed sides](cut-point-space-disjoint-bands.md)
$\mathcal C$.

For each $F\in\mathcal C$ some $\pi$-base member has closure in
$\operatorname{int} F\setminus G$ for some $G\in\mathcal C$.
Indeed, choose
$$G\subsetneq L\subsetneq K\subsetneq H\subsetneq F$$
in the chain. The open set $\operatorname{int} H\setminus L$
contains $K\setminus L$ and its closure lies in
$H\setminus\operatorname{int} L\subseteq\operatorname{int}F\setminus G$.
Take a $\pi$-base member inside this open set.

A single family $\mathcal B_n$ works for all $F$.
Otherwise take $F_n$ witnessing failure for $\mathcal B_n$.
A [common lower bound](nested-closed-sets-star-compact-countable-bound.md)
of the $F_n$ would then witness failure for the entire $\pi$-base.

Now [choose disjoint open sets](nested-closed-sets-disjoint-bands.md),
each containing the closure of a member of $\mathcal B_n$ and each
missing some member of the chain, so every member of the chain contains
one of the chosen sets. Take all closures of members of $\mathcal B_n$
that are contained in the union of the chosen sets. The union of these
closures is closed by local finiteness and meets each chosen set. This contradicts the
[closed set obstruction](nested-closed-sets-star-compact.md). $\blacksquare$
