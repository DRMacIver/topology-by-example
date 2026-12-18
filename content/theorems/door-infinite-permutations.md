---
name: 'Permutations supported on an infinite subset of a door space'
kind: general
concerns: {properties: [door, finite, abelian-homeomorphism-group, torsion-homeomorphism-group, countable-homeomorphism-group]}
status: lean
lean: TopologyByExample.DoorSpace.infinite_support
---
## Statement

Every infinite [door space](../properties/door.md) $X$ contains an infinite set $D$ such that
each permutation of $D$, extended by the identity outside $D$, is a
homeomorphism of $X$.

## Proof

For a discrete space take $D=X$. If there are at least two nonisolated
points, let $\mathcal U$ be the ultrafilter in the
[description of the topology](door-ultrafilter-presentation.md).
There are infinitely many isolated points or infinitely many nonisolated
points. Split an infinite set of points of one kind into two infinite
sets, and take for $D$ a part outside $\mathcal U$. A permutation
supported on $D$ preserves the set of isolated points. The preimage of
each $U\in\mathcal U$ contains $U\setminus D$, which still belongs to
$\mathcal U$. Hence the permutation is continuous, as is its inverse.

Now suppose $p$ is the only nonisolated point. We need only check
continuity at $p$. If some open neighbourhood of $p$ has infinite
complement, take that complement as $D$. The permutation fixes the
neighbourhood pointwise.

Otherwise every open neighbourhood of $p$ is cofinite. Choose an infinite
set $D$ of isolated points whose singletons are either all closed or
all nonclosed. In the first case, given an open neighbourhood $U$ of $p$,
only finitely many points of $D$ can be sent outside $U$. Removing them
from $U$ leaves an open neighbourhood mapped into $U$. In the second
case every open neighbourhood of $p$ contains $D$. Indeed, if it missed
$x\in D$, adjoining all other isolated points except $x$ would give an
open complement of $\{x\}$. Thus in this case every open neighbourhood
of $p$ is preserved. The same arguments apply to the inverse. $\blacksquare$
