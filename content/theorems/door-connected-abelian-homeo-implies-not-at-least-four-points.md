---
name: 'Connected door spaces with an abelian homeomorphism group have at most three points'
kind: implication
hypotheses: [door, connected, abelian-homeomorphism-group]
conclusion: ~at-least-four-points
status: lean
lean: TopologyByExample.DoorSpace.cardinal_lt_four_of_connected_abelian
---
## Statement

A [connected](../properties/connected.md) [door space](../properties/door.md) with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) does not have [at least four points](../properties/at-least-four-points.md).

## Proof

Let $X$ be such a space and suppose that it has at least four points. The space $X$
[is finite](door-abelian-homeo-implies-finite.md). By connectedness no singleton is both open and closed, so each
singleton is either open or closed, but not both. There are
[at most two points of each kind](door-abelian-homeo-kinds.md). Hence there are points $a \neq b$ whose singletons are
not closed, and points $c \neq d$ whose singletons are not open.

Since $X$ is finite, $c$ has a smallest open neighbourhood. It is not $\{c\}$, so it contains a point $p \neq c$, and
$c \in \overline{\{p\}}$. In the same way there is a point $q \neq d$ with $d \in \overline{\{q\}}$. As $c \neq d$, the
[theorem on specialisations](door-specialisations.md) gives $p = q$. One of $a$ and $b$ differs from $p$. Call it $b'$. Its
singleton is not closed, so there is a point $e \neq b'$ in $\overline{\{b'\}}$. The same theorem, applied to the
pairs $(b', e)$ and $(p, c)$, gives $e = c$, and applied to $(b', e)$ and $(p, d)$ it gives $e = d$. This contradicts
$c \neq d$. $\blacksquare$
