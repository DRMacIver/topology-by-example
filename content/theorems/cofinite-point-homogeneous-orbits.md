---
name: Cofinite-point extensions of homogeneous T₁ spaces
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t1, ~arg1.homogeneous, arg1.has-cofinite-topology, result.homeomorphism-fixed-point-property]
  - [~arg1.t1, ~arg1.homogeneous, ~result.open-orbits, arg1.has-cofinite-topology]
  - [~arg1.t1, ~arg1.homogeneous, ~arg1.finite-homeomorphism-group, arg1.has-cofinite-topology, result.finite-homeomorphism-group]
  - [~arg1.t1, ~arg1.homogeneous, ~arg1.countable-homeomorphism-group, arg1.has-cofinite-topology, result.countable-homeomorphism-group]
  - [~arg1.t1, ~arg1.homogeneous, ~arg1.abelian-homeomorphism-group, arg1.has-cofinite-topology, result.abelian-homeomorphism-group]
  - [~arg1.t1, ~arg1.homogeneous, ~arg1.torsion-homeomorphism-group, arg1.has-cofinite-topology, result.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.CofinitePoint.alternatives
lean_proof: "⟨fun _ _ ↦ (TopologyByExample.CofinitePoint.alternatives (X := X)).1, fun _ _ ↦ (TopologyByExample.CofinitePoint.alternatives (X := X)).2.1, fun _ _ ↦ (TopologyByExample.CofinitePoint.alternatives (X := X)).2.2.1, fun _ _ ↦ (TopologyByExample.CofinitePoint.alternatives (X := X)).2.2.2.1, fun _ _ ↦ (TopologyByExample.CofinitePoint.alternatives (X := X)).2.2.2.2.1, fun _ _ ↦ (TopologyByExample.CofinitePoint.alternatives (X := X)).2.2.2.2.2⟩"
---
## Statement

Suppose $X$ is [homogeneous](../properties/homogeneous.md) and
[T₁](../properties/t1.md) and does not have the
[cofinite topology](../properties/has-cofinite-topology.md).
Its [cofinite-point extension](../operators/cofinite-point.md)
has the [homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md)
and has an orbit that is not open. If the homeomorphism group of $X$
is finite, countable, abelian or torsion, the corresponding property
holds for the extension.

## Proof

Write $p$ for the added point. Every homeomorphism of $X$ extends by
fixing $p$, since it preserves open traces on $X$ and finiteness of
complements. If some homeomorphism of the extension sent $p$ into $X$,
homogeneity would therefore allow $p$ to be sent to any point of $X$.
Every nonempty open subset of $X$ would then be cofinite, since its
preimage under a suitable homeomorphism contains $p$. Conversely, all
cofinite sets in $X$ are open since $X$ is T₁. This is a contradiction.

Thus all homeomorphisms fix $p$, so restriction to $X$ identifies the
two groups. The orbit $\{p\}$ cannot be open, as this would make $X$
finite and hence give it the cofinite topology. $\blacksquare$
