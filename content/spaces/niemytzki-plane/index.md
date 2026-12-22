---
name: Niemytzki plane
aliases: [Moore plane, Niemytzki's tangent disc topology, tangent disc topology]
cross_ids:
  steen-seebach: [82]
  pi-base: S000074
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Niemytzki
  module: TopologyByExample.Spaces.NiemytzkiPlane
references:
  - {source: willard, locator: "Exercise 4B", note: "definition, as the Moore plane"}
  - {source: willard, locator: "14.11(a), 15.3(b)", note: "completely regular but not normal"}
forms:
  subject: the Niemytzki plane
---
## Definition

Let $H = \{(x, y) \in \mathbb{R}^2 : y > 0\}$ be the open upper half-plane and
$L = \{(x, 0) : x \in \mathbb{R}\}$ the $x$-axis. For $x \in \mathbb{R}$ and $r > 0$ let
$$D_r(x) = \{(a, b) \in \mathbb{R}^2 : (a - x)^2 + (b - r)^2 < r^2\} = \{(a, b) \in \mathbb{R}^2 : (a - x)^2 + b^2 < 2rb\},$$
the open disc of radius $r$ centred at $(x, r)$. It lies in $H$, since $2rb > 0$ forces
$b > 0$, and it touches $L$ only in its boundary point $(x, 0)$: it is *tangent* to $L$ at
$(x, 0)$. For fixed $x$ the discs $D_r(x)$ increase with $r$, since $2rb \le 2sb$ when $r \le s$
and $b > 0$.

The **Niemytzki plane** is the closed upper half-plane $N = H \cup L$ with the topology in which a
set $U \subseteq N$ is open if

- each point $p \in U \cap H$ is the centre of a Euclidean open disc contained in $U$, and
- for each point $(x, 0) \in U$ there is an $r > 0$ with $D_r(x) \subseteq U$.

These sets form a topology: the conditions are preserved by unions, and by intersections of two
sets, since the discs centred at a point, and the discs $D_r(x)$ for a fixed $x$, increase with
the radius.

Each $D_r(x)$ is open in $N$, being an open subset of $H$ in the Euclidean topology, and so is
$\{(x, 0)\} \cup D_r(x)$. Hence a point of $H$ has its Euclidean neighbourhoods, and the sets
$\{(x, 0)\} \cup D_r(x)$, $r > 0$, form a neighbourhood base at a point $(x, 0)$ of $L$.

## Description

The Niemytzki plane is the classical example of a completely regular space that is not normal. It
is [Hausdorff](t2.md), [completely regular](completely-regular.md),
[separable](separable.md) and [first countable](first-countable.md). But the $x$-axis is
[a closed set, discrete as a subspace, of cardinality $\mathfrak{c}$](results/axis-closed-discrete.md),
and [a separable space with such a set is not normal](../../theorems/jones-lemma.md), so the
plane is [not normal](../../theorems/jones-lemma-implies-not-normal.md), and for the same reason
[not countably paracompact](../../theorems/jones-lemma-implies-not-countably-paracompact.md), although it is [countably metacompact](countably-metacompact.md). Being regular, since
[completely regular spaces are regular](../../theorems/completely-regular-implies-regular.md),
but not normal, it is not
Lindelöf, since [regular Lindelöf spaces are normal](../../theorems/regular-lindelof-implies-normal.md).
The axis itself, being discrete and
uncountable, is not separable, so a subspace of a separable space need not be separable.

Away from the axis nothing unusual happens: the open half-plane $H$
[is an open subspace carrying its Euclidean topology](results/open-half-plane-euclidean.md), and
the whole topology [is finer than the Euclidean one](results/finer-than-euclidean.md). A vertical
segment from a point of the axis enters every disc tangent there, so the plane is
[path connected](path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md); it
is a [Baire space](baire.md). It is [not pseudocompact](pseudocompact.md), and
[no point of the axis has a compact neighbourhood](weakly-locally-compact.md).
