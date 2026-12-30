---
name: Bounding covering dimension by images detecting closed sets
kind: general
concerns: {properties: [finite-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.CoveringDimLe.of_observations
---
## Statement

Let $f_i:X\to Y$ be continuous maps whose index set carries a
proper filter. Suppose that for each closed $A\subseteq X$,
eventually
$$A=f_i^{-1}\big(\overline{f_i(A)}\big).$$
Let $n\ge0$ be an integer and write $\dim$ for
[covering dimension](../properties/finite-dimensional.md). If
eventually $\dim f_i(X)\le n$, then $\dim X\le n$.

## Proof

Fix a finite open cover $U_1,\ldots,U_m$ of $X$. Choose a single
$i$ with the dimension bound and with the displayed identity for
all $m$ closed complements. Within $f_i(X)$ put
$$W_j=f_i(X)\setminus\overline{f_i(X\setminus U_j)}.$$
Then $f_i^{-1}(W_j)=U_j$, so the $W_j$ cover the image. Shrink
them to an open cover of multiplicity at most $n+1$. Inverse
images give the required shrinking of the original cover. $\blacksquare$
