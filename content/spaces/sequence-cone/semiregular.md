---
value: true
status: lean
lean: TopologyByExample.SequenceCone.semiregular
---
Given $x$ in an open set $U$, it suffices to find an open neighbourhood
$V$ of $x$ such that $\operatorname{int}\overline V\subseteq U$.
Indeed, the [interior of a closed set is regular open](../../properties/semiregular.md).
We use the regularity of the [compact](compact.md)
[Hausdorff](unique-sequential-limits.md) cone $K$.

Suppose first that $x\in K$. Since $s_n\to p$ and
[sequential limits are unique](unique-sequential-limits.md), some
open neighbourhood $W$ of $x$ misses infinitely many $s_n$.
Choose $V$ open in $K$ about $x$ with closure in $K$ contained in
$U\cap W$. Then $V$ is open in $X$, and its closure in $X$ cannot
contain a neighbourhood of $p$, since it misses the same infinitely
many $s_n$. Thus $\operatorname{int}\overline V\subseteq U$.

Now let $x=p$. For each $n$ with $s_n\in U$, choose an open
neighbourhood $V_n$ of $s_n$ in $K$ with closure in $K$ contained in
$$
U\cap\left(\{n\}\times\left(1-\frac1{n+1},1\right]\right).
$$
This is possible since each principal ultrafilter is isolated.
Let $V$ consist of $p$ and all these $V_n$. It is open because $U$
contains a tail of the sequence.

Each point of $K$ below height one has a neighbourhood meeting only
finitely many $V_n$. Indeed, choose a height strictly between its
height and one and take all points of $K$ below that height. Hence
every point of $\overline V$ in $K$ below height one belongs to the
closure in $K$ of some $V_n$, so is in $U$ on one of the chosen arms.
If $(b,1)\in\operatorname{int}\overline V$, then $(b,t)\in\overline V$
for some $0<t<1$. Thus $b$ is one of the chosen indices and $(b,1)$
is the corresponding $s_b\in U$. This gives the required inclusion.
$\blacksquare$
