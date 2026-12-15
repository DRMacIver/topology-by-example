---
name: Artinian spaces have finitely generated fundamental groups
kind: implication
hypotheses: [artinian]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.ArtinianSpace.fgFundamentalGroup
---
## Statement

Every [Artinian](../properties/artinian.md) space has
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Write $y\le z$ if $y\in\overline{\{z\}}$. Choose a
[finite cofinal subset](artinian-subsets-have-finite-cofinal-sets.md)
$P$ and assign each $y$ a point $p(y)\in P$ above it. For each
$a,b\in P$ choose a finite cofinal subset $Q(a,b)$ of the common lower
bounds of $a,b$.

The space is [Alexandrov](artinian-implies-alexandrov.md), so the
[loops obtained from upward steps](alexandrov-fundamental-group-generators.md)
generate the fundamental group. Fix a basepoint. Choose an access path
$t_a$ from it to each reachable $a\in P$. To reach $y$ in the same path
component, take $t_{p(y)}$ and then step down to $y$.

For the generator arising from $y\le z$, put $a=p(y)$ and $b=p(z)$.
Between $t_a$ and the reverse of $t_b$ the loop traverses
$$
a\longrightarrow y\longrightarrow z\longrightarrow b.
$$
Choose $q\in Q(a,b)$ above $y$. All these points, including $q$, lie
in the least open neighbourhood of $y$, which contracts to $y$.
Thus the middle path is homotopic relative to its endpoints to
$a\longrightarrow q\longrightarrow b$. With the access paths fixed,
only finitely many triples $(a,b,q)$ occur. $\blacksquare$
