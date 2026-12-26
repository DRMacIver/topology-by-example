---
name: 'Character $\aleph_1$ at infinity in the compactification of Nyikos’s diamond Dowker space'
kind: general
status: lean
axioms: [diamond]
lean: TopologyByExample.NyikosDowker.localCharacter_infty
concerns:
  spaces: [nyikos-diamond-dowker]
  operators: [one-point-compactification]
  properties: [first-countable]
---
## Statement

Assume [diamond](../axioms/diamond.md). In the
[one-point compactification](../operators/one-point-compactification.md)
of [Nyikos’s diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md),
the *character* at the added point $\infty$, the least size of a
neighbourhood base there, is $\aleph_1$.

## Proof

Write $X$ for the original space and $K$ for its compactification. Then
$K$ is [compact](one-point-compactification-compact.md) and
[Hausdorff](one-point-compactification-t2.md), since $X$ is
[Hausdorff](../spaces/nyikos-diamond-dowker/t2.md) and
[weakly locally compact](../spaces/nyikos-diamond-dowker/weakly-locally-compact.md).

Every open neighbourhood of $\infty$ has
[countable complement](nyikos-one-point-closed-away-countable.md).
If there were a countable base, taking interiors would give a countable base of open sets. The union
of their complements would contain $X$, since every $x\in X$ is omitted
by the neighbourhood $K\setminus\{x\}$. This is impossible as
[$|X|=\aleph_1$](../spaces/nyikos-diamond-dowker/results/cardinality.md).

For each $x\in X$ choose disjoint open neighbourhoods $U_x$ of $\infty$
and $V_x$ of $x$. The finite intersections of the $U_x$ form a base at
$\infty$. Indeed, for any open neighbourhood $W$ of $\infty$, the compact
set $K\setminus W$ is covered by finitely many $V_x$, so the intersection
of the corresponding $U_x$ lies inside $W$. There are at most $\aleph_1$
finite subsets of $X$, giving the upper bound. $\blacksquare$
