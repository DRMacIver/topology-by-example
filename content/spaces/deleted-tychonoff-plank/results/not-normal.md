---
name: An open subspace of a compact Hausdorff space that is not normal
status: lean
lean: TopologyByExample.DeletedTychonoffPlank.isOpen_and_not_normalSpace
order: 1
---
## Statement

The deleted plank $D$ is an open subspace of the plank $T$, and it is not
[normal](../../../properties/normal.md).

## Proof

*$D$ is open.* The plank is a product of two Hausdorff spaces, so it is Hausdorff and its points
are closed; hence $D$, the complement of the corner, is open in $T$.

*$D$ is not normal.* The space $[0, \omega_1]$ is Hausdorff, hence T₁, and so is $[0, \omega]$.
Any countably many neighbourhoods $N_0, N_1, \dots$ of $\omega_1$ in $[0, \omega_1]$ have a common
point other than $\omega_1$. Indeed, the sets $\{s : b < s \le \omega_1\}$ with $b < \omega_1$ form
a neighbourhood base at $\omega_1$, since
[$[0, \omega_1]$ carries the order topology](../../omega-one-plus-one/results/ordinal-space.md), so
each $N_n$ contains every countable ordinal above some countable ordinal $b_n$. The set
$\{b_n : n \in \mathbb{N}\}$
[has an upper bound in $\omega_1$](../../omega-one/results/countable-sets-bounded.md), and since
[$\omega_1$ has no greatest element](../../omega-one/results/no-greatest-element.md) there is a
countable ordinal $a$ with $a > b_n$ for every $n$; it lies in every $N_n$. The natural numbers
are distinct points of $[0, \omega]$ converging to $\omega$. So
$D = ([0, \omega_1] \times [0, \omega]) \setminus \{(\omega_1, \omega)\}$ is not normal, by the
theorem that
[such a product with one point removed is neither normal nor countably paracompact](../../../theorems/deleted-product-not-normal.md).
In that proof the two closed sets without disjoint neighbourhoods are the right edge and the top
edge. The same argument is given on the page of the plank, as the result that
[the deleted plank is not normal](../../tychonoff-plank/results/deleted-plank-not-normal.md).
$\blacksquare$

The plank is compact and Hausdorff, hence normal, since
[compact Hausdorff spaces are normal](../../../theorems/compact-t2-implies-normal.md). So
normality does not pass to open subspaces, even of compact Hausdorff spaces.
