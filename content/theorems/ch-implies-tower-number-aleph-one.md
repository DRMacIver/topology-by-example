---
name: 'The continuum hypothesis implies $\mathfrak{t} = \aleph_1$'
kind: general
status: lean
lean: TopologyByExample.towerNumber_eq_aleph_one_of_continuum_eq
axiom_implication: {hypothesis: ch, conclusion: tower-number-aleph-one}
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), §3, p. 116, and Theorem 3.1(a)", note: '$\mathfrak{t} \le \mathfrak{c}$ (stated just before the theorem) and $\omega_1 \le \mathfrak{t}$ (Theorem 3.1(a))'}
---
## Statement

If $2^{\aleph_0} = \aleph_1$ (the [continuum hypothesis](../axioms/ch.md)), then
the [tower number](../axioms/tower-number-aleph-one.md) is $\aleph_1$.

## Proof

Since [the tower number is uncountable](tower-number-uncountable.md) and
[the tower number is at most the continuum](tower-number-at-most-continuum.md),
$\aleph_1 \le \mathfrak{t} \le \mathfrak{c} = \aleph_1$. $\blacksquare$
