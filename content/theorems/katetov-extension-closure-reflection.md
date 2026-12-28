---
name: Intersections of closures in the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~result.superconnected, arg1.superconnected]
  - [~result.anti-urysohn, arg1.anti-urysohn]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_superconnected
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.KatetovExtension.reflect_superconnected _ _ h,
  fun h ↦ @TopologyByExample.KatetovExtension.reflect_antiUrysohn _ _ h⟩
---
## Statement

Both [superconnectedness](../properties/superconnected.md) and the
[anti-Urysohn property](../properties/anti-urysohn.md) pass from the
[Katětov extension](../operators/katetov-extension.md) of $X$ to $X$.

## Proof

Take a nonempty finite family of nonempty open subsets of $X$,
which [remain open](katetov-extension-embedding.md) in the extension.
Suppose their closures there have a common point. If it lies in $X$,
it belongs to all their closures in $X$.

Otherwise it is a free open trace $p$. Each set $U$ in the family
belongs to $p$, since otherwise the exterior of $U$ belongs to $p$
and gives a neighbourhood disjoint from $U$. A finite intersection
of members of $p$ is nonempty, so the sets themselves already have
a common point. Taking families of size two gives the anti-Urysohn
case. $\blacksquare$
