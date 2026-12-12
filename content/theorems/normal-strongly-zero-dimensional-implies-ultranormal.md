---
name: Normal strongly zero-dimensional spaces are ultranormal
kind: implication
hypotheses: [normal, strongly-zero-dimensional]
conclusion: ultranormal
status: lean
lean: TopologyByExample.ultra_of_normal_strong
---
## Statement

Normal strongly zero-dimensional spaces are ultranormal.

## Proof

For disjoint closed sets $A$ and $B$, [Urysohn's lemma](urysohns-lemma.md)
gives a continuous real function $f$ equal to zero on $A$ and one on $B$.
The disjoint zero sets of $f$ and $f-1$ have a clopen separator,
which also separates $A$ and $B$. $\blacksquare$
