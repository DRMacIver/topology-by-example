---
name: Connector extension
arity: 1
lean: TopologyByExample.ConnectorExtension {arg1}
notation: 'J({arg1})'
phrase: the connector extension of {arg1}
---
## Definition

To a space $X$ adjoin two points $g,w$ and, for each $x\in X$, a
connector $c_x$ and a tip $d_x$. All these new points are distinct.
A set $U$ is open if $U\cap X$ is open in $X$ and both of the
following hold for every $x\in X$.

* If $x\in U$, then $g\in U$.
* If $c_x\in U$, then $x,w,d_x\in U$.

These two conditions are preserved by arbitrary unions and intersections.
The condition on the trace on $X$ then gives a topology. Every open
subset $V$ of $X$ is the trace of the open set $V\cup\{g\}$.

## Notes

The connectors give parallel paths between $g$ and $w$. Two connectors
together with $g,w$ form a [pseudocircle](../spaces/pseudocircle/index.md).
Any one connector can be distinguished from all the others by a
[retraction](../theorems/connector-extension-loops.md) onto such a
pseudocircle. The isolated tips allow an open cover to
[detect how many connectors it uses](../theorems/connector-extension-weakly-lindelof.md).

A continuous map $f:X\to Y$ extends by taking $c_x$ to $c_{f(x)}$
and $d_x$ to $d_{f(x)}$ and keeping $g,w$ fixed. The inverse image of
an open set has open trace by continuity of $f$, and satisfies both
conditions above. This extension preserves identities and composition.

The construction separates two roles of the index space. For a nontrivial
$T_1$ space the [abstract homeomorphism group](../theorems/connector-extension-symmetry.md)
remembers the symmetry of $X$. On the other hand, there is a
[natural strong deformation retraction](../theorems/connector-extension-core.md)
onto the two common points together with the connectors. The topology
of that subspace depends only on the underlying set of $X$.
In particular [any bijection](../theorems/connector-extension-relabel.md)
between underlying sets gives a homotopy equivalence of the extensions.

For example, apply $J$ to [van Mill’s Boolean group](../spaces/van-mill-boolean-group/index.md).
The extension is path connected and first countable. It retains an
abelian torsion homeomorphism group and has only finitely many orbits,
yet it is neither weakly Lindelöf nor semiregular, and its fundamental
group at $g$ is not finitely generated.
