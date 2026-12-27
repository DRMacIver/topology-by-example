---
name: Finite sums of homology classes from independent retracts
kind: general
concerns:
  properties: [finitely-generated-homology, trivial-first-homology, acyclic]
status: lean
lean: TopologyByExample.IndependentRetracts.sum_eq_zero_iff
---
## Statement

Let $Y$ be a space and $(A_j)_{j\in J}$ a family of spaces with continuous maps
$i_j:A_j\to Y$ and $p_j:Y\to A_j$. Suppose $p_j i_j$ is homotopic
to the identity on $A_j$ and $p_j i_k$ is homotopic to a constant
for $j\ne k$.

Fix a commutative ring $R$ and a positive integer $n$. For any classes
$x_j\in H_n(A_j;R)$ and any finite set $F\subseteq J$,
$$
\sum_{j\in F}(i_j)_*x_j=0
\quad\Longleftrightarrow\quad
x_j=0\text{ for every }j\in F.
$$

## Proof

*If every class in the sum is zero*, each term is zero by linearity.

*If the sum vanishes*, fix $j\in F$ and apply $(p_j)_*$.
Homotopy invariance gives $(p_j)_*(i_j)_*x_j=x_j$.
For $k\ne j$, the composite $(p_j)_*(i_k)_*$ factors through
the homology of a point, which is zero in positive degree.
Thus the image of the sum is $x_j$, so $x_j=0$. $\blacksquare$
