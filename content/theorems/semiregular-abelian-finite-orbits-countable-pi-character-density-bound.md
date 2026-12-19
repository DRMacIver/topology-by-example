---
name: Counting points by translates of local π-bases
kind: implication
hypotheses: [semiregular, abelian-homeomorphism-group, finitely-many-orbits, countable-pi-character, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.OrbitRestrictions.card_bound
---
## Statement

Let $X$ be [semiregular](../properties/semiregular.md) with
[countable π-character](../properties/countable-pi-character.md) and
[density at most the continuum](../properties/density-at-most-c.md).
If its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).
Countably many orbits also suffice.

## Proof

Assume $X$ is nonempty and choose a dense set $D$ of cardinality at
most $\mathfrak c$. Collect countable local π-bases at one representative
of each orbit into a single sequence $(B_n)$. To a homeomorphism $h$
assign a sequence by choosing its $n$th entry in $D\cap h[B_n]$.

If $h,k$ have the same sequence, then $h[U]$ and $k[U]$ meet for every
nonempty open $U$. Indeed, some homeomorphism $g$ takes a representative
into $U$, so $g[B_n]\subseteq U$ for some $n$. Applying $g$ to the common
entry and using commutativity proves the assertion.

For any regular open $V$ the open set $k[h^{-1}[V]]$ lies in $\overline V$.
Otherwise $h^{-1}[V]\cap k^{-1}[X\setminus\overline V]$ would be a
nonempty open set with disjoint images. Consequently $k[h^{-1}[V]]$
lies in $V$. Interchanging $h,k$ and using semiregularity shows that
$h(x),k(x)$ are topologically indistinguishable for every $x$.

Within each orbit, choose a homeomorphism carrying the representative to
each point. If two distinct points receive equal sequences, their
transposition is a homeomorphism. Commutativity makes its support
invariant, so the orbit consists of just those two points. Thus each
sequence accounts for at most two points per orbit. There are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ sequences and only countably many
orbits. $\blacksquare$
