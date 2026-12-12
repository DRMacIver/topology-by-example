---
name: Countable Scott spaces are sequential
kind: implication
hypotheses: [countable, scott]
conclusion: sequential
status: lean
lean: TopologyByExample.ScottCompleteLattice.sequential_of_countable_scott
---
## Statement

Every [countable](../properties/countable.md) space with the
[Scott topology](../properties/scott.md) of its specialisation preorder is
[sequential](../properties/sequential.md).

## Proof

Let $C$ be sequentially closed. If $x\leq y$ and $y\in C$, the sequence
constantly equal to $y$ converges to $x$. Thus $C$ is lower.

Let $D\subseteq C$ be a nonempty directed set with supremum $s$.
Enumerate $D$ as $(d_n)_{n\geq 0}$, allowing repetitions. Start with
$u_0=d_0$ and choose $u_{n+1}\in D$ above both $u_n$ and $d_n$.
Every open neighbourhood of $s$ meets $D$, hence contains some $d_n$.
Being upper, it contains the entire sequence from $u_{n+1}$ onwards.
Thus $u_n\to s$ and $s\in C$. It follows that $C$ is Scott closed.
$\blacksquare$
