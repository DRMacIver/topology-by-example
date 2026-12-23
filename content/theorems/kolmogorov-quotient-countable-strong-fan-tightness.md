---
name: "Countable strong fan tightness and the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.KolmogorovQuotient.countableStrongFanTightness_iff
---
## Statement

A space has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md) if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

The property passes to any space which carries the topology induced by a map into a space with the property. Indeed, push the sets forward, make the one-point selections in the target and choose one preimage for each selected point; closure is computed through the inducing map. Apply this to $q$ and to $s$. $\blacksquare$
