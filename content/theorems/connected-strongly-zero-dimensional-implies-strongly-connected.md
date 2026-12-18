---
name: 'Strong connectedness from clopen separation'
kind: implication
hypotheses: [connected, strongly-zero-dimensional]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnected_of_strong_zero
cross_ids:
  pi-base: [T000400]
---
## Statement

Every connected strongly zero-dimensional space is strongly connected.

## Proof

If a continuous real function $f$ took distinct values $a,b$, the zero
sets of $f-a$ and $f-b$ would be nonempty and disjoint. A clopen set
separating them would disconnect the space.
$\blacksquare$
