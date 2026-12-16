---
name: Retracts of semilocally simply connected spaces are semilocally simply connected
kind: general
concerns:
  properties: [semilocally-simply-connected]
status: lean
lean: TopologyByExample.LocalHomotopy.SemiSimple.of_retract
---
## Statement

Suppose $i:X\to Y$ and $r:Y\to X$ are continuous and $r\circ i=\mathrm{id}_X$.
If $Y$ is [semilocally simply connected](../properties/semilocally-simply-connected.md),
then so is $X$.

## Proof

Fix $x\in X$. Take a neighbourhood $U$ of $i(x)$ in which every loop based at
$i(x)$ contracts in $Y$ fixing its basepoint. The inverse image $i^{-1}(U)$
is a neighbourhood of $x$. If $p$ is a loop in this neighbourhood based at $x$,
compose a contraction of $i\circ p$ with $r$. This contracts $p$ in $X$
through loops based at $x$. $\blacksquare$
