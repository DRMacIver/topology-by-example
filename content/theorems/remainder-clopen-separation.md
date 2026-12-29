---
name: A subspace of the Stone–Čech remainder of the naturals with no clopen separator
kind: general
concerns:
  spaces: [stone-cech-remainder]
  properties: [strongly-zero-dimensional]
status: lean
lean: TopologyByExample.RemainderClopenSeparation.counterexample
references:
- source: hart-van-mill-2025
  locator: Question 20, p. 7
---
## Statement

Some subspace $X$ of the [Stone–Čech remainder of the natural numbers](../spaces/stone-cech-remainder/index.md)
admits a continuous $f:X\to\mathbb R$ for which no clopen $C$ satisfies
$$
 f^{-1}(0)\subseteq C\subseteq\{x:f(x)<1\}.
$$

## Proof

Write $\omega=\{0,1,\ldots\}$ for the natural numbers and $\omega^*$ for the remainder,
the space of free ultrafilters on $\omega$. We will give points two indices, a countable set
and a natural number called the column. A proposed clopen separator will
determine an upper bound in each column. The countable sets let us arrange
that an open neighbourhood in the separator must exceed one of these bounds.

**Labels.** Put $A=(\mathbb R^\omega)^\omega$ and let $T$ consist of all
at most countable subsets of $A$, ordered by inclusion. We first choose
$L:T\to\mathbb R^\omega$ with the following property. Given $s\in T$,
$a\in\mathbb R^\omega$ and maps $G_i:T\to T$ satisfying $t\subseteq G_i(t)$,
there are sets $t_i\in T$ such that
$$
 s\subseteq t_0,\qquad G_i(t_i)\subseteq t_{i+1},\qquad
 L\left(\bigcup_i t_i\right)=a .
$$

For each $t$ choose a sequence $e_t$ in $A$ whose range contains $t$.
Try the labels $L_n(t)=e_t(n)(n)$. If every choice fails, take witnesses
$s_n,a_n,(G^n_i)_i$ to failure for each $n$. Put $z=(a_n)_n\in A$ and set
$$
 t_0=\{z\}\cup\bigcup_n s_n,\qquad t_{i+1}=\bigcup_n G^n_i(t_i).
$$
For $b=\bigcup_i t_i$ choose $n$ with $e_b(n)=z$. Then $L_n(b)=a_n$,
contradicting the choice of the witnesses for $n$.

**Coding.** Let $D=[A]^{<\omega}\times\omega\times\omega$ be discrete.
For any at most countable $E\subseteq D$ we want to test membership of $E$
in an [ultrafilter](../glossary/filter-and-ultrafilter.md) on $D$ by a clopen
set in $\omega^*$. There are only continuum many tests. Choose sets
$B_E\subseteq\omega$ for which every finite prescription of membership and
nonmembership at distinct indices holds at infinitely many integers.
Indeed, assign distinct binary sequences to the indices and enumerate all
pairs $(n,H)$ with $H\subseteq 2^n$. Put a pair in $B_E$ whenever $H$
contains the length-$n$ prefix of the sequence for $E$. Finitely many
distinct sequences have distinct prefixes for all sufficiently large $n$.

For each $d\in D$ choose a free ultrafilter $e_d$ containing $B_E$ exactly
when $d\in E$. The preceding property gives the finite intersection property
even after adjoining all cofinite sets. For an ultrafilter $u$ on $D$ define
$\pi(u)\in\omega^*$ by
$$
 B\in\pi(u)\ \Longleftrightarrow\ \{d:B\in e_d\}\in u.
$$
Thus $B_E\in\pi(u)$ exactly when $E\in u$. Write $\widehat E$ for the basic
clopen of ultrafilters containing $E$, on either ground set.

**Rows.** Fix a free ultrafilter $V$ on $\omega$. A row $w$ of index
$(b,m)\in T\times\omega$ is a sequence
$d_n=(F_n,m,h_n)\in D$ with $F_n\subseteq b$, $h_n\ge n$, and each
$z\in b$ in all sufficiently late $F_n$. Such rows exist by exhaustion
of $b$ by finite sets. Give $w$ the point $p_w=\pi(u_w)$, where
$u_w=\lim_{n\to V}d_n$, and the value $v_w=L(b)(m)$. Thus
$H\in u_w$ exactly when $\{n:d_n\in H\}\in V$.

If the range of $w$ belongs to $u_y$ for another row $y$, the two indices
agree. The column is fixed on the range. Every element in the index set of
$y$ occurs in some first coordinate on the range of $w$. Conversely, for
each $z\in b$ the exceptions on that range have bounded third coordinate,
so $z$ belongs to the index set of $y$. The range is countable and hence
its test gives a neighbourhood of $p_w$ on which all row values equal $v_w$.

