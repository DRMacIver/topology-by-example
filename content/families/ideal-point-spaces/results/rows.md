---
name: 'Small rows testing compact sets'
order: 19
status: lean
lean: TopologyByExample.IdealPoint.Ranked.rows
---
## Statement

In the [ranked example](../../../spaces/ranked-ideal-point/index.md)
there are pairwise disjoint nonempty small sets $R_\alpha$, for
$\alpha<\omega_1$, with the following property. For $A\subseteq\omega_1$
there is a member of $\mathcal I^\perp$ meeting $R_\alpha$ for every
$\alpha\in A$ if and only if $A$ is countable.

## Proof

Write $S(b)$ for the support of a label $b$. The
[admission rule](../../ranked-support-products/index.md) covers each
support by finitely many sparse pieces.
If a sparse piece contains an admitted label $b$, it contains only finitely many
labels with the same support as $b$, by the test at $b$.
Consequently any admitted support meets each such class only finitely.

**Coding strings.** Put $E_i=\{t_j:j<i\}$ for the
[marks](marks.md). Choose distinct admitted labels $r(n,i,j)$
with support $E_i$, varying the ranks. Let $\lambda$ be a countable
ordinal strictly above all these ranks. For each natural number $n$
and finite string $s$ choose a label $d(n,s)$ of rank $\lambda+1$
with support
$$
\{r(n,0,0)\}\ \cup\
\{r(n,i,j):i<|s|,\ 0\le j\le s(i)+1\}.
$$
These finite supports determine $n$ and $s$.

For fixed $n$ and $f\in\mathbb N^{\mathbb N}$ the supports
corresponding to the prefixes of $f$ increase to a support admissible
at rank $\lambda$. Indeed, it has only finitely many labels at
each level $i$, so the [test by marks](array.md) gives sparsity
at every admitted label. No admitted support contains all the
$d(n,f|_k)$. Any sparse piece containing even one has bound above
$\lambda+1$ and must pass the test at the limit support. It therefore
contains only finitely many of these labels.

**Coding well-orders.** Let $D(\alpha,n)$ consist of the $d(n,s)$
for strings $s$ coding [descents for $\alpha$](descents.md).
This set is sparse at every admitted $b$. For each $i$ some
$r(n,i,j_i+1)$ is missing from $S(b)$, by finiteness within each
class of equal supports. Requiring agreement there forces
$s(i)<j_i$ whenever $s(i)$ is defined. The tree of descents obeying
all these bounds is finitely branching and has no infinite branch.
It has finite height, say less than $m$. The first $m$ tests thus
leave only finitely many strings.

Take distinct labels $q(\alpha,i)$ with empty support, again varying
the ranks. Let $x_{\alpha,n}$ have support
$$
D(\alpha,n)\ \cup\ \{q(\alpha,i): i\le n\}.
$$
This is possible at a sufficiently high countable rank since adding
finitely many labels preserves sparsity. The tags $q(\alpha,0)$
distinguish the rows $R_\alpha=\{x_{\alpha,n}:n\in\mathbb N\}$.
Each row is small. Every admitted $b$ omits some $q(\alpha,i)$
from $S(b)$, while the supports in this row eventually contain it.

**Meeting the rows.** From countably many rows take one entry each
in distinct columns. Their supports are disjoint. Each coordinate
is therefore eventually zero. Every sparse piece meeting the chosen
set has positive bound and can be tested at the empty support of rank
zero. It meets the chosen set only finitely, so that set
belongs to $\mathcal I^\perp$.

If a member of $\mathcal I^\perp$ met uncountably many rows, it would contain
$x_{\alpha,n}$ for a fixed $n$ and uncountably many $\alpha$.
Choose [simultaneous descents](descents.md), taking all auxiliary
parameters constant. The resulting labels $x_{\alpha_k,n}$ form
an infinite small set. Indeed, at each admitted $b$ some
$d(n,f|_j)$ is missing from $S(b)$, whereas it belongs to
$S(x_{\alpha_k,n})$ for every $k\ge j$. This contradicts
membership in $\mathcal I^\perp$. $\blacksquare$

By the [description of compact sets](compact.md), a collection of these
rows can all be met by a single compact set if and only if it is
countable. Indeed, adjoining $p$ to a member of $\mathcal I^\perp$ gives
a compact set, and the labels in any compact set form a member of
$\mathcal I^\perp$.
