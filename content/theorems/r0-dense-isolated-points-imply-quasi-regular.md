---
name: Dense isolated points and symmetric specialization
kind: implication
hypotheses: [r0, dense-isolated-points]
conclusion: quasi-regular
status: lean
lean: TopologyByExample.DenseIsolatedPoints.quasiRegular
---
## Statement

Every [$R_0$ space](../properties/r0.md) with
[dense isolated points](../properties/dense-isolated-points.md)
is [quasi-regular](../properties/quasi-regular.md).

## Proof

Let $U$ be nonempty and open. Take $x\in U$ with $\{x\}$ open.
If $y$ belongs to the closure of $\{x\}$, then $x$ belongs to
the closure of $\{y\}$ by $R_0$. Hence the open set $\{x\}$ meets
$\{y\}$ and $x=y$. Thus $\{x\}$ is closed and its closure lies in
$U$. $\blacksquare$
