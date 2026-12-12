---
name: Nonempty sober hyperconnected spaces admit H-space structures
kind: implication
hypotheses: [sober, hyperconnected]
conditions: [nonempty]
conclusion: h-space
status: lean
lean: TopologyByExample.sober_preirreducible_admitsHSpace
---
## Statement

Every nonempty [sober](../properties/sober.md)
[hyperconnected](../properties/hyperconnected.md) space admits an
[H-space structure](../properties/h-space.md).

## Proof

The whole space $X$ is a nonempty irreducible closed set.
By sobriety it is the closure of a singleton $\{p\}$.
Thus every nonempty open set contains $p$.

Use the constant multiplication with value $p$. To exhibit $p$ as
a homotopy unit, set $H(t,x)=p$ for $t<1$ and $H(1,x)=x$.
This fixes $p$ throughout. For each nonempty open set $U$ the preimage
is $([0,1)\times X)\cup([0,1]\times U)$, so $H$ is continuous.
$\blacksquare$
