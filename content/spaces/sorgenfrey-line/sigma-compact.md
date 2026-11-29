---
value: false
status: proved
---
## Proof

We show that every compact subset $K$ of $\mathbb{S}$ is countable. Since
$\mathbb{R}$ is uncountable and a countable union of countable sets is
countable, $\mathbb{S}$ is then not a countable union of compact sets.

Let $x \in K$. The sets $[x, \infty)$ and $(-\infty, x - 1/n)$, $n \ge 1$, are
open in $\mathbb{S}$ (each is a union of basic intervals $[a, b)$) and cover
$\mathbb{R}$. Finitely many of them cover $K$, so for some $n$ the sets
$[x, \infty)$ and $(-\infty, x - 1/n)$ cover $K$, and the interval
$[x - 1/n, x)$ misses $K$. Choose a rational $q_x$ with $x - 1/n < q_x < x$;
then $(q_x, x) \cap K = \emptyset$.

The map $x \mapsto q_x$ from $K$ to $\mathbb{Q}$ is injective. Indeed, let
$x < y$ in $K$. Then $x \notin (q_y, y)$, while $x < y$, so $x \le q_y$; and
$q_x < x$. Hence $q_x < q_y$. So $K$ is countable. $\blacksquare$

Since [compact spaces are σ-compact](../../theorems/compact-implies-sigma-compact.md),
the Sorgenfrey line is not compact. Being Lindelöf, it is not weakly locally
compact, since
[weakly locally compact Lindelöf spaces are σ-compact](../../theorems/lindelof-weakly-locally-compact-implies-sigma-compact.md),
and not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).
