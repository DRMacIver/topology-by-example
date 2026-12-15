---
name: 'Attaching lines to a nonempty connected T₁ space makes every point a cut point'
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.connected, ~arg1.t1, result.cut-point-space]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.AttachedLines.cutPointSpace
lean_proof: "fun h k ↦ by let := h; let := k; exact TopologyByExample.AttachedLines.cutPointSpace"
---
## Statement

If $X$ is a nonempty [connected](../properties/connected.md)
[$T_1$](../properties/t1.md) space, then the space with
[attached lines](../operators/attached-lines.md) $L(X)$ is a
[cut-point space](../properties/cut-point-space.md).

## Proof

The space is [connected](attached-lines-connected.md).
To remove $(x,t)$ with $t\ge 0$, separate the open ray
$\{x\}\times(t,\infty)$ from the rest of the punctured space.
Both pieces are open on each line. The ray misses the zero section,
and the other piece meets it in all of $X$ if $t>0$ or in
$X\setminus\{x\}$ if $t=0$. This last set is open by $T_1$.
The two pieces are nonempty and disjoint. For $t<0$, use the lower
ray instead. $\blacksquare$
