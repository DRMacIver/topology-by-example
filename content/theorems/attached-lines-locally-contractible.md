---
name: Attaching lines preserves local contractibility
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.locally-contractible, result.locally-contractible]
status: lean
lean: TopologyByExample.AttachedLines.localContractible
---
## Statement

If $X$ is [locally contractible](../properties/locally-contractible.md),
then the space with [attached lines](../operators/attached-lines.md)
$L(X)$ is locally contractible.

## Proof

Off the [zero section](attached-lines-zero-section.md), open intervals
avoiding the origin in a single line form a neighbourhood base.
They are contractible.

Let $U$ be an open neighbourhood of $(a,0)$. Choose a contractible
open neighbourhood $A$ of $a$ in $X$ such that $A\times\{0\}\subseteq U$.
For each $x\in A$ choose an open interval $I_x$ about $0$ with
$\{x\}\times I_x\subseteq U$. The set
$$
V=\bigcup_{x\in A}\{x\}\times I_x
$$
is open since its trace on the zero section is $A$ and its trace on
each line is open.

The [homotopy sliding points along the lines](attached-lines-homotopy-equivalence.md)
sends $(x,t)$ to $(x,st)$ for $0\le s\le 1$. It preserves $V$ since
each $I_x$ is an interval containing $0$. Running it from $s=1$ to
$s=0$ retracts $V$ onto $A\times\{0\}$, which can then be contracted
to a point. Thus $V$ is a contractible open neighbourhood of $(a,0)$
inside $U$. $\blacksquare$
