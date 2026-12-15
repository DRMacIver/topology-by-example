---
name: A space that is T₁ and is weakly first countable and is Fréchet–Urysohn and has unique sequential limits is first countable
kind: implication
hypotheses:
- t1
- weakly-first-countable
- frechet-urysohn
- unique-sequential-limits
conclusion: first-countable
status: lean
lean: TopologyByExample.ForbiddenTriples.r3_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r3_1 _ _ inferInstance inferInstance inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is T₁](../properties/t1.md), [is weakly first countable](../properties/weakly-first-countable.md), [is Fréchet–Urysohn](../properties/frechet-urysohn.md), and [has unique sequential limits](../properties/unique-sequential-limits.md), then $X$ [is first countable](../properties/first-countable.md).

## Proof

Choose decreasing sets $V_n(x)$ containing $x$ as in the definition
of weak first countability. Every open neighbourhood of $x$ contains
some $V_n(x)$. We show that each $V_n(x)$ is itself a neighbourhood.

Suppose otherwise. Then $x\in\overline{X\setminus V_n(x)}$, so the
Fréchet–Urysohn property gives a sequence $(a_j)$ in $X\setminus V_n(x)$
converging to $x$. Write $A=\{a_j:j\in\mathbb N\}$. We claim that
$X\setminus A$ passes the test for openness.

At $x$ the set $V_n(x)$ misses $A$. Let $y\notin A$ with $y\ne x$.
If every $V_m(y)$ met $A$, choose $b_m\in V_m(y)\cap A$. Since the
$V_m(y)$ decrease and every open neighbourhood of $y$ contains one,
$b_m\to y$. Yet for any open neighbourhood $U$ of $x$, the set
$A\setminus U$ is finite by convergence of $(a_j)$. It is closed by
the T₁ property and misses $y$, so $(b_m)$ eventually avoids it.
As every $b_m$ belongs to $A$, this gives $b_m\to x$, contradicting
uniqueness of sequential limits.

Thus each $y\notin A$ has some $V_m(y)$ disjoint from $A$, so
$X\setminus A$ is an open neighbourhood of $x$ missing every $a_j$.
This contradicts $a_j\to x$. Hence the sets $V_n(x)$ form a countable
neighbourhood base at each $x$. $\blacksquare$
