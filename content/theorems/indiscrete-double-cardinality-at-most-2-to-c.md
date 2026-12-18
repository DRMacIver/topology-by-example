---
name: An indiscrete double has cardinality at most $2^{\mathfrak{c}}$ iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.IndiscreteDouble.card_le_two_pow_continuum_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [has cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

Because $|X \times I_2| = 2 |X|$ and $2^{\mathfrak{c}}$ is infinite, $|X \times I_2| \le 2^{\mathfrak{c}}$ if and only if $|X| \le 2^{\mathfrak{c}}$. $\blacksquare$
