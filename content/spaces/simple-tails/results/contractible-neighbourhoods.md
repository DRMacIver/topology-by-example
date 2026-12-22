---
name: Open neighbourhoods of the endpoint are contractible
order: 1
status: lean
lean: TopologyByExample.SimpleTails.contractible_at_tip
---
## Statement

Every open neighbourhood $U$ of the [common endpoint](../index.md)
$p$ is contractible.

## Proof

Write $I=[0,1]$. Fix a closed countable exceptional set $K$ for $U$,
so that $L_x\subseteq U$ for all $x\notin K$. We first deform
sequences so that at every positive time the deformed sequence
avoids $K$ and $B$ and still determines the starting sequence and
the time.

*Deforming the sequences.* Partition $\mathbb N$ into infinite sets
$D_0,D_1,\ldots$. For each $n\in D_0$ choose a nonzero real $v_n$
outside the countable set $\{x_n:x\in K\}$. For $s\in I$ and $x\in E$
put
$$
m_n(s,x)=
\begin{cases}
v_n & n\in D_0,\\
s & n\in D_1,\\
x_i & n\in D_{i+2}.
\end{cases}
$$
Define $F\colon I\times E\to E$ by
$$
w_n(s)=\min(1,ns),\qquad
F(s,x)_n=(1-w_n(s))x_n+w_n(s)m_n(s,x).
$$
Each output coordinate is continuous, so $F$ is continuous.
We have $F(0,x)=x$. For $s>0$ all sufficiently late coordinates
equal $m_n(s,x)$. The coordinates in $D_0$ therefore ensure
$F(s,x)\notin K\cup B$. Those in $D_1$ recover $s$, and those
in $D_{i+2}$ recover $x_i$. Thus $F$ is injective on $(0,1]\times E$.

For any closed countable $L\subseteq E$, put
$$
A_L=\{x\in E:F(s,x)\in L\text{ for some }s\in I\}.
$$
This is the projection of the closed set $F^{-1}(L)$ along the
compact factor $I$, so is closed. It is countable by injectivity
at positive times and the identity at time zero.

*The contraction.* Set $H(s,p)=p$ and $H(1,y)=p$ for all $y\in U$.
For $(x,h)\in U\cap Y$ and $s<1$, put
$$
H(s,(x,h))=\left(F(s,x),h+\frac{s}{1-s}\right).
$$
At time zero this is the identity. At positive times before $1$
the first coordinate avoids $K$, so the homotopy stays in $U$.

Continuity on $[0,1)\times(U\cap Y)$ follows from the formula.
At $(1,(x,h))$, restrict the starting height to be greater than
$h-1$. As $s$ tends to $1$ from below, the resulting heights exceed
any prescribed bound, and the first coordinates lie outside $B$.
This gives continuity there by the second neighbourhood condition at $p$.

For continuity at all points of $I\times\{p\}$, let $W$ be an open
neighbourhood of $p$ in $U$, with exceptional set $L$ and height
bound $c$. Remove from $W$ the set $A_L\times(-\infty,c]$. The
remainder is still an open neighbourhood of $p$, since $A_L$ is
closed and countable. Its image stays in $W$ throughout the homotopy.
Indeed for $0<s<1$, a starting sequence outside $A_L$ gives a
sequence outside $L$. A starting sequence in $A_L$ must start at
height greater than $c$, so the resulting height exceeds $c$ and
the resulting sequence lies outside $B$. These are exactly the two
conditions guaranteeing membership in $W$. $\blacksquare$
