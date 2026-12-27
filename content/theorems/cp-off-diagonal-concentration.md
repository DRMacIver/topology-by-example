---
name: 'Concentration around the finite diagonals of a space with a $G_\delta$ diagonal'
kind: general
concerns: {properties: [gdelta-diagonal]}
status: lean
lean: TopologyByExample.PrueferFunction.countable_coincidence
references:
  - source: tkachuk-point-countable-pi-bases
    locator: 'Theorem 3.15, p. 62'
    note: 'The diagonal-number argument there uses this observation for arbitrary infinite bounds.'
---
## Statement

Suppose that $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
For a natural number $n\ge2$, let
$$
\Delta_n(X)=\{x\in X^n:x_i=x_j\text{ for some }i\ne j\}.
$$
A set $B\subseteq X^n$ is *concentrated around* $\Delta_n(X)$
if $B\setminus U$ is countable whenever $U$ is open and contains
$\Delta_n(X)$.

Every $B\subseteq X^n\setminus\Delta_n(X)$ concentrated around
$\Delta_n(X)$ is countable.

## Proof

For each pair $i\ne j$ the condition $x_i=x_j$ defines a $G_\delta$
by continuity of the projection onto those two coordinates. A finite
union of $G_\delta$ sets is a $G_\delta$, so write
$\Delta_n(X)=\bigcap_m U_m$ with each $U_m$ open. Now
$B=\bigcup_m(B\setminus U_m)$ is a countable union of countable sets.
$\blacksquare$
