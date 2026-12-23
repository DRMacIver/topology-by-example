---
name: F-space in the zero-set sense
aliases: []
role: secondary
cross_ids:
  pi-base: P000248
lean: TopologyByExample.ZeroSetFSpace X
lean_invariant: TopologyByExample.Homeomorph.zeroSetFSpace_iff
forms:
  adjective: an F-space in the zero-set sense
  predicate: is an F-space in the zero-set sense
  negation: is not an F-space in the zero-set sense
  plural: are F-spaces in the zero-set sense
  plural_negation: are not F-spaces in the zero-set sense
---
## Definition

A *zero set* in $X$ is the inverse image of $\{0\}$ under a continuous
function $X \to \mathbb{R}$. A *cozero set* is the complement of a zero set.

A space $X$ is an **F-space in the zero-set sense** if for any two disjoint
cozero sets $U,V$ there are disjoint zero sets $A,B$ with $U \subseteq A$
and $V \subseteq B$.

## Motivation

This is a stronger form of the [F-space](../theorems/zero-set-f-space-implies-f-space.md) condition: disjoint cozero sets must be separated by disjoint zero sets, and not merely have disjoint closures. For [normal](../theorems/normal-f-space-implies-zero-set-f-space.md) spaces the two conditions are equivalent. The property holds in every [basically disconnected](../theorems/basically-disconnected-implies-zero-set-f-space.md) space, and hence in every [$P$-space](p-space.md). The [remainder of the half-line in its Stone–Čech compactification](../spaces/beta-half-line-remainder/index.md) has the property without being basically disconnected.

## Conventions

The [disjoint-closures definition](f-space.md) is also called the
$F'$-space property. The two definitions agree on
[normal spaces](../theorems/normal-f-space-implies-zero-set-f-space.md).
