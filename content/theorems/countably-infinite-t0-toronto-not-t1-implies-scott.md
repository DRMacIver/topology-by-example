---
name: Countably infinite T₀ Toronto spaces failing T₁ have the Scott topology
kind: implication
hypotheses: [toronto, countable, t0, ~t1, ~finite]
conclusion: scott
status: lean
lean: TopologyByExample.TorontoOrder.scott
---
## Statement

Every countably infinite [T₀](../properties/t0.md)
[Toronto space](../properties/toronto.md) failing [T₁](../properties/t1.md)
has the [Scott topology](../properties/scott.md).

## Proof

By the [countable order classification](countable-toronto-order-rays.md),
the specialisation order is $\mathbb N$ or its reverse, and all upper
sets are open. In either order every nonempty subset bounded above
has a greatest element. In the usual order it is a nonempty finite set,
and in the reverse order its greatest element is its usual minimum.
Thus every nonempty directed set with a supremum contains that
supremum. All upper sets are therefore Scott-open. $\blacksquare$
