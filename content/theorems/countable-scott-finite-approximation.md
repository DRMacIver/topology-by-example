---
name: Finite approximation inside a countable Scott-open set
kind: general
status: lean
lean: TopologyByExample.CountableScott.finite_approximation
concerns:
  properties: [countable, scott, core-compact]
references:
  - {source: he-dong-wang-2026-scott-countability, locator: "Theorem 3.3, proof, pp. 4–5", note: "The diagonal argument also works without directed completeness."}
---
## Statement

Suppose $X$ has the [Scott topology](../properties/scott.md). Write
$\le$ for the specialisation preorder and $\uparrow F$ for the set of
points above some member of $F$. If $U$ is a countable open set and
$V$ is open with [$V\ll U$](../properties/core-compact.md), there is
a finite $F\subseteq U$ with $V\subseteq\uparrow F$.

## Proof

If $U$ is empty, take $F=\emptyset$. Otherwise list its points as
$u_0,u_1,\ldots$, allowing repetitions. Suppose no finite set suffices.
For each $n$ choose
$$
a_n\in V\setminus\uparrow\{u_0,\ldots,u_n\}.
$$
Write $\downarrow a=\{x:x\le a\}=\overline{\{a\}}$ and put
$$
W_k=U\setminus\bigcup_{n\ge k}\downarrow a_n.
$$
The sets $W_k$ increase and cover $U$ since $u_j\in W_j$ for each $j$.

*Each $W_k$ is Scott-open.* It is upward closed. Let $D$ be a nonempty
directed set with supremum $s\in W_k$. As $U$ is Scott-open, there is
some $u_j\in D\cap U$. The complement of the finite union
$\bigcup_{k\le n<j}\downarrow a_n$ is open and contains $s$, so it too
meets $D$, say at $e$. Take $p\in D$ above both $e$ and $u_j$.
Then $p\in U$, and $p$ lies outside this finite union since $e$ does.
For $n\ge j$, the inequality $p\le a_n$ would give $u_j\le a_n$,
contrary to the choice of $a_n$. Thus $p\in W_k$.

Since the topology is the Scott topology, the $W_k$ form an open cover
of $U$. The relation $V\ll U$ gives a finite subfamily covering $V$,
so $V\subseteq W_k$ for some $k$. This contradicts $a_k\in V\setminus W_k$.
$\blacksquare$
