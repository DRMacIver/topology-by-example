---
name: 'Tightness and convergence in quotient fans'
kind: transfer
operator: knaster-quotient
clauses:
  - [~arg1.compact, ~arg1.t2, ~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.compact, ~arg1.t2, ~arg1.sequential, result.sequential]
  - [~arg1.compact, ~arg1.t2, ~arg1.sequentially-compact, ~arg1.frechet-urysohn, result.frechet-urysohn]
status: lean
lean: TopologyByExample.KnasterQuotient.tight
lean_proof: "⟨fun _ _ _ ↦ TopologyByExample.KnasterQuotient.tight, fun _ _ _ ↦ TopologyByExample.KnasterQuotient.sequential, fun _ _ _ _ ↦ TopologyByExample.KnasterQuotient.frechet⟩"
---
## Statement

Over compact Hausdorff spaces the [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md) preserves countable
tightness and sequentiality. It also preserves the Fréchet–Urysohn
property when the base is sequentially compact.

## Proof

In the product with the metric fan, [countable tightness](product-countable-tightness-compact-t2.md)
and [sequentiality](product-sequential-locally-compact-t2.md) follow
from the corresponding product theorems.

For the Fréchet–Urysohn case take $(x,z)$ in the closure of $S$ in the
product. Project onto $X$ the points of $S$ whose second coordinates are
within $1/n$ of $z$. Each projection has $x$ in its closure. The
[diagonal selection argument](knaster-bouquet-frechet-urysohn.md)
gives a sequence converging to $x$ drawn from projections with indices
tending to infinity. Lift each term to a point within the specified
distance in the second coordinate. This gives convergence to $(x,z)$.

Sequentiality passes to quotients since sequentially closed sets have
sequentially closed preimages. For the other two properties, closedness
of the quotient map ensures that a point in the closure of a set
has a preimage in the closure of its preimage. Project a countable
witness or a convergent sequence from there. $\blacksquare$
