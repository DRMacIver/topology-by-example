---
name: 'One weakly Volterra summand suffices'
kind: transfer
operator: sum
clauses:
  - [~result.weakly-volterra, arg1.weakly-volterra, arg2.weakly-volterra]
  - [~arg1.weakly-volterra, result.weakly-volterra]
exchange: true
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.sum_iff
lean_proof: >-
  ⟨TopologyByExample.WeaklyVolterraSpace.sum_iff.mp,
  fun h ↦ TopologyByExample.WeaklyVolterraSpace.sum_iff.mpr (.inl h)⟩
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ is
[weakly Volterra](../properties/weakly-volterra.md) if and only if at
least one summand is weakly Volterra.

## Proof

If a summand is weakly Volterra, any two dense $G_\delta$ sets have
dense $G_\delta$ traces there and so they meet. If neither summand is
weakly Volterra, take disjoint dense $G_\delta$ sets $A,B$ in $X$ and
$C,D$ in $Y$. Each of the four sets is $G_\delta$ in the sum since
the summands are open. The two sets $A\cup C$ and $B\cup D$ are disjoint
and dense in the sum, and finite unions preserve the $G_\delta$ property. $\blacksquare$
