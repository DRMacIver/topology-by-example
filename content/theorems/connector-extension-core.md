---
name: A strong deformation retraction of the connector extension
kind: general
concerns:
  operators: [connector-extension]
status: lean
lean: TopologyByExample.ConnectorExtension.deformation
---
## Statement

The [connector extension](../operators/connector-extension.md) $J(X)$
strongly deformation retracts onto the subspace
$$
K(X)=\{g,w\}\cup\{c_x:x\in X\}.
$$

## Proof

First send each tip $d_x$ to its connector $c_x$ and fix everything
else. Call this map $r$. Next consider the map $s$ that fixes $K(X)$,
takes all of $X$ to $g$, and takes all the tips to $w$.

Both maps are continuous. Inverse images under $r$ change membership
only for tips, and a connector in such an inverse image brings its tip
with it. Inverse images under $s$ have trace on $X$ either empty or all
of $X$. Whenever one contains a connector it contains $X$, both common
points and all tips.

For any $z$, every open set containing $r(z)$ contains both $z$ and
$s(z)$. The homotopy from the identity to $r$ can therefore stay at the
identity until the last instant and then switch to $r$. The homotopy
from $r$ to $s$ switches to $s$ immediately after the first instant.
Each is continuous by the open-set condition, and both fix $K(X)$
pointwise. Their concatenation gives the claimed deformation.
$\blacksquare$

Both maps commute with the maps induced by continuous maps of the
original spaces. The subspace $K(X)$ has a particularly simple topology.
Each common point is isolated, and any set containing a connector must
contain both common points to be open. These conditions suffice, since
a set containing both common points extends to an open set by
adjoining $X$ and all tips.
