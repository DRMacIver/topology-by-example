---
name: First-countable Lindelöf Hausdorff spaces have size at most continuum
kind: general
status: lean
lean: TopologyByExample.CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof
references:
  - {source: juhasz-1980-cardinal, locator: '§2, consequence of the Lindelöf-degree and character bound'}
concerns:
  properties: [first-countable, lindelof, t2]
---
## Statement

Every first-countable Lindelöf Hausdorff space has cardinality at most
$\mathfrak c$.

## Proof

First countability gives $\chi(X)\le\aleph_0$, and the Lindelöf property
gives $L(X)=\aleph_0$. The
[Lindelöf-degree and character bound](lindelof-character-cardinality.md)
therefore gives $|X|\le 2^{\aleph_0}=\mathfrak c$. $\blacksquare$
