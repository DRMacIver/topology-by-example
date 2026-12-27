---
name: 'Line with dyadic left deletions'
aliases: [van Mill’s connected CDH line]
family: left-deletion-lines
hypothesis: [dyadic]
hypothesis_phrase: 'the dyadic sum determines smallness'
witness:
  I: 'TopologyByExample.LeftDeletion.vanMill'
witness_proofs:
  dyadic: rfl
example: 'the rule in which the dyadic sum determines smallness'
example_name: 'the line with dyadic left deletions'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.LeftExtraStudy
forms:
  subject: 'the line with dyadic left deletions'
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, pp. 867–868, Lemmas 6.1–6.3'
    note: 'The definition by the dyadic sum on successive intervals, with regularity, the Lindelöf property, countable dense homogeneity, connectedness and the failure of strong 2-homogeneity.'
---
## Definition

On $\mathbb R$ take the
[left deletion topology](../../families/left-deletion-lines/index.md)
for which $F$ is small at $x$ if
$$
\sum_{n\ge0} 2^n \lambda^*(F\cap[x-2^{-n},x))<\infty,
$$
with $\lambda^*$ denoting Lebesgue outer measure. Thus a basic
neighbourhood at $x$ is $U\setminus F$ with $U$ ordinarily open about
$x$ and $F\subseteq(-\infty,x)$ relatively closed there and small
at $x$. Equivalently, one can use
[successive closed intervals](../../families/left-deletion-lines/results/shells.md)
in the sum.

Small sets at $x$ form an ideal by subadditivity and contain all null
sets. No interval $(a,x)$ with $a<x$ is small there, since the terms
are eventually one. The
[transport estimate](../../families/left-deletion-lines/results/transport.md)
gives invariance under the prescribed increasing homeomorphisms.

## Description

The dyadic rule permits
[open enlargements](../../families/left-deletion-lines/results/enlargement.md),
so this [connected](../../families/left-deletion-lines/values/connected.md)
and [countable dense homogeneous](../../families/left-deletion-lines/values/countable-dense-homogeneous.md)
line is [regular](../../families/left-deletion-lines/values/regular.md).
No homeomorphism can
[exchange two distinct points](../../families/left-deletion-lines/values/bihomogeneous.md).
The line [fails the Menger property](../../families/left-deletion-lines/values/not-menger.md)
since the [closed trace of the Cantor staircase](../../families/left-deletion-lines/results/trace.md)
is null.
