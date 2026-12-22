---
name: Independent loops in the connector extension
kind: transfer
operator: connector-extension
clauses:
  - [~result.finitely-generated-fundamental-group, arg1.finite]
status: lean
lean: TopologyByExample.ConnectorExtension.not_fg
lean_proof: >-
  fun h ↦ Classical.byContradiction fun hf ↦
  @TopologyByExample.ConnectorExtension.not_fg X _ (not_finite_iff_infinite.mp hf) h
---
## Statement

If $X$ is infinite, the fundamental group of its
[connector extension](../operators/connector-extension.md) at $g$ is
[not finitely generated](../properties/finitely-generated-fundamental-group.md).

## Proof

For each $x\in X$ define a map to the
[pseudocircle](../spaces/pseudocircle/index.md) with lower points
$a_0,a_1$ and upper points $b_0,b_1$. Send $c_x$ to $a_0$ and all
other connectors to $a_1$. Send $X\cup\{g\}$ to $b_0$ and $w$ and
all tips to $b_1$. The inverse image of an open set contains all of
$X$ or none of it. If it contains a connector, it contains both upper
fibres. The map is therefore continuous.

Choose $y\ne x$. The points $c_x,c_y,g,w$ give a continuous section
in that order, since every neighbourhood of either connector contains
$g,w$. Thus the induced homomorphism at $g$ surjects onto
[the infinite cyclic group](../spaces/pseudocircle/results/fundamental-group.md).

Now choose any finite collection of loops at $g$. Their images have
compact union. The open sets
$$
X\cup\{g,w,c_z,d_z\}\qquad (z\in X)
$$
cover the extension, and each contains only one connector. By a finite
subcover the loops together meet only finitely many connectors. Choose
$x$ with $c_x$ missed by them all.

Under the map for this $x$, every chosen loop misses $a_0$. The
remaining three points form a contractible space, since $a_1$ lies
below both of its other points. Thus every chosen class maps to the
identity. Since the homomorphism is onto a nontrivial group, these
classes cannot generate. $\blacksquare$
