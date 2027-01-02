---
name: 'Countable $cs^*$-character on induced topologies'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [indiscrete-countable-prod]
status: lean
lean: TopologyByExample.Alpha.Transversal.Slice.csStar_of_inducing
---
## Statement

If $f:X\to Y$ [induces the topology](transversal-row-lift.md) of $X$
and $Y$ has [countable $cs^*$-character](transversal-network-tests.md),
then $X$ has countable $cs^*$-character.

## Proof

A set *converges* to a point if every neighbourhood of the
point contains all but finitely many members of the set.
A [$cs^*$-network](transversal-network-full.md) at $z$ is a family
such that for each open neighbourhood $U$ of $z$ and each infinite
set $S$ converging to $z$, some member lies in $U$ and meets $S$
in infinitely many points.

Fix $x\in X$. Take a countable $cs^*$-network $\mathcal L$ at $f(x)$
in $Y$. Let $K$ be the intersection of all neighbourhoods of $f(x)$.
Use the countable family
$$
 \{f^{-1}(L)\mid L\in\mathcal L\}\cup\{f^{-1}(K)\}
$$
at $x$. To check the network condition, take an open neighbourhood
$U$ of $x$ and an infinite set $S$ converging to $x$. Write
$U=f^{-1}(V)$ with $V$ open in $Y$.

*Infinite image.* If $f[S]$ is infinite, it converges to $f(x)$
by continuity. Some $L\in\mathcal L$ lies in $V$ and meets $f[S]$
infinitely. Then $f^{-1}(L)$ lies in $U$ and meets $S$ infinitely.

*Finite image.* If $f[S]$ is finite, some $y\in f[S]$ has infinitely
many preimages in $S$. Every neighbourhood of $f(x)$ contains $y$,
since its inverse image contains all but finitely many points of $S$.
Thus $y\in K\subseteq V$. The extra member $f^{-1}(K)$ lies in $U$
and meets $S$ infinitely. $\blacksquare$

## Overlapping rows

Every space $Y$ of countable $cs^*$-character satisfies the
[unrestricted full dichotomy](transversal-overlap.md) and the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

Indeed, all subspaces have countable $cs^*$-character by the theorem,
so the [countable subspace test](transversal-network-tests.md) gives
both dichotomies for disjoint rows. Apply the same argument to the
[product with a countably infinite indiscrete space](../operators/indiscrete-countable-prod.md).
This product also has countable $cs^*$-character, since the first
projection induces its topology. The full dichotomy there
[allows arbitrary overlaps on $Y$](transversal-overlap-inducing.md).
$\blacksquare$
