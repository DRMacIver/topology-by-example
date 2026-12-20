---
name: Labelling the tails
order: 1
status: lean
lean: TopologyByExample.OstaszewskiEvaluation.exists_columns
---
## Statement

Under diamond, the distinct points $z_\alpha$ and functions $h_\alpha$
in the [definition of the space](../index.md) exist.

## Proof

Choose the $z_\alpha$ by recursion. At stage $\alpha$, a tail of $O$
inside $T_\alpha$ misses every previously chosen point, since their
levels form a countable set of countable ordinals. This tail is
uncountable and closed in the countably compact space $O$, so it has
an accumulation point $z_\alpha$ in the tail. In particular
$z_\alpha$ is an accumulation point of $T_\alpha$.

Fix $\alpha$ and put $z=z_\alpha$. In $K$ take a countable local
base of clopen neighbourhoods $U_n$ at $z$. This is possible by
zero-dimensionality of $K$ and first countability in the open
subspace $O$. For $x\ne z$ let $m(x)$ be the least $n$ with
$x\notin U_n$. Put $m(z)=0$.

The function $m$ is locally constant off $z$ because the first
failed membership test is determined by finitely many clopen sets.
Off any neighbourhood of $z$ it is bounded, since that neighbourhood
contains some $U_n$. On $T_\alpha\setminus\{z\}$ it is unbounded,
since every finite intersection of the $U_n$ meets this set.
As $V$ is countable, we may therefore take $w:\mathbb N\to V$ mapping
$m[T_\alpha\setminus\{z\}]$ onto $V$. Then $h_\alpha=w\circ m$
has the three required properties. $\blacksquare$
