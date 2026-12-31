---
name: 'A closed discrete set meeting every open closure infinitely often rules out finite covering dimension'
kind: general
concerns:
  properties: [finite-dimensional, countable-pi-weight]
status: lean
lean: TopologyByExample.LineBridges.ClosureTests.dimension
---
## Statement

Let $X$ be a nonempty space of
[countable $\pi$-weight](../properties/countable-pi-weight.md).
Suppose some closed discrete set $F\subseteq X$ has infinite
intersection with $\overline U$ for every nonempty open $U$. Then $X$ is not
[finite-dimensional](../properties/finite-dimensional.md): no natural
number bounds its covering dimension.

## Proof

Fix $m>0$. Give each member $B$ of a countable
$\pi$-base one request for each of $m$ colours. For each request
in turn choose a fresh point of $\overline B\cap F$ in that
colour. This is possible since only finitely many points have
been chosen at each step. The resulting disjoint colour classes
$A_i$ each meet the closure of every nonempty open set.

Let $U_i$ be the complement of all the other colour classes.
These are open since every subset of $F$ is closed. They cover
$X$, and points of $A_i$ belong only to $U_i$. Consequently
each open shrinking $V_i$ must keep $A_i\subseteq V_i$. Then
$V_i$ is dense, since it is open and meets the closure of every
nonempty open set. A finite intersection of dense open sets is
dense, so some point is in all $m$ members of the shrinking.
Since $m$ was arbitrary, no finite bound on this multiplicity
works for all finite open covers. $\blacksquare$
