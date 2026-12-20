---
name: Counting orbit points by disjoint boxes in a semiregular space
kind: implication
hypotheses: [semiregular, abelian-homeomorphism-group, finitely-many-orbits, countable-pi-character, countable-chain-condition]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.OrbitRestrictions.semiregular_ccc
---
## Statement

Suppose $X$ is [semiregular](../properties/semiregular.md), has
[countable $\pi$-character](../properties/countable-pi-character.md)
and satisfies the [countable chain condition](../properties/countable-chain-condition.md).
If its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Fix an orbit and a point $p$ in it. If distinct points $x,y$ in the
orbit are topologically indistinguishable, their transposition is a
homeomorphism. Its set of moved points $\{x,y\}$ is invariant under every
homeomorphism by commutativity, so it exhausts the orbit.

Otherwise choose a homeomorphism $f_x$ carrying $p$ to each point $x$
of the orbit. List countable local $\pi$-bases at representatives of
all orbits as a single sequence $(B_n)$ with repetitions. Use the boxes
$\prod_n f_x[B_n]$ as in the [semi-Hausdorff case](semi-hausdorff-abelian-orbits-pi-ccc-bound.md).
If the boxes for $x,y$ meet, commutativity implies that $f_x[U]$ and
$f_y[U]$ meet for every nonempty open $U$.

Consequently $f_y[f_x^{-1}[V]]\subseteq V$ for every regular open $V$,
by the [regular open set argument](semi-hausdorff-abelian-orbits-pi-density-bound.md).
Exchanging $x$ and $y$ gives the reverse implication for membership,
so $x$ and $y$ belong to the same regular open sets. These form a
base by semiregularity. Thus $x=y$.

The [bound on disjoint boxes](ccc-boxes-finite-multiplicity.md) gives
at most $\mathfrak c$ points per orbit. There are only finitely many
orbits. $\blacksquare$
