---
name: First-countable Lindelöf Hausdorff spaces have size at most continuum
kind: implication
hypotheses: [t2, first-countable, lindelof]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof
references:
  - {source: juhasz-1980-cardinal, locator: '§2, consequence of the Lindelöf-degree and character bound'}
---
## Statement

Every [first-countable](../properties/first-countable.md)
[Lindelöf](../properties/lindelof.md) [Hausdorff](../properties/t2.md) space
has cardinality at most $\mathfrak{c}$.

## Proof

First countability gives character $\chi(X) \le \aleph_0$, and the Lindelöf
property gives Lindelöf degree $L(X) = \aleph_0$. The
[Lindelöf-degree and character bound](lindelof-character-cardinality.md)
therefore gives $|X| \le 2^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
