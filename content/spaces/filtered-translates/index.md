---
name: The line with convergent integer translates and a free ultrafilter
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FilteredTranslates.Space
  module: TopologyByExample.Spaces.FilteredTranslates
forms:
  subject: the line with convergent integer translates and a free ultrafilter
---
## Definition

Fix a free ultrafilter $\mathcal U$ on $D=\mathbb N=\{0,1,\ldots\}$.
Give $X=\mathbb R$ the following topology. An ordinarily open set
$U$ is open in $X$ if it satisfies both conditions below.

* Whenever $x\in U$ is nonintegral or $x=0$, the points $x+n$
  belong to $U$ for all sufficiently large $n\in\mathbb N$.
* If $U$ is nonempty, then $U\cap D\in\mathcal U$.

These conditions are preserved by arbitrary unions and finite
intersections. Thus the sequence $n$ converges to $0$, and for each
nonintegral $x$ the sequence $x+n$ converges to $x$.

## Description

The space has [$G_\delta$ points](gdelta-points.md) and
[closed retracts](closed-retracts.md).
Its [compact subspaces detect closedness](k1-space.md) and
[have compact pairwise intersections](coherent.md).
The natural numbers form a [compact set that is not closed](kc-space.md),
although its inverse image under every continuous map from a
[compact Hausdorff space](k2-space.md) is closed. In particular
$X$ is [not a $k_3$-space](../../theorems/k3-space-implies-k2-space.md).
