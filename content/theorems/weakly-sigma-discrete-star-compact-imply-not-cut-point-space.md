---
name: A weakly σ-discrete star-compact space cannot consist of cut points
kind: implication
hypotheses: [weakly-sigma-discrete, star-compact]
conclusion: ~cut-point-space
status: lean
lean: TopologyByExample.CutPointSpace.not_of_weaklySigmaDiscrete_starCompact
---
## Statement

No [weakly σ-discrete](../properties/weakly-sigma-discrete.md)
[star-compact](../properties/star-compact.md) space is a
[cut-point space](../properties/cut-point-space.md).

## Proof

Suppose otherwise. Take the [chain of closed sides](cut-point-space-disjoint-bands.md)
$\mathcal C$ and write $X=\bigcup_n D_n$ for discrete sets $D_n$
with $C_n=\bigcup_{i<n}D_i$ closed for each $n$.

Some $C_n$ meets every member of $\mathcal C$. Otherwise choose
$F_n\in\mathcal C$ missing $C_n$. A
[common lower bound](nested-closed-sets-star-compact-countable-bound.md)
for the $F_n$ would miss all of $X$.

Take the first such initial segment, say $C_{k+1}$, and choose
$G\in\mathcal C$ missing $C_k$. Then $G\cap C_{k+1}$ is closed
and lies in the discrete set $D_k$. It meets every member $F$ of
$\mathcal C$ since $C_{k+1}$ meets the smaller of $G$ and $F$.
This contradicts the
[closed discrete obstruction](nested-closed-sets-star-compact-discrete.md). $\blacksquare$
