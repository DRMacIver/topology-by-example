---
value: true
status: lean
lean: instance
---
Suppose a subspace has an open cover with no countable subcover.
Choose rows $y_i$ of that subspace for $i<\omega_1$, each outside
the cover members chosen at earlier stages, and at each stage choose
one cover member containing the new row. Refining by basic cylinders,
obtain finite sets $F_i$ of columns such that $y_j$ differs from
$y_i$ on $F_i$ whenever $i<j$.

By the $\Delta$-system lemma we may restrict to uncountably many
indices for which the sets $F_i$ have a common pairwise intersection
$R$. Thin further to an uncountable set $S$ on which all the rows
agree on $R$, using finiteness of the possible patterns there. Put
$E_i=F_i\setminus R$. These sets are pairwise disjoint on $S$.
We will find $i<j$ in $S$ with $y_j$ agreeing with $y_i$ on $E_i$.

For $b<\omega_1$ put $D_b=\bigcup_{i\le b} E_i$. Consider all
[conditions](index.md) whose cones have height at most $b$ and
meet $D_b$. There are only countably many. Say $i$ **matches** a
condition if $y_i$ meets its requirements on $E_i$, ignoring other
columns. For each of these conditions having a match in $S$ above
$b$, choose one such index. Let $f(b)<\omega_1$ strictly bound
these choices and a height distinguishing all columns of $D_b$.
Such a height exists since $D_b$ is countable.

Take a nonzero countable ordinal $\delta$ with $f(b)<\delta$
whenever $b<\delta$. For example, start at one, repeatedly take a
strict upper bound of the current ordinal and the values of $f$
below it, and take the supremum after countably many steps. Thus
columns appearing before $\delta$ have distinct initial segments
of height $\delta$ whenever they are distinct. Also, for $b<\delta$
a match as above can always be taken strictly between $b$ and
$\delta$.

For each $i\in S$ below $\delta$ let $q_i$ prescribe the bits of
$y_i$ on $E_i$, extending each bit to the whole cone of height
$\delta$ about that column. The $q_i$ form a countable family $Q$.
Choose $j\in S$ above $\delta$ such that $y_j$ decides $Q$. This
is possible since only countably many rows of $X$ can fail to
decide $Q$ and the $y_j$ are distinct.

Let $p$ be any condition realized by $y_j$. Consider those of its
requirements whose cones meet a cone used by $Q$.

* A cone of height at least $\delta$ meets cones from at most one
  $q_i$, since distinct columns used before $\delta$ have distinct
  initial segments at $\delta$ and the $E_i$ are disjoint on $S$.
* A shorter cone contains any cone of height $\delta$ that it meets.
  In particular it contains a column from some $E_i$ with $i<\delta$.
  Choose one such index for each shorter cone.

Choose $b<\delta$ bounding the exceptional indices in the first case,
the chosen indices in the second case and all the shorter heights.
The shorter requirements under consideration have a simultaneous
match at $j$, hence a match $i\in S$ strictly between $b$ and
$\delta$. These requirements agree with $q_i$ on every overlap,
and all other requirements of $p$ miss the cones of $q_i$. Thus
$p$ is compatible with $q_i$.

Since $y_j$ decides $Q$, it must therefore realize some $q_i$.
It agrees with $y_i$ on $E_i$ and hence on $F_i$, a contradiction.
$\blacksquare$
