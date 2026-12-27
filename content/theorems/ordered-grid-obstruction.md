---
name: The grid obstruction for ordered labels
kind: general
status: lean
lean: TopologyByExample.Gate.Grid.impossible
---
## Statement

Take an integer grid on a rectangle with time coordinate $t$, a
coordinate $x_0$ and coordinates $x_{i+1}$ for labels
$i\in[M]=\{0,\ldots,M-1\}$, where $M>0$. All coordinates start at
zero. Write $R_S$ for the face on which only $t,x_0$ and the
$x_{i+1}$ with $i\in S$ vary. Use
[cochains and coboundary over $\mathbb F_2$](cubical-stokes-mod-two.md).
A vertex test is a function on the vertices with values in $\mathbb F_2$.
Start with a vertex test $\gamma$ equal to zero on the initial time
face and one on the final time face. Give each label a vertex test
$\chi_i$ with $\chi_0=1$ on $x_0=0$.

For a cube $Q$, write $v_Q$ for its upper vertex. Define a cochain
$F_0(Q)=\gamma(v_Q)$. A test $p$ acts on the right by
$$
(Fp)(Q)=F(Q)p(v_Q),\qquad F\,dp=d(Fp)+(dF)p.
$$
For a set $S$ of labels form $U_j(S)$ from $dF_0$ by applying the
factors indexed by $i<j$ in increasing order. Use $d\chi_i$ for
$i\in S$ and $1+\chi_i$ for $i\notin S$. For $S\subseteq[j]$ put
$T_j(S)=U_j(S)\chi_j$.

Let $\mathcal K,B$ and $g$ be as in the
[reversible pebble theorem](reversible-pebble-invariant.md), with
$g(\{0\})=1$. Choose $N$ such that $g$ depends only on labels below
$N$. The following three conditions are incompatible.

* For any $S,D\subseteq[M]$, $U_M(S)$ vanishes on all full-dimensional
  unit cubes of $R_D$.
* For $j<M$ with $j<N$ and $S\subseteq[j]$, $T_j(S)$ vanishes on
  all full-dimensional unit cubes of the upper faces of $R_S$ in
  directions $x_0$ and $x_{i+1}$ for $i\in S$.
* For $j<M$, $S\subseteq[j]$ and $q\in S$, if $T_j(S)$ is nonzero
  on any full-dimensional unit cube of $R_{S\setminus\{q\}}$, then
  $S\cup\{j\}\in\mathcal K$ and some $r\in S\cup\{j\}$ satisfies
  $q<r\le B(q)$.

## Proof

*The ordered products.* In $d^2F$ each face of codimension two occurs
twice, once for each order of taking its two defining faces. Hence
$d^2F=0$. The definitions give
$$
d(Fp)=(dF)p+F\,dp,\qquad d(F\,dp)=(dF)\,dp,\qquad
F\,d(1+p)=F\,dp.
$$
Consequently
$$
dT_j(S)=\sum_{q\in[j]\setminus S} T_j(S\cup\{q\})
        +U_{j+1}(S\cup\{j\}).
$$
In the last term insert $1=\chi_k+(1+\chi_k)$ successively
for $k=j+1,\ldots,M-1$, retaining the second summand for the next
step. This gives
$$
U_{j+1}(S\cup\{j\})=\sum_{j<k<M} T_k(S\cup\{j\})+U_M(S\cup\{j\}).
$$

*The vertices tested by a nonzero product.* For the cube $Q$ let
$Q_i^-$ denote the lower face perpendicular to its $i$th free
direction. In $F\,dp$ the terms from upper faces cancel, giving
$$
(F\,dp)(Q)=\sum_i F(Q_i^-)\bigl(p(v_{Q_i^-})+p(v_Q)\bigr).
$$
Thus a nonzero product requires every differentiated test to vary
among the vertices and every undifferentiated factor to be nonzero
somewhere there. In particular $\gamma$ varies, since the same
formula for $dF_0$ holds with $F(Q_i^-)=1$ and $p=\gamma$.

*The boundary count.* For $q\in S$ define
$$
e_j(S,q)=\int_{R_{S\setminus\{q\}}} T_j(S).
$$
Apply [Stokes' formula](cubical-stokes-mod-two.md) to $T_j(S)$
on $R_S$ when $j<N$. The two time faces contribute zero since
$\gamma$ is constant there. The other upper faces give zero by
hypothesis. For $j>0$ the face $x_0=0$ contributes zero because
$\chi_0$ is identically one there, ruling out both $d\chi_0$ and
$1+\chi_0$. For $j=0$ this face is the time interval and the integral
telescopes to $\gamma(\mathrm{end})+\gamma(\mathrm{start})=1$.
The remaining lower faces give the terms $e_j(S,q)$ for $q\in S$.

Integrating the two expansions above on $R_S$ gives all the terms
$e_j(S\cup\{q\},q)$ for $q\in[j]\setminus S$ and
$e_k(S\cup\{j\},j)$ for $j<k<M$. The residual $U_M$ contributes zero.
Thus the totals in the
[label incidence theorem](label-incidence-parity.md) are one at
$(\varnothing,0)$ and zero elsewhere for $j<N$.

*Cancellation.* For $j\ge N$ the weight $g(S)+g(S\cup\{j\})$ is
zero. Whenever $e_j(S,q)\ne0$, the third hypothesis permits the
removal of $q$ from $S\cup\{j\}$ without changing $g$. If a member
of $S$ exceeds $q$, the least such member is at most $B(q)$, since
$j$ is larger than every member of $S$. Heredity then permits the
same move on $S$. All the hypotheses for cancellation hold, contradicting
the computed totals. $\blacksquare$
