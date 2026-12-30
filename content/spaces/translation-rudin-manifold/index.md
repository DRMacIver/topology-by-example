---
name: Rudin's manifold with vertical translations
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RudinDiagonal.Surface
  module: TopologyByExample.Spaces.ChartDimension.Results
references:
  - {source: rudin-1990-two-manifolds, locator: "§1, pp. 138–140", note: "Underlying construction. The vertical changes of parameter are modified here."}
forms:
  subject: Rudin's manifold with vertical translations
---
## Definition

Take $J=(0,1)$ and write
$$
A=J\times J,\qquad B=J\times(-1,0),\qquad M=A\cup B.
$$
Use the collapse $p(x,y)=(x,\max(y,0))$. For $S\subseteq M$ let
$D(S)=\{x\in J:(x,0)\in\overline{p(S)}\}$, using ordinary closure in
$J\times\mathbb R$.

Use the [construction of Rudin's manifold](../rudin-manifold/index.md)
with one change. Fix an increasing homeomorphism $h:J\to\mathbb R$.
When copying the strip at $z_n$ with selected point $(z_n,-t_n)$ into
the chart at $a$, use the formula
$$
f_a(x,y)=f_{z_n}(x,e_n(y)),\qquad
e_n(y)=h^{-1}\big(h(y)+h(t_n)-h(1/2)\big).
$$
Keep the same requirements, choice of centres, upper charts and
interpolations. The new $e_n$ is an increasing homeomorphism of $J$
sending $1/2$ to $t_n$. It runs through the entire vertical parameter
interval, so all uniform height bounds on the copied strips are
unchanged. As before $f_a(a,y)=(a,-y)$, and $U\subseteq M$ is open
if and only if $U\cap A$ and every $f_a^{-1}(U)$ are open in the
ordinary square $A$.

## Description

The change of parameter gives a
[different homeomorphism type](results/distinct-atlases.md).
This [normal Hausdorff](normal-hausdorff.md) surface has
[plane charts](locally-n-euclidean.md) and a
[$G_\delta$-diagonal](gdelta-diagonal.md). It is
[not submetrizable](submetrizable.md). Every continuous real-valued
function is [constant on all but countably many lower fibres](results/constant-fibres.md).
The [square fails normality](results/non-normal-square.md).

The surface is [path connected](path-connected.md),
[separable](separable.md) and
[countably paracompact](countably-paracompact.md). It has
[countable extent](countable-extent.md) and a
[discrete subspace of cardinality continuum](results/discrete-subset.md).
The [fundamental group](results/fundamental-group.md) is free of rank
$\mathfrak c$, and all higher homotopy groups vanish.
It has [covering dimension two](results/dimension.md) and can be
covered by three zero-dimensional subspaces, the least possible number.

Its [shrinking property is equivalent to the continuum hypothesis](shrinking.md).
When that hypothesis fails, the surface is
[collectionwise normal and countably paracompact but fails shrinking](results/nonshrinking.md).
