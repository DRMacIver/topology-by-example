---
name: A countable power is a $d$-space iff its factor is
kind: transfer
operator: countable-power
rule: iff-all
property: d-space
status: lean
lean: TopologyByExample.dSpace_countablePower_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
a [$d$-space](../properties/d-space.md) if and only if $X$ is.

## Proof

Suppose $X$ is a $d$-space. Its power is [T₀](countable-power-t0.md),
and the specialisation order is coordinatewise. For a nonempty directed
set $D$ in the power let $x_i$ be the supremum of the directed set
$\pi_i(D)$. Then $x=(x_i)_i$ is the supremum of $D$.

Each $x_i$ lies in the closure of $\pi_i(D)$. In a basic neighbourhood
of $x$, each of the finitely many coordinate conditions can therefore be
met by some point of $D$. A common upper bound in $D$ meets them all
since open sets are upper. Thus $x\in\overline D$.

Conversely, suppose the power is a $d$-space. Then $X$ is T₀.
Map a nonempty directed set in $X$ to the corresponding constant
sequences. This directed image has a supremum in its closure.
Projecting onto coordinate zero gives an upper bound in the closure
of the original set. This bound is least, since the closure of the
singleton of any upper bound contains the entire set and hence its
closure. $\blacksquare$
