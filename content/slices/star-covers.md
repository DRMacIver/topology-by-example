---
name: Star covers and closed points
properties:
- star-compact
- star-lindelof
- t-half
- quasi-regular
- r0
- limit-point-compact
- countable-extent
- feebly-compact
- collectionwise-normal
- pseudonormal
order: 24
sparse:
  witnesses: certificates/star-covers/witnesses.json
---
Given an open cover, select some of its members and take the union
of all members meeting the selection. How much does it help to
have closed points available? In a [$T_{1/2}$ space](../properties/t-half.md)
each singleton is open or closed. A nonclosed point has a
[closed point in its closure](../theorems/t-half-closed-specialisations.md).
Any open set containing that closed point already contains the original
point. This lets one work with the closed points alone when choosing
a star.

## Fifteen implications

Three implications give a starting point. Star-compact spaces are
[star-Lindelöf](../theorems/star-compact-implies-star-lindelof.md).
Limit point compact spaces have
[countable extent](../theorems/limit-point-compact-implies-countable-extent.md).
Collectionwise normal spaces are
[normal](../theorems/collectionwise-normal-implies-normal.md) and hence
[pseudonormal](../theorems/normal-implies-pseudonormal.md).

### Finite selections

* For star-compactness to imply feeble compactness, either
  [quasi-regularity](../theorems/quasi-regular-star-compact-imply-feebly-compact.md)
  or [$R_0$](../theorems/r0-star-compact-imply-feebly-compact.md)
  suffices.
* With pseudonormality, either
  [star-compactness](../theorems/pseudonormal-star-compact-imply-limit-point-compact.md)
  or [feeble compactness](../theorems/pseudonormal-feebly-compact-implies-limit-point-compact.md)
  gives limit point compactness.
* With collectionwise normality, feeble compactness implies star-compactness.
  Indeed it gives [pseudocompactness](../theorems/feebly-compact-implies-pseudocompact.md),
  so normality gives
  [strong star-compactness](../theorems/normal-pseudocompact-imply-strongly-star-compact.md)
  and hence [star-compactness](../theorems/strongly-star-compact-implies-star-compact.md).
* Under $T_{1/2}$, limit point compactness gives
  [countable compactness](../theorems/t-half-limit-point-compact-imply-countably-compact.md).
  Two conclusions follow, [feeble compactness](../theorems/countably-compact-implies-feebly-compact.md)
  and star-compactness, the latter again via
  [strong star-compactness](../theorems/countably-compact-implies-strongly-star-compact.md).

### Countable selections

* Under $T_{1/2}$, countable extent gives
  [strong star-Lindelöfness](../theorems/t-half-countable-extent-imply-strongly-star-lindelof.md)
  and hence [star-Lindelöfness](../theorems/strongly-star-lindelof-implies-star-lindelof.md).
* With collectionwise normality, star-Lindelöfness gives countable
  extent. The space is both
  [strongly star-Lindelöf](../theorems/collectionwise-normal-star-lindelof-imply-strongly-star-lindelof.md)
  and [collectionwise Hausdorff](../theorems/collectionwise-normal-implies-collectionwise-hausdorff.md).
  Together these properties rule out an
  [uncountable closed discrete subspace](../theorems/collectionwise-hausdorff-strongly-star-lindelof-implies-countable-extent.md).

### Separation

* Quasi-regularity and $T_{1/2}$ give
  [$T_1$](../theorems/quasi-regular-t-half-implies-t1.md) and hence
  [$R_0$](../theorems/t1-implies-r0.md).
* Collectionwise normality and $R_0$ give quasi-regularity. Normality
  and $R_0$ give [complete regularity](../theorems/normal-r0-implies-completely-regular.md),
  then [regularity](../theorems/completely-regular-implies-regular.md)
  and [quasi-regularity](../theorems/regular-implies-quasi-regular.md).
* A pseudonormal $T_{1/2}$ space satisfying $R_0$ is quasi-regular.
  It is a [$d$-space](../theorems/t-half-implies-d-space.md), hence
  [$T_0$](../theorems/d-space-implies-t0.md), so $R_0$ gives
  [$T_1$](../theorems/r0-t0-implies-t1.md). Now pseudonormality gives
  [regularity](../theorems/t1-pseudonormal-implies-regular.md).

## Examples

Exactly $162$ of the $1{,}024$ combinations satisfy these fifteen
implications, and all occur. Twenty-one examples suffice, taking
[disjoint sums](../operators/sum.md) of at most three at a time.

One delicate case is a feebly compact $T_1$ space of
[countable extent](../spaces/punctured-columns/countable-extent.md)
that fails star-compactness. In the
[convergent columns with a punctured remainder](../spaces/punctured-columns/index.md)
the points are [totally separated](../spaces/punctured-columns/totally-separated.md),
so the space is $T_1$. Every sequence of isolated points has a
[cluster point](../spaces/punctured-columns/countably-pracompact.md).
Since these points are dense, the space is
[selectively pseudocompact](../theorems/countably-pracompact-implies-selectively-pseudocompact.md)
and hence [feebly compact](../theorems/selectively-pseudocompact-implies-feebly-compact.md).
Yet there is an [open cover](../spaces/punctured-columns/star-compact.md)
for which the star of any finite selection misses a column end.
