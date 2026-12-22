---
value: true
status: lean
lean: TopologyByExample.ADFan.strongFanTightness
---
Suppose $0\in\overline{S_i}$ for every $i\in\mathbb N$. If any $S_i$
contains $0$, select it there and choose arbitrarily elsewhere. Assume
then that $0$ lies in none of the sets. Put
$$
\mathcal R=\left\{a\in\mathcal A:
 a\cap\bigcup_{i\ge k} S_i\text{ is infinite for every } k\right\}.
$$

If $\mathcal R$ is finite, choose $x_i\in S_i$ with $x_i>i$ outside
$\bigcup\mathcal R$. This is possible because deleting $\bigcup\mathcal R$
and the first $i$ positive integers and then restoring $0$ leaves a
neighbourhood of $0$. For each $a\in\mathcal A\setminus\mathcal R$,
the intersection of $a$ with some tail union is finite. Thus $x_i$
belongs to $a$ only finitely often. It follows that $x_i\to 0$.

Otherwise list a countably infinite subfamily of $\mathcal R$ with each
member repeated infinitely often. At step $j$ choose a fresh index $i$
larger than all previously used indices and $x_i\in S_i$ larger than $j$
in the listed member. The defining condition of $\mathcal R$ permits this.
Choose arbitrarily at the unused indices. The selection meets infinitely
many members of $\mathcal A$ in infinite sets, so its closure contains $0$.

At an isolated point every set whose closure contains the point already
contains it. $\blacksquare$
