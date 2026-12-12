---
name: Countable core-compact spaces with the Scott topology are second countable
kind: implication
hypotheses: [countable, core-compact, scott]
conclusion: second-countable
status: lean
lean: TopologyByExample.HarvestedImplications.secondCountable_of_countable_coreCompact_scott
---
## Statement

Every [countable](../properties/countable.md) [core-compact](../properties/core-compact.md)
space with the [Scott topology](../properties/scott.md) of its specialisation
preorder is [second countable](../properties/second-countable.md).

## Proof

Write $\le$ for the specialisation preorder and $\uparrow F$ for
$\{y : x\le y \text{ for some }x\in F\}$. We show that the interiors of
$\uparrow F$ for finite $F$ form a base.

*Finite approximation.* Suppose $V\ll U$ are open. We claim that
$V\subseteq\uparrow F$ for some finite $F\subseteq U$. If $U$ is empty,
take $F=\emptyset$. Otherwise list $U$ as $(u_i)_{i\in\mathbb{N}}$,
allowing repetitions. If the claim fails, choose $y_k\in V$ above none of
$u_0,\ldots,u_k$. Put
$$
W_n=U\setminus\{z : z\le y_k \text{ for some }k\ge n\}.
$$
These increasing sets cover $U$ since $u_i\in W_i$.

*Scott openness.* Each $W_n$ is upward closed. Let a directed set $D$
have a supremum in $W_n$. Since $U$ is Scott-open, some $u_i$ belongs
to $D$. For each of the finitely many $k$ with $n\le k<i$, there is a
$d_k\in D$ with $d_k\not\le y_k$, as otherwise $\sup D\le y_k$.
A common upper bound in $D$ of $u_i$ and the $d_k$ lies in $W_n$.
Thus $W_n$ is open. Since $V\ll U$, some $W_n$ covers $V$, contradicting
$y_n\in V\setminus W_n$. This proves the claim.

*The base.* Given $x\in U$ with $U$ open, choose an open $V$ with
$x\in V\ll U$ by core-compactness. For $F$ as above,
$x\in V\subseteq\operatorname{int}(\uparrow F)\subseteq U$, since $U$ is
upward closed. There are only countably many finite subsets of the space.
$\blacksquare$
