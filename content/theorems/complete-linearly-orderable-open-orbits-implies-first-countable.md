---
name: Completely linearly orderable spaces with open orbits are first countable
kind: implication
hypotheses: [open-orbits, complete-linearly-orderable]
conclusion: first-countable
status: lean
lean: TopologyByExample.OpenOrbitsSpace.first_of_completeOrder
lean_proof: '@TopologyByExample.OpenOrbitsSpace.first_of_completeOrder X t h1 h2'
---
## Statement

A [completely linearly orderable](../properties/complete-linearly-orderable.md)
space with [open homeomorphism orbits](../properties/open-orbits.md)
is [first countable](../properties/first-countable.md).

## Proof

Fix a compatible complete linear order and an orbit $O$. The other
orbits are open, so $O$ is closed. The order topology is
[compact](complete-linearly-orderable-implies-compact.md),
so $O$ is compact and has a least point $p$. It suffices to find a
countable neighbourhood base at $p$, since homeomorphisms transport
such a base to every point of $O$.

Suppose $p$ is not isolated, the isolated case being immediate.
As $O$ is open, every neighbourhood of $p$ meets $O$ above $p$.
Choose $u_0\in O$ above $p$, and then $u_{n+1}\in O$ strictly
between $p$ and $u_n$, using the open ray below $u_n$. This
decreasing sequence converges to its infimum $a$, which lies in $O$
by closedness.

Take a homeomorphism $h$ of the space with $h(a)=p$. Then
$v_n=h(u_n)$ tends to $p$. Each $v_n$ belongs to $O$ and differs
from $p$, so $p<v_n$. The sets
$$
O\cap(-\infty,v_n)
$$
are open neighbourhoods of $p$. Every convex neighbourhood of $p$
contains some $v_n$ and hence the corresponding set. As convex
neighbourhoods form a base, this proves the assertion. $\blacksquare$
