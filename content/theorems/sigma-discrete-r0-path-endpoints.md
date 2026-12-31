---
name: Paths in σ-discrete R₀ spaces have indistinguishable endpoints
kind: general
concerns: {properties: [sigma-discrete, r0, path-connected]}
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.inseparable_of_joined
---
## Statement

In a [σ-discrete](../properties/sigma-discrete.md)
[R₀](../properties/r0.md) space, any two points joined by a path
belong to exactly the same open sets.

## Proof

The unit interval is second countable and hence
[hereditarily Lindelöf](second-countable-implies-hereditarily-lindelof.md).
Every path therefore has
[countable range](hereditarily-lindelof-to-sigma-discrete-countable-range.md).
Project it to the [Kolmogorov quotient](../operators/kolmogorov-quotient.md),
which is [T₁ by the R₀ axiom](kolmogorov-quotient-r0.md).

The nonempty fibres of the projected path form a countable partition
of $[0,1]$ into closed sets. By [Sierpiński's theorem](sierpinski-theorem.md)
there is only one such fibre. The original endpoints thus have the
same image in the quotient, as required. $\blacksquare$
