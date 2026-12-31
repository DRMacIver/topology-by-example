---
name: Thinning a triangle while preserving the basis readings
status: lean
lean: TopologyByExample.Alpha.RamseyGroup.Free.thin
order: 2
---
## Statement

Fix a free [ultrafilter](../../../glossary/filter-and-ultrafilter.md)
$\mathcal U$ on $\mathbb N$. Call a set $P\subseteq V$ *free* if
there exist $R\in\mathcal U$ and [masks](../index.md) $\lambda_t$
for $t\in R\times\mathbb N$ killing $P$ and satisfying
$$
\lambda_t(e_s)=\begin{cases}
1 & s=t,\\
0 & s\ne t
\end{cases}
\qquad(s,t\in R\times\mathbb N).
$$

Suppose $P$ is free and the rows of $x_{i,j}$ converge coordinatewise
to zero as $j\to\infty$. Every infinite $S\subseteq\mathbb N$ has
an infinite subset $M$ for which $P\cup\Delta(x,M)$ is free.

## Proof

Fix witnesses $R,\lambda$ for $P$ and put $J=R\times\mathbb N$.
Write $v_i(m)=(\lambda_t(x_{i,m}))_{t\in J}$. A character *built from*
the $\lambda_t$ is one determined by finitely many of these readings.
Every such character is a mask killing $P$.

**Choosing detectors.** Fix a free ultrafilter $\mathcal V$ containing
$S$. In the next two steps, *large* means belonging to $\mathcal V$.
For a function into $F$, its $\mathcal V$-limit is the unique value
taken on a large set. For each function $p:\mathbb N\to J$ put
$$
u_i(p)=\lim_{m\to\mathcal V}v_i(m)_{p(m)},\qquad
w(p)=\lim_{i\to\mathcal V}u_i(p).
$$
Two rows with $u_i=u_j$ have $v_i(m)=v_j(m)$ on a large set of
columns. Otherwise one could choose $p(m)$ witnessing disagreement
wherever possible. The two resulting limits would differ.

We choose a large set of admissible rows, together with a large set
of permitted successors for each row. We also choose a common label
$a(m)\in J$ and individual labels $p_i(m)\in J$. They have the
following interpolation property. Take any finite set $s$ of
admissible rows, each later row a permitted successor of each earlier
one. For a large set of columns $m$, every character built from the
$\lambda_t$ can be matched on all $x_{i,m}$ for $i\in s$ by one using
only the readings labelled
$$
a(m),\quad p_i(m)\quad(i\in s).
$$

If $u_i=w$ for a large set of rows, take those rows and allow all
successors. Fix one such row $r$. At each column choose $a(m)$
reading a one in $v_r(m)$ when possible, and otherwise arbitrarily.
Take all $p_i=a$. For each finite $s$ the vectors $v_i(m)$ agree
with $v_r(m)$ on a large set of columns. All the values to be matched
then agree. Use the zero character if the common value is zero and
$\lambda_{a(m)}$ if it is one.

Otherwise $u_i\ne w$ on a large set. Choose $p_i$ with
$u_i(p_i)\ne w(p_i)$ there, filling in arbitrary choices elsewhere.
Restrict to a large set on which $w(p_i)=b$ is constant. Fix $r$ there
and take $a=p_r$. Restrict further to the large set on which
$u_i(a)=b$. Permit $j$ to follow $i$ when $u_j(p_i)=w(p_i)$.
These successors form a large set by definition of $w$.

For any finite selection $s$ as above, all the relevant bits attain
their limits simultaneously on a large set of columns $m$. Then
$$
d_i=\lambda_{p_i(m)}-\lambda_{a(m)}
$$
takes value one at $x_{i,m}$ and zero at every $x_{j,m}$ with
$j\in s$ later than $i$. Starting with zero, correct the values
in decreasing order of $i$ by subtracting $d_i$ whenever the value
at $x_{i,m}$ is wrong. This proves interpolation.

**Choosing columns.** Write $\rho(t)$ for the first coordinate of $t$.
For any $q:\mathbb N\to\mathbb N$ some $c$ satisfies
$$
q(m)=c\ \text{or}\ q(m)>b
$$
on a large set for each bound $b$. Indeed either one fibre is large
or every finite union of fibres has large complement. Apply this to
$\rho(a(m))$ with constant $d$, to $\rho(p_i(m))$ for each $i$ with
constants $g(i)$, and finally to $g(i)$ with constant $c$.

Choose $m_0<m_1<\cdots$ in $S$ recursively, admissible and with all
earlier successor requirements met. At step $j$ let
$s=\{m_0,\ldots,m_{j-1}\}$. Require the following at $m=m_j$.

* Interpolation holds for every subset of $s$.
* All $x_{i,m}$ for $i\in s$ vanish under the detectors
  $\lambda_{a(k)}$ and $\lambda_{p_l(k)}$ for $k,l\in s$.
  They also vanish in all coordinates with number below any $k\in s$
  in a fixed enumeration of $D$.
* Form a finite block $E_j$ of labels to discard. Include $g(m)$
  if it differs from $c$, and $\rho(a(m))$ if it differs from $d$.
  For each $i\in s$ include $\rho(p_i(m))$ if it differs from $g(i)$.
  Require every member of $E_j$ to exceed all earlier block members.

Each requirement holds on a large set, by interpolation,
coordinatewise convergence and the choice of $c,d,g$. Only finitely
many requirements apply at each step.

The blocks are disjoint. At least one of their unions over the even
and odd indices lies outside $\mathcal U$. Let $I$ be that parity
class and take
$$
M=\{m_j:j\in I\},\qquad
R'=R\setminus\left(\{c,d\}\cup\bigcup_{j\in I}E_j\right).
$$
Then $R'\in\mathcal U$. For $j\in I$, the common detector at $m_j$
has first coordinate outside $R'$. So does the detector at $m_j$
for any earlier $m_i$ with $i\in I$, since its first coordinate
belongs to $E_j$ or equals $g(m_i)\in E_i\cup\{c\}$.
These detectors therefore kill every $e_t$ with $t\in R'\times\mathbb N$.

**Clearing the columns.** For each $t\in R'\times\mathbb N$ start with
$\lambda_t$. The coordinate requirement ensures that it kills all
sufficiently late columns of the selected triangle, since it uses
only finitely many coordinates. Process the remaining columns in
decreasing order. At column $m_j$ use interpolation on the earlier
selected rows to match the current character and subtract the
interpolating character. The correction vanishes on all later columns
by the second requirement. It also vanishes on the reserved basis
vectors. Each corrected character is still built from the $\lambda_t$
and kills $P$. At the end it kills the entire selected triangle and
retains the required basis readings. $\blacksquare$
