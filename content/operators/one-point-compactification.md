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
$W$ is open if $W \cap X$ is open in $X$ and, in case $\infty \in W$, the set
$X \setminus W$ is compact. Equivalently, the open sets are the open sets of $X$
and the sets $\{\infty\} \cup (X \setminus K)$ with $K \subseteq X$ closed and
compact. These sets form a topology. The traces on $X$ of a union or a finite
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
