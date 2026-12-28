---
name: 'A positive array with small rows'
order: 17
status: lean
lean: TopologyByExample.IdealPoint.Ranked.thin_rows
---
## Statement

In the ranked support ideal there are small sets $A_n$ whose union
is positive, although every subset of the union meeting each row
$A_n$ in a finite set is small.

## Proof

Use the [marked labels](marks.md) and put $E_j=\{t_i:i<j\}$.
If all but finitely many of a set of labels have support containing
$E_j$ for each fixed $j$, that set is sparse at every admitted
label $b$. Indeed, some $t_i$ is missing from the support of $b$, since the
sequence $(t_i)$ eventually avoids every small set.
Requiring zero at that coordinate excludes all but finitely many
of the given labels.

For each $n$ choose strictly increasing countable ranks $r_{nm}>1$
with supremum $\theta_n$, making the $\theta_n$ strictly increasing.
At rank $r_{nm}$ take a label $h_{nm}$ with support $E_m$.
For fixed $n$ these labels are sparse at every admitted label by
the preceding test. Thus there is a label $b_n$ of rank $\theta_n$
with support
$$
E_n\cup\{h_{nm}:m\in\mathbb N\}.
$$
For each $m$ take a label $d_{nm}$ of rank $r_{nm}$ with finite
support $E_n\cup\{h_{nj}:j<m\}$. Its characteristic function tends
to that of $b_n$ as $m$ increases.

Put $A_n=\{d_{nm}:m\in\mathbb N\}$. A label of rank below
$\theta_n$ must omit some $h_{nj}$ from its support by the rank
restriction. The zero test there excludes all $d_{nm}$ for $m>j$.
Thus $A_n$ is sparse below $\theta_n$ and is small. Any subset
of the union meeting each row finitely passes the marked label
test above and has countably bounded ranks, so is also small.

Finally, given finitely many sparse pieces, choose $\theta_n$
different from all their bounds. A lower bound excludes a tail of
$A_n$ by rank. A higher bound forces sparsity at $b_n$, so the
piece meets $A_n$ only finitely by convergence of the characteristic
functions. The pieces cannot cover $A_n$. $\blacksquare$
