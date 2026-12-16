---
name: Fixed points on interval fans over totally path disconnected spaces
kind: transfer
operator: interval-fan
clauses:
  - [~arg1.totally-path-disconnected, result.fixed-point-property]
status: lean
lean: TopologyByExample.IntervalFan.fixedPointProperty
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.IntervalFan.fixedPointProperty"
---
## Statement

If $X$ is [totally path disconnected](../properties/totally-path-disconnected.md),
its [interval fan](../operators/interval-fan.md) $F(X)$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Let $f$ be a continuous self-map. Unless $f$ fixes the apex $a$,
write $f(a)=e_x(t)$ with $t<1$.
[Projecting](interval-fan-projection.md) the path $f\circ e_x$ back
to this interval gives a continuous map
$p_x\circ f\circ e_x\colon[0,1]\to[0,1]$. It has a
[fixed point](../spaces/unit-interval/fixed-point-property.md) $s$.
Since $1$ maps to $t$, we have $s<1$. The only preimage of $s$ under
$p_x$ is $e_x(s)$, so $f(e_x(s))=e_x(s)$. $\blacksquare$
