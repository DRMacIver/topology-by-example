---
value: false
status: lean
lean: TopologyByExample.QueryCylinder.not_weaklyLocallyCompactSpace
---
Suppose $K$ is a compact neighbourhood of $\{e\}$, using the
[notation for the ground space](../query-cylinder/index.md).
We construct a directed open cover of $K$ in which no member covers $K$.

*Coding the family.* Choose a path $p$ with all odd bits zero.
At position $j(w,F,t)$ put a $1$ precisely when some $A\in K$
satisfies
$$
 x\in A\setminus F\quad\Longrightarrow\quad
 h(x)>t\quad\text{and}\quad S_x\subseteq[w].
$$
These instructions specify answers for every finite prefix $w$ and
every finite set $F$, independently of the path chosen. Abbreviate
$F_n=F_n(p)$ and $T_n(t)=T_n(p,t)$. Put $L=\bigcup_n F_n$.

*No member of $K$ is contained in $L$.* Otherwise some member would be
contained in $F_{n+1}$ for a least $n$. Among the words made permanent
at stage $n$ choose one with least test threshold $a_i$. Each of the
new words has height strictly greater than $a_i$ and support inside
$[p|n]$. Thus the member of $K$ in $F_{n+1}$ witnesses $T_n(a_i)=1$.
This contradicts the choice of that word.

*A persistent threshold.* Call $(t,n)$ admissible if $T_m(t)=1$ for all
$m\ge n$. There is an admissible pair with $t>h(e)$. Indeed, pull $K$
back by the [singleton map](../../theorems/finite-lower-frechet-urysohn.md).
It contains a basic neighbourhood $B(P,r,F)$ of $e$, since the support
of $e$ is all of $P$. Fix $h(e)<t<b_i<r$. For every sufficiently
large $m$, the point $(p|m,i)$ lies in $B(P,r,F)$ and its singleton
witnesses $T_m(t)=1$.

*The open cover.* For each admissible pair put
$$
 V(t,n)=\{x\notin L:h(x)<t\text{ or } S_x\cap[p|n]=\varnothing\}.
$$
For $m\ge n$, every word made permanent at stage $m$ has height
greater than $t$. Indeed, the test passes at $t$, hence at all smaller
thresholds, and the word's height exceeds its failed threshold.
Its support contains $p$. Consequently we obtain the same $V(t,n)$
by excluding just the finite set $F_n$ in place of $L$.
The height inequality is open and so is the restriction of supports
to the clopen complement of $[p|n]$. Since
[$X$ is $T_1$](../query-cylinder/t1.md), $V(t,n)$ is open.

Given $A\in K$, choose $x\in A\setminus L$. If $p\notin S_x$, take a
cylinder about $p$ disjoint from $S_x$. Increasing the depth of any
admissible pair sufficiently puts $x$ in its open set. If $p\in S_x$
and $x\ne e$, the support condition forces a persistent threshold
$c_i>h(x)$, since the odd bits vanish and $x$ is not permanent.
For $x=e$ use the threshold above the root. In all cases some
$H(V(t,n))$ contains $A$.

Taking coordinatewise maxima preserves admissibility and enlarges the
open sets, so these hits form a directed cover of $K$. Compactness gives
one $H(V(t,n))$ covering $K$. But $T_n(t)=1$ gives a member of $K$ whose
words outside $F_n$ have height greater than $t$ and nonempty support
contained in $[p|n]$. It misses $V(t,n)$, a contradiction. $\blacksquare$
