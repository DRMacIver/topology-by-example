---
property: completely-normal
value: false
status: lean
lean: TopologyByExample.HomogeneousSigma.not_completelyNormal
---
By [absorption](../results/absorption.md) the space is homeomorphic
to $S(X,I)\times X^{\mathbb N}$. The first factor is $T_1$ and has
[no $G_\delta$ singleton](not-gdelta.md), so it is not perfectly
normal. The second factor is $T_1$. Choose distinct $a,c\in X$.
The tuples equal to $a$ except for $c$ in coordinate $n$ converge
to the constant $a$ tuple without ever equalling it.
[Katětov's product obstruction](../../../theorems/katetov-product-not-completely-normal.md)
rules out complete normality. $\blacksquare$
