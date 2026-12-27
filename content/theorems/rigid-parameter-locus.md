---
name: Preserving parameters on part of a cylinder
kind: general
concerns:
  properties: [locally-path-connected, contractible]
  spaces: [rigid-parameter-space, gate-space]
status: lean
lean: TopologyByExample.GateRigid.exists_locus
---
## Statement

Write $p:B\to P$ and $s:P\to B$ for the projection and section of the
[rigid parameter space](../spaces/rigid-parameter-space/index.md).
Let $D$ be open in $Y$, and let $q:D\to B$ and $F:B\times I\to Y$
be continuous maps satisfying $F(b,0)\in D$ and $qF(b,0)=b$ for
all $b$.

In the open set
$$
V=\{(x,t):F(s(x),t)\in D\}
$$
there is a relatively clopen set $W$ containing $P\times\{0\}$
such that $p(qF(s(x),t))=x$ throughout $W$.

## Proof

At $(x,t)\in V$ vary one cell $j$ of $s(x)$ around its distinguished
circle $(z^2,z)$, leaving all others fixed. Call the test at $j$
successful if the entire circle maps into $D$ and the first coordinate
of the $j$th cell after applying $qF$ is homotopic to $z\mapsto z^2$.
Let $W$ consist of points where all but finitely many tests succeed.
All tests succeed at time zero.

A basic neighbourhood of $(s(x),t)$ in $F^{-1}D$ restricts only
finitely many cells. Thus on a small path connected neighbourhood
of $(x,t)$ all tests outside one finite set are defined. Moving along
a path supplies a homotopy of their circle maps, so success of each
of them is constant there. This proves that $W$ is relatively clopen.

Suppose the output parameter at $(x,t)\in W$ differs from $x$ in
coordinate $i$. Choose a closed rational interval containing $x_i$
and missing the output coordinate. This exclusion persists on a
basic neighbourhood of $(s(x),t)$ in $F^{-1}D$. Choose a repetition
$j$ for this interval outside the finitely many restricted cells
and the finitely many unsuccessful tests.

The input cell $j$ may now vary over the whole cylinder
$S^1\times\mathbb C$, but the output cell must remain on the
distinguished circle. Deform the input $(z^2,z)$ to $(z^2,0)$ by
shrinking the second component. At the end the output $(a(z),g(z))$
is even in $z$ and $a=g^2$. Success of the test makes $a$ homotopic
to squaring, contradicting the
[even square root obstruction](circle-even-square-obstruction.md).
$\blacksquare$
