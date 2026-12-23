---
name: K-analytic
role: secondary
counted: false
lean: (TopologyByExample.CompactlyAnalytic X)
lean_invariant: TopologyByExample.CompactlyAnalytic.invariant
forms:
  adjective: K-analytic
  predicate: is K-analytic
  negation: is not K-analytic
  plural: are K-analytic
  plural_negation: are not K-analytic
---
## Definition

A space $X$ is **K-analytic** if there are compact, possibly empty, sets $K_f\subseteq X$, one for each point $f$ of Baire space
$\mathbb N^{\mathbb N}$, such that

- $X=\bigcup_f K_f$, and
- whenever $K_f$ is contained in an open set $U$, there is a neighbourhood $V$ of $f$ with $K_g\subseteq U$ for all $g\in V$.

## Motivation

K-analytic spaces extend the class of [Polish](../theorems/polish-implies-k-analytic.md) spaces so that it also contains every [σ-compact](../theorems/sigma-compact-implies-k-analytic.md) space. They keep a useful covering property, since every K-analytic space is [Lindelöf](../theorems/k-analytic-implies-lindelof.md). The [Baire space $\mathbb N^{\mathbb N}$](../spaces/baire-space/index.md) is K-analytic but not σ-compact, and the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is Lindelöf but not K-analytic.
