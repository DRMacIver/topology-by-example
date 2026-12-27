---
name: 'Pulling back the lexicographic order from a closed-ray power'
kind: general
status: lean
lean: TopologyByExample.RayPowers.of_injection
references:
  - source: pearl-2003-topology-proceedings-problems
    locator: 'Arhangel''skii survey, From §1.3, p. 123'
    note: 'The definition of an α-left ordering.'
---
## Statement

Suppose $X$ admits a continuous injection $f$ into the countable
power $A^{\mathbb N}$ of a [closed-ray space](../families/closed-ray-topologies/index.md).
Then $X$ is *$\alpha$-expanded*. That is, it admits an *$\alpha$-left
ordering*, a linear order in which each principal initial segment
$\{y\mid y\le x\}$ is closed in $X$.

## Proof

Order the sequences lexicographically. Fix $s$ and suppose $t>s$,
with first difference at $n$. A neighbourhood of $t$ is given by the
finitely many requirements
$$
u_i\ge t_i\qquad(0\le i\le n).
$$
Every such $u$ exceeds $s$. Indeed if $u$ first differs from $s$
before $n$, the change must be upwards. Otherwise $u_n\ge t_n>s_n$.
Thus every strict final ray is open. The lexicographic order pulls
back to a linear order on $X$ by injectivity, and its strict final
rays remain open by continuity. $\blacksquare$
