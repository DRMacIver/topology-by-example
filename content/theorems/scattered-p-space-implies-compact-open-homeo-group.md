---
name: Scattered P-spaces have a compact-open topological homeomorphism group
kind: implication
hypotheses: [p-space, scattered]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.compactOpenHomeoGroup_of_scattered_pSpace
---
## Statement

Every [scattered](../properties/scattered.md) [P-space](../properties/p-space.md)
has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Each homeomorphism orbit is discrete. It has an isolated point by
scatteredness, and the group acts transitively on it. Thus for
each $x$ and homeomorphism $f$ there is an open set meeting the orbit
of $x$ in $f(x)$ alone. Testing the singleton $\{x\}$ against this
set makes agreement with $f$ at $x$ an open condition.

Conversely, agreement with $f$ at finitely many suitable points is enough
to pass any given compact-open test passed by $f$. Scatteredness gives
[$T_0$](scattered-implies-t0.md). As in the
[compact set argument for P-spaces](d-space-p-space-implies-well-filtered.md),
each compact subspace $K$ has only finitely many closed points and
the closure in $K$ of each singleton contains one of them. If
$f(K)\subseteq U$ for $U$ open and $g$ agrees with $f$ on those
closed points, the relatively open set $K\cap g^{-1}(U)$ contains
all of them. It must be all of $K$.

Thus the sets of homeomorphisms that agree with $f$ at finitely many
prescribed points form a neighbourhood base at $f$. To control
$g\circ f$ at $x$, prescribe $f$ at $x$ and $g$ at $f(x)$.
To control $f^{-1}$ at $x$, prescribe $f$ at $f^{-1}(x)$.
This proves continuity of both operations. $\blacksquare$
