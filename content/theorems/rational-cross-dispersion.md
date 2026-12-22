---
name: Countable dispersion sets in rational crosses
kind: transfer
operator: rational-cross
clauses:
  - [~arg1.separable, ~arg1.functionally-hausdorff, ~arg1.has-countable-dispersion-set, result.has-countable-dispersion-set]
  - [~result.has-countable-dispersion-set, arg1.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.RationalCross.dispersion
lean_proof: "⟨fun _ _ _ ↦ TopologyByExample.RationalCross.dispersion, fun _ ↦ TopologyByExample.RationalCross.dispersion_seed⟩"
---
## Statement

For separable functionally Hausdorff $X$, the [rational cross](../operators/rational-cross.md) over $X$
has a countable dispersion set if and only if $X$ does. The implication
from the cross to $X$ holds without these hypotheses.

## Proof

In every horizontal section remove a copy of a fixed countable dispersion
set of $X$. In each vertical section remove all points whose heights belong
to a fixed countable dense set of irrational numbers. Every connected subset
of the remainder has constant height, since its projection misses this dense
set. At rational height the first deletions ensure it has at most one point.
At irrational height it projects injectively into a countable subset of $X$.
That subset is totally disconnected, since a continuous real function
separating two points of a connected set would have uncountable image on it.
The converse follows by restriction to one horizontal section. $\blacksquare$
