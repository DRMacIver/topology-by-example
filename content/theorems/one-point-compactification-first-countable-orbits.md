---
name: A failure of first countability fixes the point at infinity
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.first-countable, result.first-countable, result.homeomorphism-fixed-point-property]
  - [~arg1.first-countable, ~result.open-orbits, result.first-countable]
status: lean
lean: TopologyByExample.onePoint_hfpp
lean_proof: "⟨fun _ ↦ or_iff_not_imp_left.mpr TopologyByExample.onePoint_hfpp, fun _ h ↦ by_contra fun hn ↦ TopologyByExample.onePoint_not_openOrbits hn h⟩"
---
## Statement

If $X$ is [first countable](../properties/first-countable.md) and its
[one-point compactification](../operators/one-point-compactification.md) $X^*$ fails
to be first countable, then $X^*$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
and fails to have [open orbits](../properties/open-orbits.md).

## Proof

All points of the open subspace $X$ still have countable neighbourhood bases. Thus
$\infty$ is the unique point without one, so every homeomorphism fixes it. Its
singleton orbit cannot be open, since an isolated point has a one-element
neighbourhood base. $\blacksquare$
