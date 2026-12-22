---
name: 'A single colour for all infinite diagonals'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.diagonal_levels
---
## Statement

Let $U$ be a free [ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$. Fix a nonnegative integer $d$ and a finite nonempty
set $D$. For every $k\in\mathbb N$ and every finite $t\subseteq\mathbb N$,
let $G_k^t$ be a [decision](halpern-lauchli-simultaneous-decisions.md)
on $d$-dimensional boxes with colours in $D$. A box $u$ contains $x$
if each string $u_j$ is an initial segment of $x_j$.

There is a decreasing sequence $(R_n)$ in $U$ and a colour $e\in D$
with the following property. Let $A\subseteq R_0$ be infinite with
$j\in R_{i+1}$ whenever $i<j$ belong to $A$. There are nonempty
perfect sets $P_j\subseteq 2^{\mathbb N}$, one per coordinate, such
that for every infinite $B\subseteq A$ there are infinitely many $k\in B$
at which every $x\in\prod_j P_j$ lies in some box certifying $e$ for
$G_k^{B\cap k}$. Here $B\cap k$ consists of the elements of $B$ below
$k$, and a *perfect* set is closed with no isolated points.

## Proof

*Decisions indexed by ordinals.* Let $\kappa=\mathfrak c^+$ and put
$$
I=\mathbb N\times\prod_{0<\alpha<\kappa}\alpha.
$$
Write an index as $(b,\xi)$. Choose an ultrafilter $E$ on $I$ containing
all sets requiring $b\in V$ for $V\in U$ and all sets requiring
$\xi\ge\zeta$ coordinatewise for a prescribed $\zeta$ in the second
factor. These requirements have the finite intersection property by
taking finite intersections in $U$ and finite maxima in each coordinate.

Use one [simultaneous limit](halpern-lauchli-simultaneous-decisions.md)
$L$ for $E$. By transfinite recursion on $\alpha<\kappa$, for every
finite $t\subseteq\mathbb N$ define
$$
C_0^t=L\big((G_b^t)_{(b,\xi)\in I}\big),\qquad
C_\alpha^t=L\big((C_{\xi_\alpha}^{t\cup\{b\}})_{(b,\xi)\in I}\big)
\quad(\alpha>0).
$$
Each row $(C_\alpha^t)_t$ is determined by a subset of the countable
set of triples $(t,u,e)$ of histories, boxes and colours. Hence there
are at most $\mathfrak c$ possible rows. Choose $\eta<\sigma$
with equal rows. We can require $\xi_\alpha\ge\eta$ simultaneously
for all $\alpha>\eta$ by one of the coordinatewise lower bounds above.

*Extending a finite construction.* Start with a box certifying some
$e$ for $C_\sigma^\emptyset$. At each stage we have finitely many
chosen levels and, in each coordinate, a finite set of strings.
For every subset $t$ of the chosen levels maintain two ordinals
$$
\eta<\lambda(t)\le\sigma,\qquad 0\le\tau(t)\le\sigma
$$
such that $C_{\lambda(t)}^t$ and $C_{\tau(t)}^t$ certify $e$ on every
box in the current product of strings. Initially use the strings of the
starting box and both labels $\sigma$.

Split every string into its two children. The certificates persist.
Apply the simultaneous limit property to the defining families of both
labels of every $t$ on the entire grid of children. The set of
$(b,\xi)$ admitting one common refinement belongs to $E$, even after
imposing the ordinal lower bound and requiring $b$ larger than all
previous levels and string lengths. The latter restriction uses freeness.
The projection of this set to the first coordinate belongs to $U$,
since it meets every $V\in U$. These are the permitted next levels.

For a permitted $b$, fix witnesses $\xi,\phi$, apply $\phi$ to the
children and extend all resulting strings to length greater than $b$.
Keep all old labels. For $t'=t\cup\{b\}$ use
$\lambda(t')=\xi_{\lambda(t)}$, replacing $\eta$ by $\sigma$ if
necessary. This retains the certificate by equality of the two rows.
If $\tau(t)>0$, set $\tau(t')=\xi_{\tau(t)}<\tau(t)$, retaining even
the value $\eta$ in this update. If $\tau(t)=0$, the refinement
certifies $e$ for $G_b^t$ on the entire new grid. In this case put
$\tau(t')=\lambda(t')$. Thus the two requirements persist.

*Choosing the sets $R_n$.* Fix all choices as functions of the finite
construction and the next level. There are only finitely many possible
constructions using levels below $n$, since each is determined by a
subset of $\{0,\ldots,n-1\}$. Intersect their sets of permitted next
levels, including that of the empty construction, to get $R_n\in U$.
The $R_n$ decrease. Every $A$ in the statement can now be used in
increasing order. Its first point belongs to $R_0$, and after $i$ its
next point belongs to $R_{i+1}$.

In each coordinate let $P_j$ be the intersection of the successive
unions of the retained cylinders. Inside each retained cylinder the
later unions form a decreasing sequence of nonempty closed sets.
Compactness gives a surviving branch there. Each string has two
incompatible descendants and the lengths tend to infinity, so $P_j$
is nonempty and perfect. For any infinite $B\subseteq A$,
follow the label $\tau(B\cap k)$ at the stages $k\in B$. Intervening
stages leave it untouched. Each positive value strictly decreases at
the next update, so zero must occur infinitely often. At each occurrence
the whole new grid certifies $e$ for $G_k^{B\cap k}$, as required. $\blacksquare$
