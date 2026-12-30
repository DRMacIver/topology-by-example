---
name: Full projections compatible with membership tests
kind: general
concerns: {properties: [star-compact, countable-sets-closed]}
status: lean
lean: TopologyByExample.StarUltrafilters.matrix
---
## Statement

Fix an uncountable regular cardinal $\kappa$. Write
$\lambda=2^{2^\kappa}$, $\mu=2^\lambda$, take $|A|=\mu$,
and let $K$ be a nonempty set of size at most $\mu$.
Put $J=A^\kappa\times A$.

There is a map $g:A\to K\times 2^J$ with both properties below. We call
the elements of $A$ *rows* and those of $J$ *columns*. The *bit* of row
$a$ in column $j$ is the coordinate of $g(a)$ at $j$.

* For every $k\in K$ and every assignment of bits to at most $\lambda$
  columns, some row has first coordinate $k$ and those bits.
* Given $T\subseteq A$ and nonempty $B\subseteq A$, each of size at
  most $\kappa$, the bits in some column agree on $T$ with the
  characteristic function of $B$.

## Proof

Start each column $(f,\gamma)$ with the characteristic function of
$\operatorname{ran}f$. Allow each row to change at most $\lambda$ columns.

A request specifies a member of $K$, a list of $\lambda$ columns and
a list of $\lambda$ bits. There are at most $\mu$ requests, since
$\mu^\lambda=\mu$ and $|J|=\mu$. Assign the rows to requests
surjectively. In each row use the requested member of $K$ and write
the requested bits on the listed columns, resolving repetitions by
using one occurrence. A partial assignment can be listed consistently,
padding the list by repetition or using any list for the empty assignment.
This proves the first assertion.

For the second, list $B$ as the range of $f:\kappa\to A$. Among the rows
of $T$ at most $\kappa\lambda=\lambda$ second indices $\gamma$ occur
in changed columns. Choose any other $\gamma$. The column $(f,\gamma)$
retains all required values. $\blacksquare$
