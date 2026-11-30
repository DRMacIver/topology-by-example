---
value: false
status: lean
lean: TopologyByExample.DeletedDieudonnePlank.not_normalSpace
---
The fortissimo space $F$ is T₁: a singleton $\{x\}$ of a countable ordinal is closed, since its
complement contains $p$ and has countable complement, and $\{p\}$ is closed, since its
complement $\omega_1$ is open. The space $[0, \omega]$ is Hausdorff: two distinct natural numbers are
separated by their singletons, and a natural number $n$ and $\omega$ by $\{n\}$ and its
complement. Any countably many neighbourhoods $N_0, N_1, \dots$ of $p$ in $F$ have a common point other than $p$: each
omits only countably many countable ordinals, so together they omit only countably many, and
$\omega_1$ is uncountable. The natural numbers are distinct points of $[0, \omega]$ converging to
$\omega$. So $D = (F \times [0, \omega]) \setminus \{(p, \omega)\}$ is not normal, by the theorem
that [such a product with one point removed is neither normal nor countably paracompact](../../theorems/deleted-product-not-normal.md).
In that proof the two closed sets without disjoint neighbourhoods are the top edge
$\omega_1 \times \{\omega\}$ and the right edge $\{p\} \times \mathbb{N}$. $\blacksquare$
