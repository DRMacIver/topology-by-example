---
name: Subparacompactness from countable indistinguishability classes
kind: general
concerns:
  properties: [para-lindelof, submetacompact, pseudonormal, subparacompact]
status: lean
lean: TopologyByExample.Burke.of_small
---
## Statement

Let $X$ be [para-Lindelöf](../properties/para-lindelof.md),
[submetacompact](../properties/submetacompact.md) and
[pseudonormal](../properties/pseudonormal.md). If each class of
topologically indistinguishable points is countable, then $X$ is
[subparacompact](../properties/subparacompact.md).

## Proof

Fix a point $x$. Its closure $K=\overline{\{x\}}$ is compact. Indeed,
start with a cover of $K$ by open subsets of $X$ and add $X\setminus K$.
Choose an open refinement of finite order at $x$. Each member meeting
$K$ contains $x$, so finitely many of the original sets cover $K$.

Compactness gives a minimal nonempty closed set $F\subseteq K$ by
Zorn's lemma. Each of its points has closure $F$, so they are
indistinguishable and $F$ is countable.

Given an open cover of $X$, a member $U$ meeting $F$ contains all of
it. By pseudonormality there are disjoint open neighbourhoods of $F$
and $X\setminus U$. The first contains $x$ and has closure in $U$.
Doing this for each $x$ gives the open refinement needed for the
[closed refinement lemma](para-lindelof-submetacompact-closed-refinement.md).
Its locally finite closed families give
[subparacompactness](locally-finite-closed-layers-imply-subparacompact.md).
$\blacksquare$
