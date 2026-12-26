---
name: Instantaneous avoidance when the punctured space is locally Menger
kind: general
concerns:
  properties: [metrizable, menger, locally-compact]
status: lean
lean: TopologyByExample.UnstablePoint.smallPushes_iff_instantPush_of_locallyMenger_compl
---
## Statement

Let $a$ be a point of a metric space $X$. Suppose each point of
$Y=X\setminus\{a\}$ has a [Menger](../properties/menger.md)
neighbourhood in $Y$. Then $a$ is
[homotopically unstable](unstable-point-localization.md) if and only
if a homotopy starting at the identity misses $a$ at every positive
time.

## Proof

Suppose $a$ is homotopically unstable. Choose a deformation witnessing
this and write $g:X\to Y$ for its last map. We find a clopen part of
$Y$ containing $g(a)$ and covered by countably many Menger subspaces.

For each $y\in Y$ choose a Menger neighbourhood $K_y$. By
paracompactness, take a locally finite open cover $(V_y)_{y\in Y}$
with $V_y\subseteq K_y$. Each $V_y$ meets only countably many
members of the cover. Indeed, $K_y$ is Lindelöf, so countably many
neighbourhoods each meeting finitely many members suffice to cover it.

Start with a member containing $g(a)$. At each successive stage add
all members meeting one already chosen. After countably many stages
we have chosen only countably many members. Their union $P$ is clopen,
since every unchosen member misses $P$. The corresponding $K_y$
cover $P$.

Each $y\in Y$ is [joined to $g(y)$ in $Y$](unstable-point-path-components.md).
Hence $g^{-1}(P)$ is a neighbourhood of $a$ contained in
$P\cup\{a\}$. The countably many chosen $K_y$ together with $\{a\}$
therefore form a Menger neighbourhood of $a$ by taking their union.
Apply the [Menger neighbourhood criterion](menger-unstable-point.md).
Its reverse implication works in every metric space. $\blacksquare$
