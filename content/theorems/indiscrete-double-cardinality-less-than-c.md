---
name: An indiscrete double has cardinality less than $\mathfrak{c}$ iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.IndiscreteDouble.card_lt_continuum_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [has cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) if and only if $X$ does.

## Proof

Because $|X \times I_2| = 2 |X|$ and $\mathfrak{c}$ is infinite, $|X \times I_2| < \mathfrak{c}$ if and only if $|X| < \mathfrak{c}$. $\blacksquare$
