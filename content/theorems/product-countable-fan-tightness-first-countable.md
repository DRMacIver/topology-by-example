---
name: Products of spaces of countable fan tightness with first countable spaces
kind: transfer
operator: product
clauses:
  - [~arg1.countable-fan-tightness, ~arg2.first-countable, result.countable-fan-tightness]
  - [~arg1.first-countable, ~arg2.countable-fan-tightness, result.countable-fan-tightness]
status: lean
lean: TopologyByExample.ProductSelections.fan
lean_proof: "⟨fun h k ↦ by have := k; exact TopologyByExample.ProductSelections.fan h, fun h k ↦ by have := h; exact TopologyByExample.ProductSelections.fan_left k⟩"
---
## Statement

If $X$ has [countable fan tightness](../properties/countable-fan-tightness.md) and $Y$ is
[first countable](../properties/first-countable.md), the
[products](../operators/product.md) $X\times Y$ and $Y\times X$ have countable fan tightness.

## Proof

Suppose $(x,y)$ belongs to the closure of each set in a sequence.
Take a countable neighbourhood base $(V_i)$ at $y$ and reindex
the sequence as $(A_{ij})_{i,j\in\mathbb N}$.

For each fixed $i$, the projections of $A_{ij}\cap(X\times V_i)$
to $X$ all have $x$ in their closure. Choose finitely many points
from each projection so that $x$ belongs to the closure of the
union of the selections for this $i$. Lift each chosen point to
a point of $A_{ij}\cap(X\times V_i)$.

Given a basic neighbourhood $U\times V$ of $(x,y)$, take $i$ with
$V_i\subseteq V$. Some selection for this $i$ meets $U$, so one of
its lifts belongs to $U\times V$. The other order follows by swapping
the factors. $\blacksquare$
