---
name: 'Sequential closure is idempotent in nodec spaces satisfying $R_0$ or $T_D$'
kind: general
concerns:
  properties: [nodec, r0, t-d, sequential, frechet-urysohn]
status: lean
lean: TopologyByExample.NodecSpace.seqClosed_seqClosure
---
## Statement

Suppose $X$ is [nodec](../properties/nodec.md) and satisfies
[$R_0$](../properties/r0.md) or [$T_D$](../properties/t-d.md).
For every subset $A$ of $X$, the set $B$ of limits of sequences in
$A$ is sequentially closed.

## Proof

Take a sequence $u_n\in B$ converging to $x$. If infinitely many
$u_n$ are limits of constant sequences from $A$, choose one such
constant for each of those indices. The resulting sequence in $A$
converges to $x$, since each constant belongs to every neighbourhood
of the corresponding $u_n$.

Otherwise discard finitely many terms. Now no $u_n$ is a limit
of a constant sequence from $A$. In particular $u_n\notin A$.

Each singleton $\{u_n\}$ is closed. In the $T_D$ case this follows
from [$T_{1/2}$](nodec-td-imply-t-half.md), since an isolated point
in $B$ belongs to $A$. In the $R_0$ case, a singleton that fails to
be closed cannot be nowhere dense. Its closure has nonempty interior
which must contain the point. If this happened at $u_n$, that interior
would meet $A$. Every point of the closure is indistinguishable from
$u_n$ by $R_0$, giving a forbidden constant sequence.

Put $S=\{u_n:n\in\mathbb N\}$. If $S$ is closed then $x\in S\subseteq B$.
Otherwise $S$ is somewhere dense. Choose $y\in S$ in the interior of
$\overline S$ and a sequence $v_j\in A$ converging to $y$.

We show that this same sequence converges to $x$. For any open
neighbourhood $W$ of $x$, the set $S\setminus W$ is finite and
consists of closed points. Thus
$$
\overline S\subseteq\overline W\cup(S\setminus W).
$$
Eventually $v_j\in\overline S$, and no $v_j$ belongs to $S$, so
eventually $v_j\in\overline W$. The set
$A\cap(\overline W\setminus W)$ is nowhere dense and hence closed.
It misses $y$, so the sequence eventually avoids it. Consequently
$v_j$ eventually belongs to $W$, as required. $\blacksquare$
