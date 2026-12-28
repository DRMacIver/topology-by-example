---
name: 'The countable powers of the chosen example'
when: [countable]
status: lean
lean: TopologyByExample.SplitPower.minimal_weight
order: 4
---
## Statement

For $Y_1$ of size $\aleph_1$, every nonempty countable power
of $A(Y_1)$ has weight $\aleph_1$.

## Proof

Apply the [weight calculation](weight.md) with
$|I|\leq\aleph_0$ and [the chosen splitting set](first-uncountable.md). $\blacksquare$
