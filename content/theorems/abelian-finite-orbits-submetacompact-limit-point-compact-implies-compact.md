---
name: Compactness for submetacompact limit point compact spaces with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, submetacompact, limit-point-compact]
conclusion: compact
status: lean
lean: TopologyByExample.AbelianExceptionalPoints.compact_of_submetacompact
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[limit point compact](../properties/limit-point-compact.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [compact](../properties/compact.md).

## Proof

Let $E$ consist of points with a distinct topologically indistinguishable
partner. For such a pair $x,y$, the transposition swapping them is a
homeomorphism. Its conjugate by any homeomorphism $h$ swaps $h(x)$ and
$h(y)$. Since the group is abelian these transpositions agree, so the
pair is an entire orbit. Thus $E$ is finite.

For each $x$, the closure of $\{x\}$ is compact. To a cover of this closure
by ambient open sets add its complement and take an open refinement finite
at $x$. The finitely many members containing $x$ cover the closure,
since every open set meeting it contains $x$.

If a singleton closure misses $E$, it is a nonempty compact T₀ subspace
and has a closed point, which is also closed in the whole space. Thus
every point specialises to a closed point or to a member of $E$. An open
family covering those points covers the space.

Suppose a countable open cover has no finite subcover. Fix finitely many
members covering $E$. For each $n$, choose a closed point outside those
members and the first $n$ members of the cover. The chosen set is infinite
and meets each cover member in a finite set. At any point, take a cover
member containing it and remove the other chosen points in that member.
This leaves an open neighbourhood witnessing that the point is not an
accumulation point of the chosen set. This contradicts limit point
compactness, proving countable compactness.

The [submetacompact case of the countable compactness criterion](countably-compact-submetacompact-implies-compact.md)
therefore gives compactness. $\blacksquare$
