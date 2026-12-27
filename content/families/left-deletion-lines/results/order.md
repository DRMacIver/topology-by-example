---
name: 'Homeomorphisms preserve order'
order: 6
status: lean
lean: TopologyByExample.LeftDeletion.Line.increasing
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, Lemma 6.3, p. 868'
    note: 'The argument for the dyadic rule.'
---
## Statement

Every homeomorphism between two left deletion lines is strictly
increasing.

## Proof

Suppose $x<y$ yet $h(y)<h(x)$. We show that $h(z)<h(y)$ for
every $z>y$. Equality is impossible by injectivity. If
$h(z)\ge h(x)$, the image of $[y,z]$ contains $h(x)$ because
[intervals are connected](intervals.md) and the projection to the
ordinary target line is continuous. If $h(y)<h(z)<h(x)$, the image
of $[x,y]$ similarly contains $h(z)$. Either case contradicts
injectivity.

Now take a [sequence above $y$](right-sequences.md) converging to $y$.
Its image converges to $h(y)$ from below, contradicting the
[obstruction on the left](left-sequences.md). $\blacksquare$
