---
name: Hausdorff separation in the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: t2
status: lean
lean: TopologyByExample.KatetovExtension.t2_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
is [Hausdorff](../properties/t2.md) if and only if $X$ is.

## Proof

The [original copy](katetov-extension-embedding.md) is an open
subspace, so separation of pairs of original points is equivalent
to their separation in $X$.

For an original point $x$ and an added point $p$, choose an open
neighbourhood $U$ of $x$ missing from $p$. The exterior
$V=X\setminus\overline U$ belongs to $p$. Thus $U$ and
$V\cup\{p\}$ separate the two points.

For distinct added points $p,q$ choose, after interchanging them
if necessary, $U\in p\setminus q$. Its exterior $V$ belongs to $q$,
so $U\cup\{p\}$ and $V\cup\{q\}$ separate the points. $\blacksquare$
