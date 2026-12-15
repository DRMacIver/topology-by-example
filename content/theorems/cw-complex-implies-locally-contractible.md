---
name: CW-complexes are locally contractible
kind: implication
hypotheses: [cw-complex]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.CWOpenContraction.locallyContractible
---
## Statement

Every [CW-complex](../properties/cw-complex.md) has a basis of open
[contractible](../properties/contractible.md) sets.

## Proof

Let $x\in U$ with $U$ open, and let $d$ be the dimension of the open
cell containing $x$. We construct an open set $V$ with $x\in V\subseteq U$
and assign each $y\in V$ a path $p_y$ in $V$ from $y$ to $x$.
Put $\delta_n=2^{-n}$. A point in an open $n$-cell will remain fixed
until time $\delta_{n+1}$.

Through dimension $d$ take only a small open ball about the representative
of $x$ inside its cell, with image contained in $U$. Contract this ball
linearly to the representative of $x$ during
$[\delta_{d+1},\delta_d]$, keeping the paths constant thereafter.

For $n>d$ let $\phi$ be the characteristic map of an $n$-cell. In
its closed unit ball take all nonzero $v$ such that, writing
$w=v/\lVert v\rVert$,

* $\phi(w)$ belongs to the part of $V$ already chosen, and
* $\phi(rw)\in U$ whenever $\lVert v\rVert\le r\le 1$.

Add the images of these vectors to $V$. During
$[\delta_{n+1},\delta_n]$, let $s$ increase linearly from $0$ to $1$
and move $\phi(v)$ along
$$
\phi\big(\max(\lVert v\rVert,s)w\big).
$$
From time $\delta_n$ onwards follow $p_{\phi(w)}$ at its original
times. This path is still at $\phi(w)$ at time $\delta_n$, since
the boundary maps to lower dimensions. The two formulas therefore
agree at the join. On the sphere itself they give the entire previously
assigned path. The path stays in $V$ because every point farther out on
an accepted radial segment satisfies both conditions as well.

To check openness and continuity together, equip the path space
$C([0,1],X)$ with the compact-open topology. For each open set $W$
in this path space, we show that
$$
V_W=\{y\in V:p_y\in W\}
$$
is relatively open in each skeleton. Taking the entire path space
for $W$ gives relative openness of $V$ itself.

Proceed by induction on the skeleton. The assertion through dimension
$d$ follows from the open ball and its linear contraction. In each
new closed ball the first condition above is open away from zero by
induction. The second is also open there, since it requires
$\phi(\max(\lVert v\rVert,s)w)\in U$ for every $s$ in the compact
interval $[0,1]$. On this open part the paths vary continuously with
$v$ by the two formulas, continuity of the previously assigned paths
and pasting at $\delta_n$. Hence the inverse image of $V_W$ in the
closed ball is open. Its complement is compact, so the image of that
complement is closed in $X$. This image is the complement of $V_W$
inside the closed cell, since the boundary assignments agree.

The weak topology now gives the induction step, and applying it to
all closed cells gives openness of $V_W$ in $X$. Thus $V$ is open
and $y\mapsto p_y$ is continuous on $V$. Continuity of evaluation
on paths gives the required contraction. $\blacksquare$
