---
name: Contractibility of two-pole extensions of finite T₀ spaces
kind: transfer
operator: two-pole-extension
clauses:
  - [~arg1.finite, ~arg1.t0, ~arg1.contractible, result.contractible]
  - [~arg1.finite, ~arg1.t0, ~result.contractible, arg1.contractible]
status: lean
lean: TopologyByExample.TwoPoleExtension.contractible_finite_iff
lean_proof: "⟨fun _ _ ↦ TopologyByExample.TwoPoleExtension.contractible_finite_iff.mpr, fun _ _ ↦ TopologyByExample.TwoPoleExtension.contractible_finite_iff.mp⟩"
---
## Statement

For a [finite](../properties/finite.md) [T₀](../properties/t0.md)
space $X$, the [two-pole extension](../operators/two-pole-extension.md)
$S(X)$ is [contractible](../properties/contractible.md) if and only
if $X$ is contractible.

## Proof

Order $X$ by $x\leq y$ if $x\in\overline{\{y\}}$. The two poles
are incomparable and lie strictly below all points of $X$.

Delete [beat points](finite-t0-relative-beat-points.md) successively
from $X$ until none remains, leaving a subspace $C$. Each deletion
gives a [deformation retraction](finite-t0-pointed-dismantling.md).
It works in the extension too, since the two poles lie below every
old point. Thus $C$ and $S(C)$ have the homotopy types of $X$ and
$S(X)$ respectively.

If $C$ is contractible, it consists of one point by the
[relative homotopy criterion](finite-t0-relative-beat-points.md).
Then $S(C)$ has a greatest point, so is contractible.

Conversely, if $C$ is not contractible, it has no least point.
Thus neither pole is a beat point of $S(C)$. No old point becomes
a beat point either. Its strict successors are unchanged, and the
two new strict predecessors are incomparable and lie below all
old predecessors. So $S(C)$ has at least two points and no beat
point, ruling out contractibility by the same criterion. $\blacksquare$
