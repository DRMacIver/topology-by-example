---
name: Indiscrete loop blow-ups and injective path connectedness
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.injectively-path-connected, result.injectively-path-connected]
  - [~arg1.has-closed-point, ~result.injectively-path-connected, arg1.injectively-path-connected]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) of $X$ is
[injectively path connected](../properties/injectively-path-connected.md) if and only if $X$ is injectively
path connected.

## Proof

If $\operatorname{Loop}(X)$ is injectively path connected, any injective path between two
points of $X$ must stay inside $X$: entering the open set $S^1 \setminus \{1\}$
would force the path to leave and re-enter through the unique preimage of the
glued point $x_0 = 1$, contradicting injectivity. Conversely, if $X$ is injectively
path connected, then $X \vee S^1$ is injectively path connected, and the duplicate point $(-1)_a$
can be joined injectively to $(-1)_b$ by traversing the circle once from $-1$
back to $-1$, to any other circle point along the circular arc avoiding $-1$, and to any
point of $X$ by travelling along one semicircle to the glued point and then
following an injective path in $X$.
