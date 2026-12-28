---
name: Commuting edge loops and their crossed homomorphisms
order: 2
status: lean
lean: TopologyByExample.PolygonCover.criterion
---
## Statement

The fundamental group of $X$ at the image of the all-positive corner
admits elements $p_0,p_1,p_2$, a sign character $s$ and three crossed
homomorphisms satisfying the hypotheses of the
[trace criterion](../../../theorems/commuting-pairs-trace.md).

## Proof

*Loops.* Use multiplication in order of traversal. The images of
corners of $K$ are indexed by their colours $c\in\mathbb F_2^4$,
the sums of the labels of the negative coordinates. Choose paths
from colour zero to each colour in the image of the four-cube
on directions $0,1,5,6$, called the pivot directions. This is possible
because the four labels are a basis. An edge of direction $i$
goes from $c$ to $c+\lambda_i$. Its projection depends only on
$c,i$, since corners of the same colour differ by an element of $G$.
Adjoin the chosen paths at its ends to make a based loop $g(c,i)$.

The pivot loops are trivial. Reversal gives
$g(c,i)g(c+\lambda_i,i)=1$. For adjacent directions $i,j$ the square
gives
$$
g(c,i)g(c+\lambda_i,j)=g(c,j)g(c+\lambda_j,i).
$$
Use the four-edge circuits starting at zero
$$
p_0=(2,0,2,0),\quad p_1=(7,5,7,5),\quad p_2=(10,5,10,5).
$$
The cross squares allow every step of $p_0$ to pass every step of
$p_1$ or $p_2$, giving the required commutations.

*Rows.* For any homomorphism $\pi_1(X)\to\mathbb F_2$ its value
on $g(c,i)$ is independent of $c$. Indeed reversal gives invariance
under translation by $\lambda_i$ and the square gives it for
$\lambda_j$ whenever $j$ is adjacent and its value is already
constant. Treat the nonpivot directions in the order
$$
(2,3,4,7,8,9,10,11).
$$
Each direction together with its predecessor in its polygon and
the opposite two pivots gives a basis by
[clique independence](../cw-complex.md). Record the eight constant
values as a row, numbered from zero. Each circuit has value zero
under every such homomorphism.

Lifting a loop to $K$ gives its terminal sign change in $G$.
Call the sign bits $X_0,\ldots,X_4$ and $Y_0,\ldots,Y_6$ in the
pentagon and heptagon respectively. On the eight nonpivot directions
the nonpivot bits simply record which edge was used. The pivot bits
follow from the four label equations. Thus the rows, written as
$\sum_{k=0}^7 2^k u_k$, are
$$
(243,37,1,2,4),\qquad (170,212,8,16,32,64,128).
$$

*Crossed homomorphisms.* For two disjoint nonempty sets of directions
$I,J$ with no edges between them, take the two coordinate products
over $I$ and $J$. At least one has absolute value one, so they
define a map from $K$ to the circle by radial projection.
Let $U,V$ be the sums of the sign bits over $I,J$ respectively.
On a lifted loop take a continuous angle along this circle in units
of $\pi$, starting at $1/4$. The final angle has the form
$$
(-1)^{U+V}/4+t,\qquad t\in\mathbb Z,\quad t\equiv U\pmod 2,
$$
because the action on angles modulo two is
$a\mapsto(-1)^{U+V}a+U$. Homotopy lifting makes $t$ well defined
on loop classes. Uniqueness of lifting on a composite gives
$t(gh)=t(g)+(-1)^{(U+V)(g)}t(h)$.

Take
$$
s=X_0+X_2=Y_0+Y_2+Y_3+Y_5,
$$
where the equality follows from the label equations. For
$t_0,t_1,t_2$ take $(I,J)$ successively equal to
$$
(\{0\},\{2\}),\quad
(\{5,10\},\{7,8\}),\quad
(\{10\},\{5,7,8\}).
$$
These all have sign $s$. We shall also use $(\{5\},\{7,8,10\})$
and the singletons of each nonedge.

