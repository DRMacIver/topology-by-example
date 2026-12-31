---
name: 'A $G_\delta$ diagonal for locally Hausdorff semimetrizable spaces'
kind: implication
hypotheses: [semimetrizable, locally-hausdorff]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.Develop.Semi.gdelta_local
---
## Statement

Every [semimetrizable](../properties/semimetrizable.md)
[locally Hausdorff](../properties/locally-hausdorff.md) space $X$
has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).

## Proof

Take symmetric neighbourhood bases $B_n(x)$ and an open Hausdorff
neighbourhood $V_x$ at each $x$. For $i,j\in\mathbb N$ put
$$
W_{ij}(z)=\operatorname{int}(V_z\cap B_i(z)\cap B_j(z)),
\qquad
G_{ij}=\bigcup_{z\in X}W_{ij}(z)\times W_{ij}(z).
$$
Each $G_{ij}$ is open and contains the diagonal since $z\in W_{ij}(z)$.

Suppose distinct $x,y$ belong as a pair to every $G_{ij}$. From
$G_{00}$ they lie in a common $V_z$, so they have disjoint open
neighbourhoods in $X$. Choose $i,j$ so that $B_i(x)$ and $B_j(y)$
lie in the respective neighbourhoods. Membership in $G_{ij}$ gives a
point $p$ with $x\in B_i(p)$ and $y\in B_j(p)$. By symmetry $p$ lies
in both disjoint neighbourhoods, a contradiction. Thus the diagonal
equals $\bigcap_{i,j}G_{ij}$. $\blacksquare$
