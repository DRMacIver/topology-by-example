---
name: Indiscrete loop blow-ups and arc connectedness
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.arc-connected, result.arc-connected]
  - [~arg1.has-closed-point, ~result.arc-connected, arg1.arc-connected]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is
[arc connected](../properties/arc-connected.md) if and only if $X$ is arc
connected.

## Proof

If $\operatorname{Loop}(X)$ is arc connected, any injective path between two
points of $X$ must stay inside $X$: entering the open set $S^1 \setminus \{1\}$
would force the path to leave and re-enter through the unique preimage of the
glued point $x_0 = 1$, contradicting injectivity. Conversely, if $X$ is arc
connected, then $X \vee S^1$ is arc connected, and the duplicate point $(-1)_a$
can be joined injectively to $(-1)_b$ by traversing the circle once from $-1$
back to $-1$, to any other circle point along the arc avoiding $-1$, and to any
point of $X$ by travelling along one semicircle to the glued point and then
following an arc in $X$.
