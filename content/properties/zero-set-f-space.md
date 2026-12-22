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

F-spaces in the zero-set sense arise in the study of rings of continuous
real-valued functions $C(X)$ and Stone–Čech remainders such as
$\beta\mathbb{N} \setminus \mathbb{N}$. For [Tychonoff](tychonoff-space.md)
spaces the condition is equivalent to every cozero set being $C^*$-embedded, and
it strengthens the disjoint-closures [F-space](f-space.md) property while
agreeing with it on [normal](normal.md) spaces.

## Conventions

The [disjoint-closures definition](f-space.md) is also called the
$F'$-space property. The two definitions agree on
[normal spaces](../theorems/normal-f-space-implies-zero-set-f-space.md).
