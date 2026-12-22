---
value: true
status: lean
lean: TopologyByExample.TaggedRationalCurve.locallyConnected
---
## Proof

*Claim: every box $B$ is connected.* Let $F$ be its finite set of coordinates. Suppose that $x\in B$ and that $x_i$ is irrational for every $i\neq j$. The points obtained from $x$ by replacing $x_j$ by $t$, where $r_j<t<s_j$ if $j\in F$, and $t\in\mathbb R$ otherwise, all belong to $B$. They form the image of an interval under a continuous map, so they lie in one component of $B$. In particular each point of $B$ lies in the same component of $B$ as some point of $B\cap N_0$.

Let $x,y\in B\cap N_0$. Replacing the coordinates $x_j$ by $y_j$ one at a time, for the elements $j$ of a finite set $G\subseteq\mathbb R$, we obtain a point $x^G\in B\cap N_0$ in the same component of $B$ as $x$. Every neighbourhood of $y$ contains some $x^G$, because it contains a box around $y$. Components are closed in $B$, so $y$ lies in this component as well. This proves the claim.

So the points of $N$ have a neighbourhood base of connected sets. The isolated points and $\omega$ have one too, as $X$ is connected: every nonempty closed set contains $\omega$. Let $x\in N_1$. For each box $B$ containing $x$ the neighbourhood $\{\ell_x,c(x),d_x\}\cup B$ of $\ell_x$ is connected, because $\ell_x$ lies in the closure of each of the connected sets $\{c(x)\}$, $\{d_x\}$ and $B$. $\blacksquare$
