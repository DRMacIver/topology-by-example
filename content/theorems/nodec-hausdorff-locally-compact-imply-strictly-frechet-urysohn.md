---
name: 'Locally compact Hausdorff nodec spaces are strictly Fréchet–Urysohn'
kind: implication
hypotheses: [t2, locally-compact, nodec]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.NodecSpace.strict_of_locallyCompact
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Take a compact neighbourhood of $x$. It contains
[only finitely many nonisolated points](nodec-hausdorff-compact-nonisolated.md),
so we can shrink it to a compact neighbourhood $K$ of $x$ containing
no other nonisolated point. For every open neighbourhood $U$ of $x$
the set $K\setminus U$ is compact and discrete, hence finite.

Let $x\in\overline{A_n}$ for all $n$. Choose $a_n=x$ whenever $x\in A_n$.
Otherwise $K\cap A_n$ is infinite, since a finite subset would be closed
and could not accumulate at $x$. Choose $a_n$ in this intersection
avoiding the earlier choices. Only finitely many choices can lie outside
any given open neighbourhood of $x$, so $a_n\to x$. $\blacksquare$
