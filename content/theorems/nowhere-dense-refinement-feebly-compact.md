---
name: 'Feeble compactness in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: feebly-compact
status: lean
lean: TopologyByExample.NowhereDenseRefinement.feeblyCompact_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [feebly compact](../properties/feebly-compact.md)
if and only if $X$ is.

## Proof

If the refinement is feebly compact, then every sequence of
nonempty original open sets admits a point whose refined neighbourhoods
meet infinitely many terms. Its original neighbourhoods do too.

Conversely, suppose $X$ is feebly compact and let $V_n$ be nonempty
refined open sets. Their original interiors are nonempty. Choose
$x$ whose every original neighbourhood meets infinitely many of these
interiors. For each refined neighbourhood of $x$ choose a basic one
$U\setminus E$ inside it. Whenever $U$ meets $\operatorname{int}_X V_n$,
the intersection contains a point outside the nowhere dense set $E$.
Thus $U\setminus E$ meets infinitely many $V_n$. $\blacksquare$
