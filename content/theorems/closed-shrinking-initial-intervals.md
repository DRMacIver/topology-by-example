---
name: Closed shrinkings by initial intervals
kind: general
concerns:
  properties: [go-space, shrinking]
status: lean
lean: TopologyByExample.OrderedShrinking.initial_intervals
---
## Statement

Suppose $X$ carries a linear order for which every closed ray is
topologically closed. Let $A\subseteq X$ be closed with least element $c$.
Suppose $(U_i)_{i\in I}$ is a family of subsets of $X$ such that for each
$y\in A$ some $U_i$ contains $[c,y]$.

Then there are closed sets $C_i\subseteq U_i$ covering $A$.

## Proof

If some $U_i$ contains $A$, take $C_i=A$ and all other sets empty.
Otherwise choose a cofinal well-ordered subset $E$ of $A$. For instance,
well-order $A$ temporarily and retain each point greater in the original
order than all points preceding it in the temporary order. The retained
points are increasing, and the first point at least as large as any given
$y\in A$ is retained.

For each $i$ let $m_i$ be the first $e\in E$ for which
$[c,e]\not\subseteq U_i$. Such an $e$ exists by cofinality.
The set $M=\{m_i:i\in I\}$ is strictly cofinal in $A$. Indeed, for
$y\in A$, take $e\in E$ with $y\le e$ and then $i$ with
$[c,e]\subseteq U_i$. This forces $m_i>e$.

If $m_i$ has an immediate predecessor $b$ in $M$, take $C_i=[c,b]$.
This is closed and lies in $U_i$ by the minimality of $m_i$ in $E$
among the points where containment fails. In every other case take
$C_i=\varnothing$. Each $b\in M$ has a successor in $M$, since $M$
is well-ordered with no last point. Thus every $[c,b]$ with $b\in M$
occurs among the $C_i$, which proves coverage. $\blacksquare$
