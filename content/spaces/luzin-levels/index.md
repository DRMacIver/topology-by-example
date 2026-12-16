---
name: Luzin levels with diamond sequences
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LuzinLevels.Space required_pos_diamond
  module: TopologyByExample.Spaces.Polish.Bundle11
forms:
  subject: the space of Luzin levels with diamond sequences
references:
  - source: juhasz-kunen-rudin-1976
    locator: '§2, pp. 1001–1004'
    note: 'Inspiration for the Luzin levels and the separation argument. The choice of sequences here uses diamond.'
---
## Definition

Assume [diamond](../../axioms/diamond.md). The points are triples
$x=(\alpha,n,k)\in\omega_1\times\mathbb N\times\mathbb N$.
Call $\alpha$ the rank $r(x)$ and $n$ the height $h(x)$.
Choose distinct [real labels](results/labels.md) $p(x)$, dense
at each fixed rank and height, such that every closed nowhere dense
subset of $\mathbb R$ contains only countably many labels.

Fix a diamond sequence $(D_\alpha)$ and an injection
$c:\{0,1\}\times X\to\omega_1$, possible since $|X|=\aleph_1$.
At $x$ of rank $\alpha$ the guess on side $j\in\{0,1\}$ is
$$
A_j(x)=\{y:r(y)<\alpha,\ c(j,y)\in D_\alpha\}.
$$
Call a sequence $(y_i)$ suitable at $x$ if

* $p(y_i)\to p(x)$,
* $r(y_i)\le\alpha$ and $h(y_i)\le h(x)$ for all $i$,
* for each $\beta<\alpha$, eventually $r(y_i)>\beta$.

For each $x,j$ choose a suitable sequence with all terms in $A_j(x)$
if possible. Otherwise choose any suitable sequence, for example
the constant sequence at $x$.

A set is open if it contains a tail of both chosen sequences at
every point it contains. This condition is preserved by arbitrary
unions and finite intersections.

## Description

The real labels give a [separable metrizable compression](separable-compression.md).
The space is [Hausdorff](t2.md) and [normal](normal.md).
It [fails countable metacompactness](countably-metacompact.md)
because sets whose labels fill a common region at bounded heights
have [common limit points at arbitrarily large heights](results/simultaneous.md).
