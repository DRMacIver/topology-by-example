---
name: Sobriety and coherence of row incidence spaces with tests of finite character
kind: general
concerns:
  properties: [sober, coherent]
status: lean
lean: TopologyByExample.RowIncidence.Family.finite_character
---
## Statement

In the [row incidence construction](row-incidence-spaces.md) suppose
that $\mathcal P$ has *finite character*. This means that a subset
of $I\times D$ belongs to $\mathcal P$ whenever all its finite subsets
belong to $\mathcal P$.

Then the incidence space is [sober](../properties/sober.md) and
[coherent](../properties/coherent.md).

## Proof

Let $F$ be an irreducible closed set. If it consists entirely of feet,
it is a singleton, since the feet form a discrete subspace. Otherwise
let $s$ be the union of all the tests belonging to $F$.

For each $a\in s$ the open cone $\uparrow\{a\}$ meets $F$. By
irreducibility the same holds for $\uparrow E$ whenever $E\subseteq s$
is finite, including $E=\varnothing$ since $F$ meets the tests. Thus
$E$ is contained in a test and is itself a test. By finite character
$s$ is a test, and every basic neighbourhood of $s$ meets $F$, so
$s\in F$.

Every open set meeting $F$ meets it in a test, by irreducibility
applied to this open set and the open subspace of tests. It therefore
contains $s$, since open sets are upward closed on the tests. This
makes $s$ a generic point of $F$. The space is $T_0$ by the
[construction](row-incidence-spaces.md), proving sobriety.

For coherence take compact saturated subsets $K,L$. Each is the
intersection of its compact open supersets, since every open superset
contains a compact open superset by compactness and the compact open
basis. The intersections $A\cap B$, for compact open $A\supseteq K$
and $B\supseteq L$, form a nonempty filtered family of compact open sets
by the [compact intersection property](row-incidence-spaces.md).
Their intersection is $K\cap L$. By
[well-filteredness](sober-implies-well-filtered.md), the union of any
open cover of $K\cap L$ contains one such $A\cap B$. Its finite
subcover covers $K\cap L$. $\blacksquare$
