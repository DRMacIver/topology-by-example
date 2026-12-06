---
name: 'The continuum hypothesis implies $\mathfrak{s} = \aleph_1$'
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.splittingNumber_eq_aleph_one_of_ch
axiom_implication:
  hypothesis: ch
  conclusion: splitting-number-aleph-one
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 3 (van Douwen), §3, p. 116
---
## Statement

The [continuum hypothesis](../axioms/ch.md) implies that [the splitting number is $\aleph_1$](../axioms/splitting-number-aleph-one.md).

## Proof

In ZFC, $\aleph_1 \le \mathfrak{t} \le \mathfrak{s} \le \mathfrak{c}$. Under $\mathfrak{c} = \aleph_1$, this forces $\mathfrak{s} = \aleph_1$. $\blacksquare$
