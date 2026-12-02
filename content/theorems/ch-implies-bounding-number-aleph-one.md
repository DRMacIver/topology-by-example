---
name: The continuum hypothesis implies $\mathfrak b=\aleph_1$
kind: general
status: lean
lean: TopologyByExample.TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch
axiom_implication:
  hypothesis: ch
  conclusion: bounding-number-aleph-one
---
## Statement

The [continuum hypothesis](../axioms/ch.md) implies that the [bounding number is $\aleph_1$](../axioms/bounding-number-aleph-one.md).

## Proof

Apply [the bounds](bounding-number-bounds.md) $\aleph_1\leq\mathfrak b\leq\mathfrak c$ with $\mathfrak c=\aleph_1$. $\blacksquare$
