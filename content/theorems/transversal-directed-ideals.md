---
name: 'Directed groupwise dense ideals indexed by a non-null set'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.exists_directed
---
## Statement

Let $D\subseteq\mathcal P(\mathbb N)$ satisfy
[arithmetic closure, domination and localisation](transversal-directed-events.md).
The *uniformity number of the null ideal*
$\operatorname{non}(\mathcal N)$ is the least size of a subset
of $\mathbb R$ of positive Lebesgue outer measure. Suppose
$$
 \mathfrak c=\aleph_2,\qquad \aleph_1<\mathfrak b,\qquad
 \operatorname{non}(\mathcal N)=\aleph_1,
$$
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).

There is a family $(\mathcal J_i)_{i\in I}$ of
[groupwise dense ideals directed modulo finite sets for families
of size below $\mathfrak b$](transversal-directed-bounds.md)
on $\mathbb N$, with $|I|=\aleph_1$ and
$\bigcap_{i\in I}\mathcal J_i$ equal to the ideal of finite sets.

## Proof

*The ideals.* Use [shrinking sequences of interval lists](transversal-directed-events.md).
For $z\in\mathbb R$ put
$$
 A\in\mathcal J_z
 \quad\Longleftrightarrow\quad
 \text{some shrinking }u\text{ satisfies }
 z\in U(u_n)\text{ for all but finitely many }n\in A.
$$
This is hereditary and contains every finite set, using the
constant sequence of empty lists.

For any family of at most $\aleph_1$ memberships
$A_i\in\mathcal J_{z_i}$, choose a witnessing sequence for each.
The [common upper bound](transversal-directed-events.md) supplies
a single shrinking sequence $v$ witnessing all these memberships,
since inclusion of the entries gives inclusion of the unions.
The finite exceptions may depend on $i$.

Taking two memberships at the same $z$ proves closure under unions.
For a family of fewer than $\mathfrak b$ members of $\mathcal J_z$,
there are at most $\aleph_1$ members since
[$\mathfrak b\le\mathfrak c$](bounding-dominating-splitting-numbers.md)
and $\mathfrak c=\aleph_2$. A common witness $v$ gives an upper
bound modulo finite sets in $\mathcal J_z$, namely
$\{n\mid z\in U(v_n)\}$.

*Groupwise density.* At position $k=\langle a,j\rangle$, put
$d=a+1$ and let $u_k$ list just $(a,j)$ if $j\le 2d^2$, and
nothing otherwise. This sequence is coded in $D$ by arithmetic
closure. Its weights tend to zero, since only finitely many
nonempty lists occur for each $d$. Every $z$ belongs to $U(u_k)$
for infinitely many $k$. For each integer $d>|z|$ take
$j=\lfloor(z+d)d\rfloor$, so $j\le 2d^2$ and
$j/d-d\le z<(j+1)/d-d$.

Fix a strictly increasing $f:\mathbb N\to\mathbb N$. Use the
[partition construction](transversal-directed-events.md) with
$g(n)=f(n+1)$. For all sufficiently large $k$,
$$
 [f(t(k)),f(t(k)+1))\subseteq[t(k),t(k+1))
$$
since $f(m)\ge m$ and $t(k+1)\ge g(t(k))$. Repeat $u_k$ throughout
block $[t(k),t(k+1))$. This gives a shrinking sequence because the
block index is coded in $D$ and tends to infinity. For infinitely
many such $k$ the repeated event contains $z$. The union of the
corresponding intervals of $f$ belongs to $\mathcal J_z$.
Closure under infinite almost subsets follows from the ideal laws.
This proves [groupwise density](transversal-groupwise-ideals.md).

*The intersection.* Choose $Z\subseteq\mathbb R$ of positive outer
measure with $|Z|=\aleph_1$. If some infinite $A$ belonged to
$\mathcal J_z$ for every $z\in Z$, the common witness argument
would give one shrinking sequence $v$ with
$$
 Z\subseteq\bigcup_{m\in\mathbb N}
       \bigcap_{\substack{n\in A\\ n\ge m}} U(v_n).
$$
For each fixed $m$ the intersection has outer measure at most
$w(v_n)$ for every $n\in A$ above $m$, by subadditivity over the
interval list. These bounds tend to zero. The countable union
is null, a contradiction. Thus the family indexed by $Z$ has
the required intersection. $\blacksquare$
