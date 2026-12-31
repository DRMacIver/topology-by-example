---
name: 'Every $\omega$-bounded space of countable spread is compact'
kind: implication
hypotheses: [omega-bounded, countable-spread]
conclusion: compact
status: lean
lean: TopologyByExample.OrdinalContraction.compact_of_spread
lean_proof: >-
  @TopologyByExample.OrdinalContraction.compact_of_spread X t h1 h2
---
## Statement

Every [$\omega$-bounded](../properties/omega-bounded.md) space of
[countable spread](../properties/countable-spread.md) is
[compact](../properties/compact.md).

## Proof

If compactness fails, $\omega$-boundedness gives a
[free sequence](omega-bounded-no-free-implies-compact.md)
$(x_\alpha)_{\alpha<\omega_1}$. For each $\alpha$ take the open set
$$
X\setminus\left(
\overline{\{x_\beta:\beta<\alpha\}}\ \cup\
\overline{\{x_\beta:\beta>\alpha\}}
\right).
$$
Freeness at the cuts $\alpha$ and $\alpha+1$ puts $x_\alpha$ in this
set. No other term lies in it. The terms are therefore distinct and
form an uncountable discrete subspace, contrary to countable spread.
$\blacksquare$