Let $X$ consist of points $p$ in the closure of the row points where the
values have a local limit $f(p)$. This means that for every $\varepsilon>0$
some neighbourhood of $p$ has all its row values within $\varepsilon$ of
$f(p)$. The limit is unique, and $f(p_w)=v_w$. The function is continuous
since an open neighbourhood with error less than $\varepsilon/2$ on the rows
has error at most $\varepsilon/2$ at every point of $X$ in it.

**A limit approached in individual columns.** Identify $\omega$ with
$\omega^2$ using a bijection and write $k(i)$ for the first coordinate.
Transfer the Fubini product $V\otimes V$ to an ultrafilter $U$ on $\omega$.
A set belongs to $U$ exactly when its vertical sections belong to $V$ for a set
of first coordinates in $V$. Thus $k(i)$ tends to infinity along $U$,
yet every member of $U$ has infinitely many indices in some one column.

Consider rows $x_i$ of indices $(b_i,k(i))$ where $b_i\subseteq b$ and
every element of $b$ belongs to all sufficiently late $b_i$. Suppose that
$$
 \lim_{i\to U} v_{x_i}=\lim_{i\to U} L(b)(k(i))=r .
$$
Put $p=\pi(u)$, where $H\in u$ means $\{i:H\in u_{x_i}\}\in U$.
We claim that $p\in X$ with $f(p)=r$ and that every neighbourhood of $p$
contains a row point of index $(b,m)$ for some $m$.

Exhaust $b$ by increasing finite sets $K_i$. Let $E_i$ consist of the
triples on the range of $x_i$ whose first coordinate contains $K_i\cap b_i$.
Then $E_i\in u_{x_i}$, and each $z\in b$ occurs in every first coordinate
of $E_i$ for all sufficiently large $i$. For a given $\varepsilon>0$ take
$I\in U$ where both values in the limit formula are within $\varepsilon$
of $r$. The countable union $E=\bigcup_{i\in I} E_i$ belongs to $u$.
If $E\in u_y$, either some $E_i$ with $i\in I$ belongs to $u_y$, or $u_y$
avoids every finite union of these sets. In the first case $v_y=v_{x_i}$.
In the second, the index set of $y$ is exactly $b$ by the eventual
occurrence property, and its column is $k(i)$ for some $i\in I$.
Thus $\widehat{B_E}$ gives the required estimate. Also $p$ is the
$U$-limit of the $p_{x_i}$, so it belongs to their closure.

For the second claim take any $B\in p$ and put $H=\{d:B\in e_d\}$.
There are strictly increasing $i_n$ with $H\in u_{x_{i_n}}$ and
$k(i_n)=m$ fixed. Choose one triple from each $H\cap E_{i_n}$ with
third coordinate at least $n$. These triples form a row of index
$(b,m)$ whose point belongs to $\widehat B$.

**Excluding a clopen separator.** Suppose such a $C$ exists. Let
$R_m(s)$ be the supremum of $v_w$ over rows with $p_w\in C$, column $m$
and index set containing $s$. Zero occurs by applying the label property
to the zero sequence and identity maps. All the values are less than one.

Each $R_m$ is non-increasing. There is an $s$ above which
they are all constant. Indeed, starting with the empty set, consider all
pairs $(m,q)\in\omega\times\mathbb Q$ successively. At each step enlarge
the current set to make $R_m<q$ if possible. Take the union $s$.
A further strict decrease would give a rational strictly between the
two values, contradicting the step for that pair.

Write $R_m=R_m(s)$ and $a_m=R_m+1/(m+1)$. Given $i$ and $t\supseteq s$,
choose a row with point in $C$, column $k(i)$, index set $G_i(t)\supseteq t$
and value greater than $R_{k(i)}-1/(k(i)+1)$. Put $G_i(t)=t$ when $t\not\supseteq s$.
Apply the label property to obtain $t_i$ and $b=\bigcup_i t_i$ with $L(b)=a$.
The chosen rows $x_i$ for $t_i$ satisfy the limit formula since $R_{k(i)}$
lies in $[0,1]$ and $1/(k(i)+1)$ tends to zero along $U$.

By closedness their limit $p$ lies in $C$. By openness the second claim
puts in $C$ a row point of index $(b,m)$ for some $m$. Its value is
$a_m>R_m$ even though $b\supseteq s$, a contradiction. $\blacksquare$

The sets $\{f=0\}$ and $\{f\ge 1\}$ are disjoint
[zero sets](../glossary/zero-and-cozero-sets.md) of $X$, the second being the zero set of
$\max(1-f,0)$. No clopen set separates them, so $X$ is not
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md).
Equivalently, the cover of $X$ by the cozero sets $\{f\ne 0\}$ and $\{f<1\}$ has no finite
clopen refinement. The union of the members of such a refinement that lie in $\{f<1\}$
would be a clopen set containing $\{f=0\}$ and contained in $\{f<1\}$.
