---
name: 'Countable dispersion sets'
order: 44
status: lean
lean: TopologyByExample.EscapingTraces.Data.dispersion_iff
---
## Statement

The space $Y$ has a [countable dispersion set](../../../properties/has-countable-dispersion-set.md)
if and only if $X$ does.

## Proof

*From $X$ to $Y$.* Let $D$ be a countable dispersion set in $X$.
Any nontrivial connected subset of $Y\setminus D$ must lie
in $X\setminus D$ by the [singleton components](extra-components.md)
of the remaining points. This contradicts total disconnectedness
of $X\setminus D$.

*From $Y$ to $X$.* Intersect a countable dispersion set with $X$.
The complement in $X$ is a subspace of a totally disconnected
space. $\blacksquare$
