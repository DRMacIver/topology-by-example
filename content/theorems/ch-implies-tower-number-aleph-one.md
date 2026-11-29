---
name: The continuum hypothesis implies 𝔱 = ℵ₁
kind: general
status: lean
lean: TopologyByExample.towerNumber_eq_aleph_one_of_continuum_eq
axiom_implication: {hypothesis: ch, conclusion: tower-number-aleph-one}
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 3.1(a), p. 116", note: "ω₁ ≤ 𝔱, together with 𝔱 ≤ 𝔠"}
---
## Statement

If $2^{\aleph_0} = \aleph_1$ (the [continuum hypothesis](../axioms/ch.md)), then
the [tower number](../axioms/tower-number-aleph-one.md) is $\aleph_1$.

## Proof

Since [the tower number is uncountable](tower-number-uncountable.md) and
[the tower number is at most the continuum](tower-number-at-most-continuum.md),
$\aleph_1 \le \mathfrak{t} \le \mathfrak{c} = \aleph_1$. $\blacksquare$
