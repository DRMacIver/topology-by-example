---
name: The square of a disjoint sum
kind: transfer
operator: sum
clauses:
  - [~result.lindelof-square, arg1.lindelof-square]
  - [~arg1.productively-lindelof, ~arg2.lindelof-square, result.lindelof-square]
exchange: true
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.LindelofSquare.sum_iff.mp h).1,
  TopologyByExample.LindelofSquare.sum_productive⟩
status: lean
lean: TopologyByExample.LindelofSquare.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ has a [Lindelöf square](../properties/lindelof-square.md) if and
only if $X^2$, $Y^2$ and $X\times Y$ are all [Lindelöf](../properties/lindelof.md). In particular, it
suffices for $X$ to be [productively Lindelöf](../properties/productively-lindelof.md) and for $Y$ to have a Lindelöf square.
The same holds with the summands exchanged.

## Proof

The square is the union of four clopen subspaces, the two squares
and the two mixed products. The latter are homeomorphic. Lindelöfness
passes to closed subspaces and is preserved under finite unions.
For the last assertion, $X$ has [Lindelöf finite powers](productively-lindelof-implies-omega-lindelof.md)
and $Y$ is [Lindelöf](lindelof-square-implies-lindelof.md).
Thus the [mixed product is Lindelöf](product-productively-lindelof-lindelof.md). $\blacksquare$
