---
value: true
status: lean
lean: TopologyByExample.PinchedStrip.finiteDimensionalSpace
---
The ordered factors $L$ and $I$ have
[dimension at most one](../../theorems/go-space-implies-dim-at-most-one.md).
The [compact product bound](../../theorems/product-compact-finite-dimensional.md)
gives $\dim(L\times I)\le 3$.

Given a finite open cover $(U_i)$ of $K$, take an open shrinking $(V_i)$
of $(q^{-1}(U_i))$ that covers $L\times I$ with multiplicity at most four.
Set
$$
W_i=K\setminus q((L\times I)\setminus V_i).
$$
These sets are open by [compactness and Hausdorffness](compact.md).
Each lies in $U_i$, and they cover every point with singleton fibre.
Their multiplicity is at most four since $q^{-1}(W_i)\subseteq V_i$.
For one $k$ such that $e(0)\in U_k$, replace $W_k$ by $U_k$.
The result covers $K$ with multiplicity at most five.

Finally restrict any finite open cover of $X$ to $K$, shrink it as
above and take inverse images under $p$. These still refine the original
sets since each open set contains the inverse image of its trace on $K$.
This proves $\dim X\le 4$. $\blacksquare$
