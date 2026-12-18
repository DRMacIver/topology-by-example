---
name: Recognising the long circle by a missing half-line chart
kind: characterisation
hypotheses: [locally-orderable, regular, path-connected, ~separable, ~locally-half-line]
spaces: [long-circle]
status: lean
lean: TopologyByExample.OrderedRecognition.longCircle
---
## Statement

A nonseparable [regular](../properties/regular.md),
[path connected](../properties/path-connected.md),
[locally orderable](../properties/locally-orderable.md) space in which
some point lacks a [half-line chart](../properties/locally-half-line.md)
is homeomorphic to the [long circle](../spaces/long-circle/index.md).

## Proof

Choose such a point $p$. The space $X$ is
[Hausdorff](locally-orderable-regular-implies-tychonoff-space.md) and
has no isolated point. It cannot be linearly orderable, since then it
would be [locally path connected](linearly-orderable-path-connected-implies-locally-path-connected.md)
and hence have [half-line charts](locally-orderable-locally-path-connected-not-has-isolated-point-implies-locally-half-line.md)
everywhere. Consequently $X$ is
[compact](noncompact-connected-regular-locally-orderable-implies-linearly-orderable.md).

Put $Y=X\setminus\{p\}$. Given $a,b\in Y$, join $a$ to $p$ and then
$p$ to $b$ by a path. Its image is an
[arc or a circle](locally-orderable-unique-sequential-limits-implies-abelian-fundamental-group.md).
It cannot be a neighbourhood of $p$, since a half-line chart in the
image could then be restricted to an open neighbourhood of $p$ in $X$.
Thus it is an arc with endpoint $p$. Removing that endpoint leaves a
path from $a$ to $b$ in $Y$.

The space $Y$ is nonseparable, since adding one point preserves
separability. It is not countably compact. Indeed, remove $p$ from any
arc as above. The remainder is closed in $Y$ and second countable.
Countable compactness would make it compact, contradicting the fact
that $p$ is a limit point.

The open connected subspace $Y$ is regular and locally orderable,
by taking connected open neighbourhoods inside ordered charts. Thus it
is [linearly orderable](noncompact-connected-regular-locally-orderable-implies-linearly-orderable.md),
and path connectedness gives it
[local path connectedness](linearly-orderable-path-connected-implies-locally-path-connected.md)
and [half-line charts](locally-orderable-locally-path-connected-not-has-isolated-point-implies-locally-half-line.md).
Of the [long ray](long-ray-characterisation.md),
[long line](long-line-characterisation.md) and
[open long ray](open-long-ray-characterisation.md), only the open long
ray fails countable compactness. Hence $X$, the one-point
compactification of $Y$, is the long circle. $\blacksquare$
