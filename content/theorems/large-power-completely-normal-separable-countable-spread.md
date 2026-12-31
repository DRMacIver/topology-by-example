---
name: 'Countable spread in separable completely normal spaces under $2^{\aleph_1}>\mathfrak c$'
kind: implication
hypotheses: [completely-normal, separable]
conclusion: countable-spread
axioms: ['~continuum-power-aleph-one']
status: lean
lean: TopologyByExample.GammaTowers.spread_of_powers
lean_proof: >-
  @TopologyByExample.GammaTowers.spread_of_powers X t h1 h2 a1
---
## Statement

Assume [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Then every [completely normal](../properties/completely-normal.md)
[separable](../properties/separable.md) space has
[countable spread](../properties/countable-spread.md).

## Proof

Fix a countable dense set $C$ and a discrete subspace $D$. For each
$A\subseteq D$ choose disjoint open neighbourhoods $U_A$ of $A$ and
$V_A$ of $D\setminus A$. Complete normality applies since each of the
two pieces misses the closure of the other.

The set $C\cap U_A$ determines $A$. Its closure contains $A$ by
density, and misses $D\setminus A$ because $V_A$ is open. Thus
$2^{|D|}\le 2^{|C|}\le\mathfrak c$, forcing $D$ to be countable. $\blacksquare$
