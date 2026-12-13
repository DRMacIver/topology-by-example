---
name: Fully T₄ spaces are paracompact
kind: implication
hypotheses: [fully-t4]
conclusion: paracompact
status: lean
lean: TopologyByExample.FullyT4Space.paracompactSpace
---
## Statement

Every [fully T₄](../properties/fully-t4.md) space is
[paracompact](../properties/paracompact.md).

## Proof

Well-order the indices of an open cover $\mathcal V_0=(U_i)_{i\in I}$.
Choose an open point-star refinement $\mathcal V_{n+1}$ of $\mathcal V_n$
for each $n\geq 0$. Write $S_n(x)$ for the union of the members of
$\mathcal V_n$ containing $x$. Membership $y\in S_n(x)$ is symmetric
in $x,y$. Moreover,
$$
y\in S_{n+1}(x),\quad z\in S_{n+1}(y)\quad\Longrightarrow\quad z\in S_n(x),
$$
since $S_{n+1}(y)$ lies in a single member of $\mathcal V_n$.

Let $i(x)$ be the least $i$ such that $S_n(x)\subseteq U_i$ for some
$n$. Such an index exists by the choice of $\mathcal V_1$. Form the open sets
$$
W_{n,i}=\bigcup\{S_{n+3}(x):i(x)=i,\ S_n(x)\subseteq U_i\}.
$$
They cover the space, and $W_{n,i}\subseteq U_i$ because the stars decrease.

For fixed $n$, the neighbourhood $S_{n+3}(p)$ of any point $p$ meets
at most one $W_{n,i}$. Indeed, if it meets stars $S_{n+3}(x)$ and
$S_{n+3}(y)$ contributing to $W_{n,i}$ and $W_{n,j}$ respectively,
then $x,y\in S_{n+2}(p)$, so $x\in S_{n+1}(y)$. Consequently
$S_{n+1}(x)\subseteq S_n(y)\subseteq U_j$, giving $i\leq j$.
By symmetry $j\leq i$.

By [countable paracompactness](fully-t4-implies-countably-paracompact.md),
the countable cover by $L_n=\bigcup_i W_{n,i}$ has a locally finite
open refinement $\mathcal T$. Choose $n(T)$ with $T\subseteq L_{n(T)}$
for each $T\in\mathcal T$. The sets $T\cap W_{n(T),i}$ form the required
open refinement. Indeed, first take a neighbourhood meeting only finitely
many $T$, then intersect it with the neighbourhoods above for the
corresponding finitely many levels. $\blacksquare$
