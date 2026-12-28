---
property: finite-dimensional
value: false
when: [countable-tightness, large-region]
status: lean
lean: TopologyByExample.CountableDeletion.not_finite_dimension
---
Let $W$ be a nonempty open subset of $X$ in which all nonempty
open sets are uncountable. Fix $n\ge 0$ and put $m=n+2$.

*Successive countable sets.* Choose pairwise disjoint countable sets
$D_i\subseteq W$, starting with a singleton $D_0$, such that
$D_i\subseteq\overline{D_{i+1}}$ in $X$. Indeed, suppose we have
chosen the sets through $D_i$ and let $C$ be their union. Every
point of $D_i$ lies in the closure of $W\setminus C$. By countable
tightness choose for each such point a countable subset of $W\setminus C$
having it in its closure. Their union serves as $D_{i+1}$.

*Forcing multiplicity.* For $i<m$ put
$$
U_i=X'\setminus\bigcup_{\substack{j<m\\j\ne i}}D_j.
$$
These sets form an open cover of $X'$ since
[countable sets are closed](countable-sets-closed.md) and the $D_i$
are disjoint. Any open shrinking $(V_i)_{i<m}$ that still covers
$X'$ must have $D_i\subseteq V_i$.

Starting with $O_0=W$, suppose the open set $O_i$ of $X$ meets $D_i$.
Take a point of $O_i\cap D_i$ and an open neighbourhood $O_{i+1}$ in
$X$ contained in $O_i$ with $O_{i+1}\setminus V_i$ countable. By
construction $O_{i+1}$ meets $D_{i+1}$. Thus $O_m$ is uncountable and
$O_m\setminus V_i$ is countable for every $i<m$. Some point belongs to
all $m$ members of the shrinking. This rules out dimension at most $n$
for every $n$. $\blacksquare$
