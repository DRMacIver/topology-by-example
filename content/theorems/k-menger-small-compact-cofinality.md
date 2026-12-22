---
name: '$k$-Menger spaces from small cofinal families of compact sets'
kind: general
concerns:
  properties: [k-lindelof, k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.kMenger_of_small_cofinality
---
## Statement

Let $X$ be [$k$-Lindelöf](../properties/k-lindelof.md).
A family of compact sets is *cofinal* if every compact subset of $X$
lies in some member of the family. If there is such a family of size
less than the [dominating number](../axioms/dominating-number-aleph-one.md)
$\mathfrak d$, then $X$ is [$k$-Menger](../properties/k-menger.md).

## Proof

Let $(K_i)_{i\in I}$ be cofinal, with $|I|<\mathfrak d$. Given a
sequence of $k$-covers, take a countable $k$-subcover of each. Each
subcover has a member containing the empty set, so list the $n$th
subcover as $(U_{n,j})_{j\in\mathbb N}$, with repetitions if necessary.

For each $i\in I$ choose $f_i\colon\mathbb N\to\mathbb N$ with
$K_i\subseteq U_{n,f_i(n)}$ for every $n$. By the definition of
$\mathfrak d$ there is a function $g\colon\mathbb N\to\mathbb N$
such that for each $i$ we have $f_i(n)<g(n)$ for infinitely many $n$.

At stage $n$ select the sets $U_{n,j}$ with $j\le g(n)$. For any
compact $K$ take $i$ with $K\subseteq K_i$ and then $n$ with
$f_i(n)<g(n)$. The selected set $U_{n,f_i(n)}$ contains $K$.
$\blacksquare$
