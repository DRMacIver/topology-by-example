---
name: 'Sequences in relatively compact countable sets in $\sigma$-discrete spaces'
kind: general
concerns:
  properties: [completely-normal, t1, sigma-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.seqClosure_of_countable_relative
---
## Statement

Let $X$ be a [completely normal](../properties/completely-normal.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space. Suppose $C\subseteq X$ is countable
and every open cover of $X$ has a finite subfamily covering $C$.
Then each point of $\overline C$ is the limit of a sequence from $C$.

## Proof

For $x\in\overline C$, the set $C$ and the neighbourhoods of $x$
have the finite intersection property. Extend them to an
[ultrafilter](../glossary/filter-and-ultrafilter.md) $p$.
The [countable base result](sigma-discrete-ultrafilter.md) gives a
filter contained in $p$ converging to $x$ with a countable base.
Take successive finite intersections to make the base decreasing,
say $(B_n)_{n\in\mathbb N}$. Each $B_n$ meets $C$ since both are
in $p$. Choosing $c_n\in B_n\cap C$ gives $c_n\to x$.
$\blacksquare$
