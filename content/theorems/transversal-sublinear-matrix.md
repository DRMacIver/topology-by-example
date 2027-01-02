---
name: 'Prescribing full transversals with sublinear column sizes'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-4, alpha-2]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Transversal.AllRowsExample.exists_witness
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $q$ be any [free ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$. On $D=\mathbb N^2$ put $o=(0,0)$ and
$C_n=\{n\}\times\mathbb N$. These standard fibres will be called
*columns*. Let $\mathcal B_q$ consist of the sets with
[sublinear column sizes along $q$](transversal-sublinear-diagonal.md).
Thus $A\in\mathcal B_q$ if for every $k\in\mathbb N$
$$
 \{n:A\cap C_n\text{ is finite and } k|A\cap C_n|\le n\}\in q.
$$

There is a [matrix space](../families/power-alpha-matrices/index.md)
on $D$ with bounding ideal $\mathcal B_q$ and both of the
following properties at its corner $o$.

* Whenever a [converging array](alpha-triple-tails.md) $(S_i)$
  at $o$ has $\bigcup_i S_i\in\mathcal B_q$, some set converging
  to $o$ contains all but finitely many points of each $S_i$.
* For every choice of infinite $T_n\subseteq C_n$, some set
  converging to $o$ meets every $T_n$.

## Proof

We want to allow a choice of one point in each $T_n$ while ruling
out a converging set meeting every column infinitely. The bound on
column sizes does both at the level of the ideal. We use the
[matrix construction with extra selections](alpha-timing-matrix.md)
to obtain the required convergence.

*The bounding ideal.* The family $\mathcal B_q$ is closed under
[subsets and finite unions](transversal-sublinear-diagonal.md).
It contains $L\times\mathbb N$ for every $L\notin q$ since the
sections are empty on $\mathbb N\setminus L\in q$. This includes
each column since $q$ is free. A set meeting each column in at
most one point lies in $\mathcal B_q$ as well, since for fixed
$k$ the bound holds whenever $n\ge k$. The bound for
$k=1$ forces finite sections on a member of $q$.
In particular no member of $\mathcal B_q$ meets every column
infinitely.

*The selection requirements.* Take the positive requirement of
the [matrix plan](../families/alpha-matrices/index.md) to be
[$\alpha_4$](../properties/alpha-4.md) and the negative one to
be [$\alpha_2$](../properties/alpha-2.md). The columns give
the negative requirement by the preceding paragraph. For the
extra selection on a sequence $(S_i)$ require a set $A$ to
satisfy
$$
 \bigl(\forall i,\ S_i\subseteq C_i\bigr)
 \quad\Longrightarrow\quad
 \bigl(\forall i,\ A\cap S_i\ne\emptyset\bigr).
$$

Take arbitrary infinite $S_i\subseteq D$ and a set
$U\subseteq\bigcup_i S_i$ such that each $S_i\setminus U$ is
finite. Choose distinct points $u_i\in S_i\cap U$ in turn.
At each step only finitely many points are excluded.

If every $S_i\subseteq C_i$, take $A=\{u_i:i\in\mathbb N\}$.
It meets every $S_i$ and belongs to $\mathcal B_q$ by the
one-point bound. In the other case we need only keep infinitely
many choices. If one column contains infinitely many $u_i$,
keep those. Otherwise the set of occupied column indices is
infinite. Split it into two infinite parts and take a part
$L\notin q$, which exists since the parts are disjoint. Keep
all the choices in $L\times\mathbb N$. In both cases the
retained set $A$ lies in $\mathcal B_q$ and meets infinitely
many $S_i$.

*Realisation.* In each case $A$ is an infinite subset of $U$
satisfying the extra selection. Taking $U=\bigcup_i S_i$ also
verifies the positive requirement on the ideal. The matrix
construction now gives the first property and the extra selection
for every array converging to $o$. Each column converges to $o$
by the matrix definition. Its infinite subsets still converge,
so applying the extra selection to $(T_n)$ gives the second
property. $\blacksquare$
