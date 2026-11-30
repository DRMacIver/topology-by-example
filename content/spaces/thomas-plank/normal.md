---
value: false
status: lean
lean: TopologyByExample.ThomasPlank.not_normalSpace
---
The Fort space $S$ is [Hausdorff](../../families/fort-spaces/values/t2.md), hence T₁, and so is
$[0, \omega]$. Any countably many neighbourhoods $N_0, N_1, \dots$ of $\infty$ in $S$ have a common
point other than $\infty$: each omits only finitely many real numbers, so together they omit only
countably many, and $\mathbb{R}$ is uncountable. The natural numbers are distinct points of
$[0, \omega]$ converging to $\omega$. So $D = (S \times [0, \omega]) \setminus \{(\infty, \omega)\}$
is not normal, by the theorem that
[such a product with one point removed is neither normal nor countably paracompact](../../theorems/deleted-product-not-normal.md).
In that proof the two closed sets without disjoint neighbourhoods are the top edge and the right
edge. $\blacksquare$