*Compatibility test.* Pull back one of these crossed homomorphisms
by any group endomorphism $F$. Write $u,v$ for the rows of $UF,VF$.
Temporarily index their entries by directions, inserting zeroes
at pivots. For the pulled-back function put $a_i(c)=t(Fg(c,i))$ and
$$
D_i(c)=(a_i(c)-a_i(0))/2\pmod 2.
$$
This is defined since parity is constant in $c$. Write
$\Delta_jD_i(c)=D_i(c+\lambda_j)+D_i(c)$. Reversal and the squares,
using $(-1)^b\equiv 1-2b\pmod 4$ for a bit $b$, give
$$
\Delta_iD_i=u_i v_i,\qquad
\Delta_jD_i+\Delta_iD_j=u_i v_j+u_j v_i
\quad(i,j\text{ adjacent}).
$$

Each $D_i$ is linear. The opposite pivot squares make it depend only
on its own two polygon bits. For $j$ across the join,
$\Delta_jD_i$ and $\Delta_iD_j$ depend on disjoint bits, so each
is constant. The opposite labels project onto a spanning set in
the two bits in question, using $8,9$ for the pentagon and $3,4$
for the heptagon. This gives linearity since $D_i(0)=0$.

Call $u,v$ compatible, written $u\perp v$, when the displayed
equations at zero admit such linear forms, zero for the pivots.
This is a binary linear system in sixteen coefficients, two per
nonpivot. The three half-values $t(Fp_j)/2$ are integral since each
circuit has parity zero. Their residues are
$D_2(\lambda_0),D_7(\lambda_5),D_{10}(\lambda_5)$ by reversal.
Eliminating the coefficients in the displayed system gives,
using the eight row indices again,
$$
E(u,v)=(u_0v_0,\ u_1v_3+u_3v_1,\ u_1v_1+u_1v_6+u_6v_1).
$$
In particular the original three functions give the three rows
of the identity matrix.

*Checking the minors.* Use primes for the rows of sign bits after
pullback, and write $h$ for the row of $sF$. Put
$x=X'_0,y=Y'_0,z=Y'_5$. With $e(a)=E(a,a+h)$ the rows to be tested
are $L=e(x),M=e(y+z),N=e(z)$. Each of $x,y,z,y+z$ is compatible
with its sum with $h$. We need
$$
L_0(M_1+N_2)+L_1M_0+L_2N_0=0.
$$

For clarity, the following are the finite tests giving this identity.
For each pair of eight-bit rows $a,h$, retain $a$ if
$a\perp a+h$. If any retained $a$ has $e(a)_0=1$, then
$h\in\{240,242,246\}$. For $h=240,246$ all retained rows have
$e(a)_1=e(a)_2=0$. This leaves $h=242$, for which the possible
rows are contained in
$$
0,1,24,25,64,65,88,89,170,171,178,179,234,235,242,243.
$$

Loop over $x,y,z$ in this list with $y\perp z$, keeping only triples
where the proposed identity fails. The following successive choices
leave no possibilities. All sums are binary row sums.

* Choose $r=Y'_2$ compatible with $y,z$. Put
  $v=Y'_3=h+y+z+r$ and require $v$ compatible with $y,z$.
* Choose $p=X'_3$ compatible with $x$, and $w=Y'_4$ compatible
  with $y,r$. Put $d=Y'_6=p+y+r+w$ and require it compatible
  with $r,v,w$.
* Choose $q=X'_4$ compatible with $x+h$. Require
  $X'_1=w+x+h+q$ compatible with $p,q$, and
  $Y'_1=q+v+z+d$ compatible with $v,w,z,d$.

The formulas are the label equations and the compatibility tests
are necessary by the singleton constructions on nonedges. Thus the
check covers every group endomorphism. $\blacksquare$
