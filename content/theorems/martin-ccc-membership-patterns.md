---
name: 'If $\mathsf{MA}(\aleph_1)$, countably many open sets have countably many membership patterns in a ccc space with countable nowhere dense sets'
kind: general
concerns:
  properties: [countable-chain-condition, functionally-countable]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.patterns
references:
- source: kunen-1976-luzin-spaces
  locator: 'Lemma 2.2, p. 196'
  note: 'The case of clopen subsets of a Luzin space.'
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Let $X$ satisfy the [countable chain condition](../properties/countable-chain-condition.md), and suppose all
[nowhere dense](../glossary/meagre-and-nowhere-dense.md) subsets of $X$ are countable. If $U_0,U_1,\dots$ are
open subsets of $X$, then only countably many subsets of $\mathbb N$ have
the form $\{n:x\in U_n\}$ with $x\in X$.

## Proof

Map each point to the sequence of bits recording its membership
in the open sets. The map to the countable product of discrete
two-point spaces is continuous off the union of their boundaries.
Each boundary is nowhere dense and hence countable. The
[values at points of continuity](martin-ccc-continuity-values.md)
are countable too. $\blacksquare$
