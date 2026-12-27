---
name: 'Matching on an earlier tuple of columns'
order: 3
status: lean
lean: TopologyByExample.DelayedRows.Eventual.matching
---
## Statement

For uncountably many indices $\alpha<\omega_1$ let $z_\alpha$
be a list of rows of fixed finite length, and let $s_\alpha$
be a tuple of $m$ distinct columns. Assume that these column tuples
have pairwise disjoint ranges. Under the
[simultaneous pattern condition](patterns.md) there are
$\alpha<\beta$ such that the two lists agree entry by entry on
$s_\alpha$.

## Proof

The case $m=0$ is immediate. As in the
[pattern proof](patterns.md), thin to a common bound $c$ on
some positions and countably many exceptions below each bound
in every other position. Discard tuples meeting $c$ and thin so
the words of $z_\alpha$ on its own $s_\alpha$ are fixed.

Apply the pattern condition to the remaining $s_\alpha$.
Choose $\beta$ beyond the indices of the countably many selected
tuples, with every unbounded position outside the exceptional
initial segment. On those rows prescribe the words taken on
$s_\beta$. Equal rows receive equal words. Some selected tuple
$s_\alpha$ realises this prescription. At the bounded positions
both lists are zero on $s_\alpha$, and at all other positions the
fixed words give agreement. $\blacksquare$
