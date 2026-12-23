---
name: The cardinality of spaces of step functions
kind: general
concerns:
  properties: [cardinality-c]
status: lean
lean: TopologyByExample.StepFunctions.mk_eq
---
## Statement

Let $K$ be a space of [cardinality $\mathfrak c$](../properties/cardinality-c.md). Then the [space of step functions](../glossary/step-functions-omega-one.md) $S(K)$ has cardinality $\mathfrak c$.

## Proof

The constant functions show that $S(K)$ has at least $\mathfrak c$ points. A step function $f$ is determined by its values on the finite set $J(f)\cup\{\omega_1\}$, that is, by the finite set of all pairs $(x,f(x))$ with $x\in J(f)\cup\{\omega_1\}$. As $\aleph_1\le\mathfrak c$, the set $[0,\omega_1]\times K$ has cardinality $\mathfrak c$, and so has the set of its finite subsets. $\blacksquare$
