---
name: 'Hyperconnected ultraconnected spaces have no cut point'
kind: implication
hypotheses: [hyperconnected, ultraconnected]
conclusion: ~has-cut-point
status: lean
lean: TopologyByExample.HasCutPoint.impossible
---
## Statement

A space that is both [hyperconnected](../properties/hyperconnected.md) and
[ultraconnected](../properties/ultraconnected.md) has no
[cut point](../properties/has-cut-point.md).

## Proof

Suppose the traces of open sets $U$ and $V$ separate the complement of $p$.
Hyperconnectedness gives $U\cap V=\{p\}$, so $U$ and $V$ cover the whole
space. Take $x\in U\setminus\{p\}$ and $y\in V\setminus\{p\}$.
Ultraconnectedness gives a point in both $\overline{\{x\}}$ and
$\overline{\{y\}}$. If it lies in $U$, then $y\in U$. If it lies in
$V$, then $x\in V$. Either conclusion contradicts the separation. $\blacksquare$
