---
name: 'Regular totally disconnected locally orderable spaces have clopen bases'
kind: implication
hypotheses: [locally-orderable, totally-disconnected, regular]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.LocallyOrderableSpace.zeroDimensional
cross_ids:
  pi-base: [T000794]
---
## Statement

Every regular totally disconnected locally orderable space is zero-dimensional.

## Proof

Inside any given neighbourhood of $x$ take a closed neighbourhood
$F$ contained in an orderable neighbourhood. Then $F$ is a totally
disconnected generalized ordered space, so it is
[ultranormal](go-space-totally-disconnected-implies-ultranormal.md).
Separate $x$ from $F\setminus\operatorname{int} F$ by a clopen subset
of $F$ containing $x$. It is closed in the whole space since $F$ is
closed, and open since it lies in the interior of $F$.
$\blacksquare$
