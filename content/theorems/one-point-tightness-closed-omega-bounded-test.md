---
name: 'Testing countable tightness at infinity on closed $\omega$-bounded sets'
kind: general
concerns:
  properties: [countable-tightness, omega-bounded, compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.tight_onePoint_iff
---
## Statement

Suppose $X$ has [countable tightness](../properties/countable-tightness.md).
Its [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has countable tightness if and only if every closed
[$\omega$-bounded](../properties/omega-bounded.md) subspace of $X$
is [compact](../properties/compact.md).

## Proof

For $S\subseteq X$, the point $\infty$ is in the closure of $S$ in
$X^*$ exactly when the closure of $S$ in $X$ is noncompact. The test
at ordinary points already holds because $X$ is open in $X^*$.

If $X^*$ has countable tightness and $F$ is closed and noncompact
in $X$, some countable subset of $F$ must therefore have noncompact
closure. Thus $F$ cannot be $\omega$-bounded.

Conversely, suppose $S\subseteq X$ and every countable subset of $S$
has compact closure in $X$. Given countable $C\subseteq\overline S$
in $X$, choose countable $D_x\subseteq S$ with $x\in\overline{D_x}$
for each $x\in C$. Then $\overline C$ is closed in the compact set
$\overline{\bigcup_{x\in C}D_x}$, so is compact. Consequently
$\overline S$ is closed and $\omega$-bounded, hence compact by the
hypothesis. This proves countable tightness at $\infty$ by contraposition.
$\blacksquare$
