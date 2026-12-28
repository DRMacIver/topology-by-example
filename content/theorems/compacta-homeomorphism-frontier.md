---
name: 'Matching full compact sets by their frontiers'
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.image_eq_of_image_frontier_eq_of_preconnected_compl
---
## Statement

Let $e:X\to Y$ be a homeomorphism with $Y$ noncompact Hausdorff.
Suppose $A\subseteq X$ and $B\subseteq Y$ are compact and their
complements are connected. If $e(\partial A)=\partial B$, then $e(A)=B$.

## Proof

Put $C=e(A)$. Its boundary is $\partial B$. If $y\in C\setminus B$ then
$y$ is interior to $C$, since $\partial C\subseteq B$. The connected set
$Y\setminus B$ meets both $\operatorname{int}C$ and $Y\setminus C$, the
latter because $B\cup C$ is compact. This forces it to meet $\partial C$,
a contradiction. Exchanging the roles of $B$ and $C$ gives the other inclusion. $\blacksquare$
