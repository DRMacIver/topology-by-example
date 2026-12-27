---
name: 'Single selections imply polarized partitions'
kind: general
concerns:
  properties: [omega-rothberger, omega-menger]
status: lean
lean: TopologyByExample.PolarizedCovers.of_single
references:
- source: tsaban-2003-selection-milestone
  locator: 'Problem 14.2, p. 19 of arXiv:math/0312182'
---
## Statement

Every [$\omega$-Rothberger](../properties/omega-rothberger.md) space
has the [polarized partition relation](polarized-omega-covers.md)
for $\omega$-covers.

## Proof

Single selections [give finite selections](omega-rothberger-implies-omega-menger.md).
By the [sufficient condition](polarized-omega-windows.md), it remains
to split finite blocks.

Let $\mathcal U=\bigcup_n\mathcal M_n$ be an $\omega$-cover by finite
blocks. Each finite $F$ is contained in members of infinitely many
blocks. Indeed, to avoid finitely many blocks enlarge $F$ by a point
outside each of their finitely many members, then cover the enlarged
set.

In inning $i$ use the $\omega$-cover of proper open sets $W$ for which
there are $2i+2$ distinct blocks each with a member containing $W$.
For a given finite $F$, take one member containing $F$ from each of
$2i+2$ such blocks and intersect them. Choose one $W_i$ from each
cover so that the chosen sets form an $\omega$-cover.

For each $i$ reserve two unused indices witnessing the condition on
$W_i$, one for each side of the split. There are always two available
because only $2i$ have been reserved earlier. Assign leftover indices
arbitrarily. Both sides give an $\omega$-cover because every $W_i$ is
contained in a member from each side. $\blacksquare$
