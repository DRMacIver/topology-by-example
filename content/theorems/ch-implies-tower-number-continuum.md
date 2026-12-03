---
name: CH implies that the tower number equals continuum
kind: general
status: lean
lean: TopologyByExample.TowerCardinalityCases.of_ch
axiom_implication: {hypothesis: ch, conclusion: tower-number-continuum}
---
## Statement

The [continuum hypothesis](../axioms/ch.md) implies that the [tower number equals the continuum](../axioms/tower-number-continuum.md): $\mathfrak{t} = \mathfrak{c}$.

## Proof

Since [$\aleph_1 \le \mathfrak{t}$](tower-number-uncountable.md) and [$\mathfrak{t} \le \mathfrak{c}$](tower-number-at-most-continuum.md), the continuum hypothesis $\mathfrak{c} = \aleph_1$ gives $\mathfrak{c} \le \mathfrak{t} \le \mathfrak{c}$ and hence $\mathfrak{t} = \mathfrak{c}$. $\blacksquare$
