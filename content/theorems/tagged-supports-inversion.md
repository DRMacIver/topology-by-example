---
name: Homeomorphisms of a punctured tagged ccc complex are not a topological group in the compact-open topology
kind: general
concerns: {properties: [compact-open-homeo-group, locally-compact, strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.Independence.Punctured.not_compactOpenHomeoGroup
---
## Statement

For every [ccc complex](punctured-ccc-complex-extent.md) with a nonempty
vertex set $E$, the homeomorphisms of the
[punctured tagged space](tagged-supports-aperiodic.md) fail to form a
[topological group in the compact-open topology](../properties/compact-open-homeo-group.md).

## Proof

Fix a vertex $i$, put $a=(i,0)$, and let $p$ be the singleton support
$\{a\}$. Write $V$ for the clopen set of supports containing $a$.
Use the [inversion test](compact-open-inversion-point-test.md) with
compact $K$ and open neighbourhood $U$ of $p$.

Choose a finite set of coordinates $F$ satisfying two requirements.
Agreement with $p$ on $F$ implies membership in $U$, by the product
topology. Also $F$ meets every support in $K$, by taking a finite
subcover from the cover by coordinate hits. Put
$$W=\{S:S\cap(F\setminus\{a\})=\varnothing\}.$$
Then $W$ is clopen, $W\cap K\subseteq V$ and $W\cap V\subseteq U$.

In row $i$, read bit zero followed by the tail after every tag in $F$.
Replace the initial words $1,01,00$ of this sequence respectively by
$11,10,0$, leaving the remaining bits in order. This homeomorphism of
the row fixes the empty row, so it preserves admissibility. It
preserves $W$ in both directions since the other tested bits are fixed.
Use this change on $W$ and the identity elsewhere.

A point of $K$ that moves is in $W\cap V$ and stays there, so both
points are in $U$. But the inverse sends $p$, which begins with $10$
on the selected bits, to a support beginning with $01$, outside $V$.
The test applies. $\blacksquare$
