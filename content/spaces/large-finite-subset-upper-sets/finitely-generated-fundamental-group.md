---
value: false
status: lean
lean: TopologyByExample.FiniteSubsetOrder.Upper.not_finitelyGeneratedFundamentalGroup
---
## Proof

Let $C=\{a_0,a_1,b_0,b_1\}$ have as open sets the upper sets for the order $a_i<b_j$ $(i,j\in\{0,1\})$. This is the [pseudocircle](../pseudocircle/index.md), and its [fundamental group is infinite cyclic](../pseudocircle/results/fundamental-group.md). A map between spaces whose open sets are the upper sets of a partial order is continuous if it preserves the order. Fix $i\in I$, and let $c=\{i^-,i^+\}\in P$.

*Retractions onto $C$.* For $y\in G$ define a map $r_y$ from the space to $C$ as follows. The point $(y,3)$ goes to $b_0$, the point $(y+c,0)$ to $a_0$, every other point below $(y,3)$ to $a_1$, and all remaining points to $b_1$. This map preserves the order. The only case to check is that no $q$ satisfies $(y+c,0)<q<(y,3)$. For such a $q=(w,b)$ the sum of $y+c+w\in D_{0b}$ and $w+y\in D_{b3}$ would be $c$. One of the two is $\varnothing$, so the other is $c$. But $0<b<3$, and $c$ belongs to no $D_{ab}$ except $D_{03}$.

The map $k_y$ from $C$ to the space given by
$$
a_0\mapsto(y+c,0),\quad a_1\mapsto(y,0),\quad b_0\mapsto(y,3),\quad b_1\mapsto(y+\{i^-\},3)
$$
preserves the order as well, since the four sums that arise are $c\in P$, $\{i^+\}\in R$, $\varnothing$ and $\{i^-\}\in L$. Moreover $r_y\circ k_y$ is the identity of $C$.

*Paths missing $(y,3)$.* Let $\gamma$ be a loop that misses $(y,3)$. Then $r_y\circ\gamma$ is a loop in $C\setminus\{b_0\}$. This space is contractible: the homotopy that is the identity at time $0$ and constantly $b_1$ at positive times is continuous, since every nonempty open subset contains $b_1$. So $r_y\circ\gamma$ is null-homotopic.

*A sequence of isolated points.* Let $i_0,i_1,\dots$ be distinct elements of $I$, and put $y_n=\{i_k^-:k<3n\}$. A least neighbourhood ${\uparrow}(u,a)$ contains $(y_n,3)$ for at most one $n$. Indeed, suppose that it does for $n<m$. The sets $D_{a3}$ with $a<3$ are contained in $D_{03}$, and $\varnothing\in D_{03}$, so $u+y_n$ and $u+y_m$ belong to $D_{03}$. Each of the three elements $i_k^-$ with $3n\le k<3n+3$ belongs to exactly one of $u+y_n$ and $u+y_m$. So one of these sets contains two left elements, which is impossible. By compactness a path meets only finitely many of the points $(y_n,3)$.

*Conclusion.* Suppose that finitely many loops generate the fundamental group at $p=(\varnothing,0)$. For some $n$ none of them meets $(y_n,3)$, and $r=r_{y_n}$ induces the trivial homomorphism on the fundamental group at $p$. The space is [path connected](path-connected.md), so there is a path $\gamma$ from $p$ to $(y_n,0)=k_{y_n}(a_1)$. Let $\omega$ be a loop in $C$ at $a_1$. The image under $r$ of the loop that follows $\gamma$, then $k_{y_n}\circ\omega$, then $\gamma$ backwards is null-homotopic. This image is a conjugate of $\omega$ by the path $r\circ\gamma$. So $\omega$ is null-homotopic, and $C$ has trivial fundamental group, a contradiction. $\blacksquare$
