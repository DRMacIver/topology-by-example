---
name: "Countably many open sets from finitely many orbits on a chain"
kind: implication
hypotheses: [countable, hereditarily-connected, t0, alexandrov, countable-homeomorphism-group, finitely-many-orbits]
conclusion: countably-many-open-sets
status: lean
lean: TopologyByExample.Cardinals.countablyManyOpenSets_of_finiteOrbits
---
## Statement

A [countable](../properties/countable.md),
[hereditarily connected](../properties/hereditarily-connected.md), [$T_0$](../properties/t0.md),
[Alexandrov](../properties/alexandrov.md) space with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md) and
[finitely many orbits](../properties/finitely-many-orbits.md)
has [countably many open sets](../properties/countably-many-open-sets.md).

## Proof

Consider the [linear order whose upper sets are the open sets](alexandrov-chain-linear-order.md).
Only finitely many open sets can be unions of orbits. For any other open
set $U$ there are points $x\notin U$ and $y\in U$ in the same orbit.
Then $x<y$. Choose an automorphism $g$ with $g(x)=y$.

For every $z\in[x,y]$ we have $g^{-1}(z)\le x$ and $y\le g(z)$.
Only [finitely many points of the orbit of $z$](countable-linear-order-orbit-intervals.md)
lie between $g^{-1}(z)$ and $g(z)$. Since there are finitely many orbits,
$[x,y]$ is finite. The least point of $U\cap[x,y]$ is therefore the
least point of $U$. Each such open set is determined by a single point. $\blacksquare$
