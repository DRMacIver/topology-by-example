---
name: Continuous injections into spaces with small diagonal
kind: general
concerns: {properties: [small-diagonal]}
status: lean
lean: TopologyByExample.SmallDiagonal.of_injective
---
## Statement

If $X$ admits a continuous injection into a space $Y$ with a [small diagonal](../properties/small-diagonal.md),
then $X$ has a small diagonal.

## Proof

For the given map $f:X\to Y$, the map $g=f\times f$ is continuous
and injective and takes distinct pairs to distinct pairs. For an
uncountable set $S\subseteq X^2\setminus\Delta_X$, choose an uncountable
$T\subseteq g[S]$ whose closure misses $\Delta_Y$. Then $S\cap g^{-1}[T]$
maps onto $T$ and so is uncountable. Its closure maps into $\overline T$
and therefore misses $\Delta_X$. $\blacksquare$
