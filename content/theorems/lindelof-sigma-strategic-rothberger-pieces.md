---
name: A Rothberger strategy using open sets in a Lindelöf Σ-space
kind: general
concerns:
  properties: [lindelof-sigma, strategically-rothberger]
status: lean
lean: TopologyByExample.LindelofSigma.strategic_of_pieces
---
## Statement

Let $X$ be a [Lindelöf Σ-space](../properties/lindelof-sigma.md).
Suppose open sets $P_x$ indexed by $x\in X$ cover all but countably
many points of $X$, and $P_x\setminus V$ is countable for every
open neighbourhood $V$ of $x$. Then $X$ is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

The empty space is immediate, so suppose $X$ is nonempty.
Fix a compact cover with a countable network $\mathcal N$ for it.
Use a bijection $(i,j)\mapsto\langle i,j\rangle$ from $\mathbb N^2$
to $\mathbb N$ with $\langle i,j\rangle\ge i$. Pad enumerations
of countable sets of points with arbitrary points as necessary.
Fix all choices below in advance for each possible history.

On turn $3i$ choose a cover member $R_i$ containing the $i$th
point in an enumeration of $X\setminus\bigcup_x P_x$.
Put $W_i=\bigcup_{k\le i}R_k$. For each $N\in\mathcal N$
for which $N\setminus W_i$ is covered by finitely many $P_x$,
choose such a finite family. Enumerate all the indices chosen
for this $i$ as $x_{ij}$.

On turn $3m+1$ with $m=\langle i,j\rangle$, choose a cover
member $V_m$ containing $x_{ij}$. On turn $3\langle m,k\rangle+2$
cover the $k$th point in an enumeration of
$P_{x_{ij}}\setminus V_m$. Each instruction uses only information
available at that turn. Together these last two kinds of turns
cover every selected $P_{x_{ij}}$.

For each $K$ in the compact cover, the compact set
$K\setminus\bigcup_x P_x$ is covered by the $R_i$ and thus lies
in some $W_i$. Now $K\setminus W_i$ is compact and has a finite
cover by sets $P_x$. Their union with $W_i$ is an open neighbourhood
of $K$, so some $N\in\mathcal N$ contains $K$ and lies in that
neighbourhood. Thus $N\setminus W_i$ was covered by the finite
family chosen for it. This covers all of $K$ and proves that
the strategy wins. $\blacksquare$
