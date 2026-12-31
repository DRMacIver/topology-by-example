---
name: 'If $\mathsf{MA}(\aleph_1)$, a map from a ccc space with countable nowhere dense sets takes countably many values at its points of continuity'
kind: general
concerns:
  properties: [countable-chain-condition, second-countable, t1, functionally-countable]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.image
references:
- source: kunen-1976-luzin-spaces
  locator: 'Lemma 2.1, p. 196'
  note: 'The case of continuous maps from a Luzin space to Cantor space.'
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Let $X$ satisfy the [countable chain condition](../properties/countable-chain-condition.md), and suppose all
[nowhere dense](../glossary/meagre-and-nowhere-dense.md) subsets of $X$ are countable. For every map $f$
from $X$ to a [second countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space, the set of all $f(x)$
at points $x$ of continuity of $f$ is countable.

## Proof

If the set of such values is uncountable, choose a subspace $E$ of
it with [uncountably many disjoint uncountable relatively closed subsets](martin-disjoint-closed-rows.md)
$E_i$. For each point of $E$ choose one preimage at which $f$ is
continuous. Let $A_i$ be the representatives of $E_i$.

The open sets $\operatorname{int}\overline{A_i}$ are nonempty by
uncountability. For $i\ne j$, no point of $A_i$ lies in
$\overline{A_j}$, since $f$ is continuous there and $E_j$ is closed
in $E$. Thus the open sets are pairwise disjoint, contradicting
the countable chain condition. $\blacksquare$
