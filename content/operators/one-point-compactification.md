---
name: One-point compactification
arity: 1
lean: "OnePoint {arg1}"
notation: '{arg1}^{*}'
references:
  - {source: willard, locator: "19.2", note: "the one-point compactification, defined for locally compact, noncompact Hausdorff spaces"}
  - {source: willard, locator: "19A", note: "the same construction for an arbitrary space, there called the Alexandroff extension"}
---
## Definition

The **one-point compactification** (Alexandroff compactification) $X^*$ of a space
$X$ is the set $X \cup \{\infty\}$, for a new point $\infty \notin X$, in which a set
$W$ is open exactly when $W \cap X$ is open in $X$ and, in case $\infty \in W$,
the set $X \setminus W$ is compact. That is, the open sets are the open sets of
$X$ and the sets $\{\infty\} \cup (X \setminus K)$ with $K \subseteq X$ closed
and compact.

These sets form a topology. The traces on $X$ of a union or a finite
intersection of such sets are open in $X$. If a union contains $\infty$, some
member $W$ does, and the complement in $X$ of the union is a closed subset of the
compact set $X \setminus W$, hence compact. If a finite intersection contains
$\infty$, every member does, and the complement in $X$ of the intersection is the
union of finitely many compact sets, hence compact. The subspace topology on $X$
is its own topology, and $X$ is open in $X^*$.

Some authors form the one-point compactification only of a Hausdorff, locally
compact, noncompact space, and call the construction for an arbitrary space the
Alexandroff extension.

## Notes

The space $X^*$ is always [compact](../theorems/one-point-compactification-compact.md).
It is [Hausdorff exactly when $X$ is Hausdorff and weakly locally compact](../theorems/one-point-compactification-t2.md),
and [separable exactly when $X$ is](../theorems/one-point-compactification-separable.md).
If $X^*$ is [first countable](../theorems/one-point-compactification-first-countable.md)
or [second countable](../theorems/one-point-compactification-second-countable.md), so
is $X$.

It is [T₀](../theorems/one-point-compactification-t0.md) or
[T₁](../theorems/one-point-compactification-t1.md) exactly when $X$ is, and
[Urysohn exactly when $X$ is Hausdorff and weakly locally compact](../theorems/one-point-compactification-urysohn.md).
For a T₁ space $X$, the space $X^*$ is
[regular](../theorems/one-point-compactification-regular-iff.md),
[completely regular](../theorems/one-point-compactification-completely-regular-iff.md) or
[normal](../theorems/one-point-compactification-normal.md) exactly when $X$ is Hausdorff
and weakly locally compact. If $X^*$ is
[regular](../theorems/one-point-compactification-regular.md),
[completely regular](../theorems/one-point-compactification-completely-regular.md),
[completely normal](../theorems/one-point-compactification-completely-normal.md) or
[perfectly normal](../theorems/one-point-compactification-perfectly-normal.md), so is $X$,
and if $X$ is not normal, then $X^*$ is
[not completely normal](../theorems/one-point-compactification-not-completely-normal.md).

If $X^*$ is
[locally connected](../theorems/one-point-compactification-locally-connected.md),
[locally path connected](../theorems/one-point-compactification-locally-path-connected.md),
[totally disconnected](../theorems/one-point-compactification-totally-disconnected.md),
[totally separated](../theorems/one-point-compactification-totally-separated.md) or
[zero-dimensional](../theorems/one-point-compactification-zero-dimensional.md), so is $X$.
Conversely, if $X$ is zero-dimensional and weakly locally compact, then
[$X^*$ is zero-dimensional](../theorems/one-point-compactification-zero-dimensional-weakly-locally-compact.md).
