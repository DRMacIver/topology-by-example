---
name: 'Closures of open sets as zero sets'
order: 39
status: lean
lean: TopologyByExample.ThinDeletion.zero_closure
when: [perfectly-normal]
---
## Statement

For [perfectly normal](../../../properties/perfectly-normal.md)
$X$, the closure of each open subset of $X_\kappa$ is a zero set.

## Proof

The [closure formula](alpha-class.md) identifies this closure
with an originally closed set. By perfect normality it is
the zero set of a continuous real function on $X$, which
[stays continuous](continuous.md). $\blacksquare$
