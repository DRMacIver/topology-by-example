---
name: 'Separating generic points by countably many open sets'
kind: general
concerns:
  properties: [countable-dimensional, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.Alpha.GenericGDelta.of_layers
---
## Statement

Suppose $X$ is covered by countably many subspaces, each
[zero-dimensional](../properties/zero-dimensional.md) or
[totally disconnected](../properties/totally-disconnected.md).
In the closure $C=\overline{\{z\}}$ of each point $z$, the set
of points whose closure is $C$ is a relative $G_\delta$.

## Proof

Fix one of the subspaces $Y$. Let $D$ consist of the points of $Y\cap C$
whose closures omit $z$. Suppose $z\in\overline D$. Then
$\overline D=C$ and $D$ is hyperconnected. Indeed, two open sets
meeting $D$ both contain $z$, so their intersection meets $D$.

If $Y$ is totally disconnected, $D$ is a singleton. If $Y$ is
zero-dimensional, every two points of $D$ are indistinguishable
since a clopen set of $Y$ separating them would disconnect $D$.
In either case the closure of any point of $D$ is $\overline D=C$,
a contradiction.

Thus $X\setminus\overline D$ is an open neighbourhood of $z$.
Intersecting these neighbourhoods over all the subspaces and
restricting to $C$ leaves exactly the points with closure $C$.
$\blacksquare$

The hypothesis holds in
[countable-dimensional](../properties/countable-dimensional.md) spaces.
It also holds in spaces with a
[countable dispersion set](../properties/has-countable-dispersion-set.md),
by using the complement of the dispersion set together with its
individual points.
