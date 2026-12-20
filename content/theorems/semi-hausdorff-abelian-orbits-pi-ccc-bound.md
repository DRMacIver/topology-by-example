---
name: Counting homeomorphisms by disjoint boxes in a semi-Hausdorff space
kind: implication
hypotheses: [semi-hausdorff, abelian-homeomorphism-group, finitely-many-orbits, countable-pi-character, countable-chain-condition]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.OrbitRestrictions.semi_ccc
---
## Statement

Suppose $X$ is [semi-Hausdorff](../properties/semi-hausdorff.md), has
[countable $\pi$-character](../properties/countable-pi-character.md)
and satisfies the [countable chain condition](../properties/countable-chain-condition.md).
If its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The empty space satisfies the bound. Otherwise list countable local
$\pi$-bases at one representative of each orbit as a single sequence
$(B_n)$ with repetitions. To each homeomorphism $f$ assign the box
$\prod_n f[B_n]$.

If two boxes intersect, then $f[B_n]$ meets $g[B_n]$ for every $n$.
Each nonempty open $U$ contains some translate $t[B_n]$, since a
homeomorphism $t$ can take a representative into $U$. Commutativity
then gives $f[U]\cap g[U]\ne\varnothing$. As in the
[regular open set argument](semi-hausdorff-abelian-orbits-pi-density-bound.md),
semi-Hausdorffness gives $f=g$.

Thus distinct homeomorphisms give disjoint boxes. The
[bound on disjoint boxes](ccc-boxes-finite-multiplicity.md) gives
at most $\mathfrak c$ homeomorphisms, whose images of the finitely
many representatives cover $X$. $\blacksquare$
