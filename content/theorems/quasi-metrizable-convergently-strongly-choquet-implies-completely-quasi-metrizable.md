---
name: 'Convergently strongly Choquet quasi-metrizable spaces are completely quasi-metrizable'
kind: implication
hypotheses: [quasi-metrizable, convergently-strongly-choquet]
conclusion: completely-quasi-metrizable
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.completelyQuasiMetrizable
---
## Statement

Every [quasi-metrizable](../properties/quasi-metrizable.md) space that is
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
is [completely quasi-metrizable](../properties/completely-quasi-metrizable.md).

## Proof

Fix a compatible quasi-metric $d$ on $X$ and a convergent strategy for the
second player. We build a tree of open sets so that every branch converges.
We then enlarge $d$ to force each forward Cauchy sequence to follow a branch
and to converge in both directions.

Choose a sequence $r_n$ in which each $1/(k+1)$ occurs infinitely often.
At the root put $W=X$. At a node of depth $n$ with open set $W$ consider
$$D=\{x\in W:\exists y\in W,\ d(x,y)>r_n\}.$$
This set is open, since for a witness $y$ the same inequality holds at all
points in $B_d(x,d(x,y)-r_n)$ by the triangle inequality.

Make one child for each possible move marking a point of $D$ in $D$,
followed in the ordering by one child for each move marking a point of
$W$ in $W$. Well-order each group by a fixed well-order of $X$. Give each
child the interior of the strategy's reply to that move after the history
leading to the node. The children cover $W$, and the first group covers $D$.
Every branch gives a legal play, so its open sets form a neighbourhood base
at some point in their intersection.

For $x\in X$, always take the first child whose open set contains $x$.
Write $s_n(x)$ for the node reached after $n$ steps, ordering each level
lexicographically. This is the first node on that level whose open set
contains $x$. In particular, $s_n(y)\le s_n(x)$ throughout an open
neighbourhood of $x$.

Put
$$p_n(x,y)=
\begin{cases}
1/(n+1)&\text{if }s_n(x)<s_n(y),\\
0&\text{otherwise}
\end{cases}
\qquad\text{and}\qquad
d'(x,y)=\max\{d(x,y),\sup_n p_n(x,y)\}.$$
Each $p_n$ satisfies the triangle inequality by transitivity of the order.
Thus $d'$ is a quasi-metric. It induces the original topology, since $d'\ge d$
and for each $\varepsilon>0$ only finitely many $p_n$ can reach
$\varepsilon$, each vanishing for all $y$ sufficiently near $x$.

Let $(x_i)$ be forward Cauchy for $d'$. For fixed $n$, the nodes $s_n(x_i)$
are eventually nonincreasing and hence eventually constant by well-ordering.
The resulting nodes form a branch. Write $W_n$ for its open sets and $z$
for a point at which they form a neighbourhood base. Then $x_i\to z$,
as $x_i$ is eventually in each $W_n$. Also $s_n(z)\le s_n(x_i)$ eventually
because $z\in W_n$. Thus the penalties $p_n(x_i,z)$ tend to zero uniformly
in $n$ by the same finite bound.

Finally, given $\varepsilon>0$, choose $r=1/(k+1)<\varepsilon$ and
$n$ so large that $r_n=r$ and $W_n\subseteq B_d(z,r)$. Then $z$ is outside
the set $D$ at this node. Since $z\in W_{n+1}$, the branch took a child
from the second group. Eventually $x_i$ chooses this same child, so
$x_i\in W_n\setminus D$ and $d(x_i,z)\le r$. Hence $d'(x_i,z)\to0$.
The other direction $d'(z,x_i)\to0$ follows from compatibility, proving
Smyth completeness. $\blacksquare$
