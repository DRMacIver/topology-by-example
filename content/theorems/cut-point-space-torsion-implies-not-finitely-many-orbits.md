---
name: Cut-point spaces with torsion homeomorphism group have infinitely many orbits
kind: implication
hypotheses: [cut-point-space, torsion-homeomorphism-group]
conclusion: ~finitely-many-orbits
status: lean
lean: TopologyByExample.CutPointSpace.not_finitelyManyOrbits_of_torsion
---
## Statement

A [cut-point space](../properties/cut-point-space.md) with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
cannot have [finitely many orbits](../properties/finitely-many-orbits.md).

## Proof

Write $X\setminus\{p\}=A\cup B$ as a separation. Each side together
with $p$ is connected. Indeed, a nonempty clopen part of $B\cup\{p\}$
missing $p$ would be clopen in $X$. It is closed since its closure misses
$A$, and open since an open representative missing $p$ can be intersected
with $X\setminus\overline A$.

Suppose a homeomorphism $g$ takes $p$ into $A$. The connected set
$g^{-1}(B\cup\{p\})$ misses $p$, so it lies on one side. If it lay in
$B$, then $g(A)\subseteq A$ and no positive iterate of $g$ could take
$p$ back to itself. Thus $g^{-1}(B\cup\{p\})\subseteq A$.

If also $h(p)\in B$ for some homeomorphism $h$, then $k=g^{-1}h$
takes $p$ into $A$ and $k^{-1}$ takes $p$ into $B$. This contradicts
the preceding observation applied to $k$. Hence no cut separates two
points belonging to the orbit of the cut point.

Now colour the points by their orbits, supposing there are only finitely
many colours. Fix a root $b$. At each $p$ choose a separation as above
and let $F(p)$ be a side missing $b$. If $q\in F(p)$, then
$F(q)\cup\{q\}\subseteq F(p)$, since $X\setminus F(p)$ is connected,
contains $b$ and misses $q$.

Choose $a$ with as few colours as possible on $F(a)$. Pick $y\in F(a)$.
The nested side $F(y)$ has all the same colours, so it contains a point
$p$ of the colour of $y$. In turn $F(p)$ contains a point $x$ of this
colour. Now $x$ and $y$ are on opposite sides of the cut at $p$,
a contradiction. $\blacksquare$
