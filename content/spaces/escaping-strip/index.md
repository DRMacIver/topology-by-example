---
name: Descending strip with forbidden heights
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Escaping.Space required_pos_diamond
  module: TopologyByExample.Spaces.EscapingStrip
forms:
  subject: the descending strip with forbidden heights
---
## Definition

Assume [diamond](../../axioms/diamond.md). Take the
[auxiliary space](results/auxiliary-space.md) $Y$ on $I=\omega_1$
with its compact open neighbourhoods $D_i$, closed sets $E_i$ and
function $d\colon I\to(0,1)$. Write $G_i=D_i\cup E_i$.

Give $I$ the cocompact topology $Y'$ whose nonempty open sets are
the complements of compact subsets of $Y$. These sets together with
the empty set form a topology since compact subsets of a Hausdorff
space are closed under finite unions and under intersections of
nonempty families. Give $H=(0,1)$ the
topology of lower rays $(0,v)$ for $0\le v\le 1$. From the product
$Y'\times H$ delete one point in each vertical fibre, taking the
subspace
$$
X=\{(i,t)\in Y'\times H:t\ne d(i)\}.
$$
Thus a basic neighbourhood of $(i,t)$ in $X$ consists of the points
$(j,s)\in X$ with $j\notin C$ and $s<v$, for some compact subset
$C$ of $Y$ missing $i$ and some $t<v\le 1$.

## Description

The deleted heights force every compact set to project onto
[only countably many ordinals](results/compact-projections.md).
Consequently [no point has a compact neighbourhood](nowhere-locally-compact.md).
Yet the space is [core-compact](core-compact.md), and the compact
sets still [detect openness](k1-space.md). Controlling the projections
also gives the [$k$-Rothberger property](k-rothberger.md), hence
[the $k$-Menger property](../../theorems/k-rothberger-implies-k-menger.md).
