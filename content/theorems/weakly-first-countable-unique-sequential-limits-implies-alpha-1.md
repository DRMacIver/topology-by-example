---
name: 'Weak first countability and unique sequential limits imply $\alpha_1$'
kind: implication
hypotheses: [weakly-first-countable, unique-sequential-limits]
conclusion: alpha-1
status: lean
lean: TopologyByExample.alpha_one_of_weak_us
---
## Statement

A [weakly first countable](../properties/weakly-first-countable.md) space
with [unique sequential limits](../properties/unique-sequential-limits.md)
has property [$\alpha_1$](../properties/alpha-1.md).

## Proof

Let $B_n(x)$ be a decreasing weak base. Suppose every neighbourhood of
$x$ contains all but finitely many points of $S$. We claim that each
$B_n(x)$ has the same property.

Fix $n$ and set $A=S\setminus B_n(x)$. To show that $A$ is closed,
consider $y\notin A$. If every $B_k(y)$ met $A$, we could choose
$a_k\in B_k(y)\cap A$. Then $a_k\to y$ by the weak base test.
Every neighbourhood of $x$ misses only finitely many points of $A$.
Those points differ from $y$, so their complement is a neighbourhood
of $y$ by the [T₁ property](unique-sequential-limits-implies-t1.md).
Thus $a_k\to x$ as well. This forces $y=x$, contradicting
$B_n(x)\cap A=\varnothing$. Hence $A$ is closed by the weak base test.
Its complement is a neighbourhood of $x$, so $A$ is finite as claimed.

Given countably infinite sets $S_n$ converging to $x$, take
$\bigcup_n(S_n\cap B_n(x))$. This countable set contains all but finitely
many points of each $S_n$ and is therefore infinite. Any neighbourhood
of $x$ contains some $B_N(x)$ and hence all terms with $n\geq N$.
The remaining finitely many terms contribute only finitely many
exceptions. $\blacksquare$
