---
name: Countably tight spaces with the Scott topology are sequential
kind: implication
hypotheses: [countable-tightness, scott]
conclusion: sequential
status: lean
lean: TopologyByExample.sequential_of_countablyTight_scott
---
## Statement

Every space of [countable tightness](../properties/countable-tightness.md)
with the [Scott topology](../properties/scott.md) is
[sequential](../properties/sequential.md).

## Proof

Let $C$ be sequentially closed. It is lower in the specialisation preorder
because the constant sequence at $y$ converges to every $x\leq y$.

Suppose a nonempty directed set $D\subseteq C$ has supremum $s$. Every
open neighbourhood of $s$ meets $D$. By countable tightness there is a
countable $B\subseteq D$ with $s\in\overline B$. Enumerate $B$ as
$(b_n)_{n\geq 0}$, with repetitions if necessary. Put $u_0=b_0$ and choose
$u_{n+1}\in D$ above both $u_n$ and $b_{n+1}$. Every open neighbourhood of
$s$ contains some $b_n$ and hence, being upper, every $u_m$ with $m\geq n$.
Thus $u_n\to s$, so $s\in C$.

The lower set $C$ therefore contains every existing supremum of a nonempty
directed subset of $C$. This makes $C$ Scott closed. $\blacksquare$
