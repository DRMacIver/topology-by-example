---
name: 'Monitoring probabilities of clopen differences along one increasing sequence of columns'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.monitor
---
## Statement

Let $D\subseteq\mathcal P(\mathbb N)$ and write $\mu$ for
fair coin probability on $\Omega=2^{\mathbb N}$.
Let $(U_{r,d})$ be a [family of clopen events coded in $D$](transversal-reading-levels.md),
indexed by $r\in\mathbb N$ and $d\in\mathbb N^2$.

For a finite $F\subseteq\mathbb N^2$ put
$$
 M_r(F)=\Omega\setminus\bigcup_{e\in F}U_{r,e},
 \qquad
 p_{r,F}(d)=\mu(U_{r,d}\cap M_r(F)).
$$
Say that a [test on the grid](transversal-reading-avoid.md)
$t$ *monitors* $U$ if, for every $r,F$ and $k\in\mathbb N$,
the following implication holds.

* If $p_{r,F}(t(i))\le 2^{-k}$ for all sufficiently large $i$,
  then for all sufficiently large $n$ and, for each such $n$,
  all sufficiently large $m$, we have $p_{r,F}(n,m)\le 2^{-k}$.

Suppose $D$ has [arithmetic closure](transversal-directed-events.md).
For any $f,g:\mathbb N\to\mathbb N$ whose graphs are coded in $D$,
there is a test $t$ monitoring $U$ such that, writing
$t(i)=(n_i,m_i)$, for every $i$
$$
 n_i\ge f(i),\qquad m_i\ge g(\langle i,n_i\rangle).
$$

## Proof

*The choices are arithmetic.* Represent $F$ by a finite list of
points. The family of events $U_{r,d}\cap M_r(F)$ indexed jointly
by $r,d$ and the list is coded in $D$. Indeed, a maximum of
finitely many lengths suffices to determine any one of the events.
On a word continued by zeros its membership test uses a finite
loop through the list. The
[comparison with a dyadic bound](transversal-reading-levels.md)
therefore shows that $p_{r,F}(d)>2^{-k}$ is coded in $D$ jointly
in all the data.

*Choosing the test.* Code triples $(r,F,k)$ by natural numbers.
At step $i=\langle a,j\rangle$ use the triple coded by $a$,
so each triple occurs infinitely often. Allow any point $(n,m)$
with
$$
 n>n_{i-1},\qquad n\ge f(i),\qquad m\ge g(\langle i,n\rangle),
$$
using zero for the previous column at the first step. If the
triple is valid and some allowed point satisfies
$p_{r,F}(n,m)>2^{-k}$, take such a point of least code.
Otherwise take the allowed point of least code. Allowed points
always exist, since we can first choose $n$ and then $m$.

This rule gives a graph coded in $D$. A proposed value at $i$
can be checked by quantifying over a finite list of choices
through step $i$, testing the rule and minimality at each step.
These are arithmetic tests in the given codes. The columns
increase strictly.

*The implication.* Suppose the bound holds on $t(i)$ for all
sufficiently large $i$. Take a step $i$ beyond that threshold
assigned to $(r,F,k)$. There could have been no allowed point
with $p_{r,F}(n,m)>2^{-k}$ at that step. Thus the bound holds
for all $n\ge\max\{n_{i-1}+1,f(i)\}$ and all
$m\ge g(\langle i,n\rangle)$, as required. $\blacksquare$
