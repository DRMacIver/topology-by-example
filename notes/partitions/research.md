# Partition topologies on all 312 properties

At `68f154300` the full unconditional theory has 1,327 candidates. The
[Artinian classification](../artinian/README.md) covers the 75 with finitely
many blocks. There are 1,200 nonhomogeneous candidates with infinitely many
blocks. The search uses all candidates, including conditional exclusions.

For the remaining cases write the space as a disjoint union of indiscrete
sets indexed by a discrete set. The existing theorem
`IndiscreteFibres.exists_with_sizes` constructs it from positive cardinal
labels. The proposed tests are as follows. A set without accumulation
points uses only singleton blocks. Dispersion requires deleting all but at
most one point from each block. Automorphisms move blocks of a common size
freely, and the orbits correspond to distinct sizes. With infinitely many
blocks the automorphism group has elements of infinite order. If sizes are
unbounded among the finite cardinals, take a cycle in each block. Otherwise
one can permute infinitely many equal blocks, or act inside an infinite block.

The coordinator owns the count, the realizability conditions on cardinal
labels, constructions, replay and integration. The three parcels own the
topological tests. These are proposed arguments until checked.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

## Proposed construction for the mixed case

Take $s$ singleton blocks. For each $n$ take $b$ blocks of cardinal
$f(n)>1$, with $b$ infinite. The quotient has size $\max(s,b)$.
For an infinite target $k$ it suffices to bound $s,b,f(n)$ by $k$,
attaining the bound at one of these cardinals. Distinct block sizes
or a singleton block ensure nonhomogeneity.

For spaces without local injective paths, put a block of size two in
the list. Add a block of size three, countably infinite size or size
$k$ according to local finiteness and local countability. If there are
infinitely many orbits, also use all finite sizes above one. With
local paths use sizes $\mathfrak c,k$ and, for infinitely many orbits,
a countably infinite sequence of different cardinals between them.
The countable dispersion test is $b=\aleph_0$ and local countability.
A scan of these templates predicts 573 of the 1,200 mixed assignments.
The rest violate one of six necessary conditions on the action, local
paths or dispersion. These counts await verification.

This supplement was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
