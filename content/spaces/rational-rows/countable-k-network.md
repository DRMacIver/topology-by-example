---
value: true
status: lean
lean: TopologyByExample.RationalRows.countableKNetwork
---
Let $\mathcal N$ consist of the intervals $(a,b)\cap\mathbb Q$ with rational endpoints, the singletons, and the final
segments $\{s_{n,k}:k\ge m\}$ of rows. This family is countable. Let $K$ be compact and $U\supseteq K$ open. We cover
$K$ by finitely many members of $\mathcal N$ contained in $U$. If $\infty\notin K$, then $K$ is a compact subset of
$\mathbb Q$, and finitely many rational intervals suffice. Suppose that $\infty\in K$.

*Near a row limit.* For each $n$ there is $\delta_n>0$ such that every rational $q\in K$ with
$|q-\ell_n|<\delta_n$ belongs to the $n$th row. Otherwise choose $q_j\in K\cap\mathbb Q$ outside the $n$th row with
$|q_j-\ell_n|<\frac1{j+1}$. For each $J$ the set $C_J=\{q_j:j\ge J\}$ is closed in $\mathbb Q$, as $q_j\to\ell_n$ and
$\ell_n$ is irrational. It misses the $n$th row and contains only finitely many points of any other row, because
$\ell_m\ne\ell_n$ for $m\ne n$. So $C_J$ is closed in $X$. The sets $C_J$ are nonempty, decreasing, closed subsets of
$K$, so they have a common point $q$. Then $|q-\ell_n|<\frac1{j+1}$ for arbitrarily large $j$, and $q=\ell_n$, a
contradiction.

*Near zero.* There is $\varepsilon>0$ such that $K\cap(-\varepsilon,\varepsilon)$ is empty or lies in a rational
interval contained in $U$. If $0\in U$, then $U$ contains $(-\varepsilon,\varepsilon)\cap\mathbb Q$ for some rational
$\varepsilon>0$. Otherwise $0\notin K$, and $K$ is closed because
[sequential spaces with unique sequential limits are KC](../../theorems/sequential-unique-sequential-limits-implies-kc.md).

*The cover.* Choose $M$ with $\frac1{M+1}<\varepsilon$, so that $0<\ell_n<\varepsilon$ for $n\ge M$. We cover $K$ in
four parts.

- The point $\infty$ is covered by $\{\infty\}$.
- The part in $(-\varepsilon,\varepsilon)$ is covered by one interval or is empty.
- For $n<M$ the rational points of $K$ within $\delta_n$ of $\ell_n$ lie in the $n$th row. A final segment of the row
  lies in $U$, and finitely many singletons cover the remaining points of $K$ in the row.
- Let $P$ be the set of rationals $q$ with $|q|\ge\varepsilon$ and $|q-\ell_n|\ge\delta_n$ for all $n<M$. It is closed
  in $\mathbb Q$ and contains only finitely many points of each row, so it is closed in $X$. Thus $K\cap P$ is a
  compact set of rationals, covered by finitely many rational intervals contained in $U$. $\blacksquare$
