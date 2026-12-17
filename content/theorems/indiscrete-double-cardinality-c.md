---
name: An indiscrete double has cardinality equal to $\mathfrak{c}$ iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: cardinality-c
status: lean
lean: TopologyByExample.IndiscreteDouble.card_eq_continuum_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [has cardinality equal to $\mathfrak{c}$](../properties/cardinality-c.md) if and only if $X$ does.

## Proof

Because $|X \times I_2| = 2 |X|$ and $\mathfrak{c}$ is infinite, $|X \times I_2| = \mathfrak{c}$ if and only if $|X| = \mathfrak{c}$. $\blacksquare$
