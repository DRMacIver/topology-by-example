---
value: true
status: lean
lean: TopologyByExample.SequentialFan.instFrechetUrysohnSpace
---
Let $A \subseteq X$ and let $x \in \overline{A}$. We find a sequence of points of
$A$ converging to $x$.

*Case $x \ne v$.* The set $\{x\}$ is open, so it meets $A$, and the constant
sequence at $x$ will do.

*Case $x = v \in A$.* The constant sequence at $v$ will do.

*Case $x = v \notin A$.* Some spine $S_m$ meets $A$ in an infinite set. Otherwise
$X \setminus A$ contains $v$ and all but finitely many points of every spine, so it
is an open set containing $v$ and missing $A$, contradicting $v \in \overline{A}$.
List the infinitely many $n$ with $(m, n) \in A$ without repetition as
$n_0, n_1, \dots$. The sequence $(m, n_k)$ consists of points of $A$ and converges
to $v$: a neighbourhood of $v$ misses only finitely many points of $S_m$, and the
$n_k$ are distinct, so it contains $(m, n_k)$ for all but finitely many $k$.
$\blacksquare$

Consequently the space is [sequential](../../theorems/frechet-urysohn-implies-sequential.md).
