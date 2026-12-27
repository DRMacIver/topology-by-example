---
name: 'Free ultrafilter bases obstruct splitting'
kind: general
concerns:
  properties: [omega-menger]
status: lean
lean: TopologyByExample.PolarizedCovers.FreeBase.not_splits
---
## Statement

Let $p$ be a free ultrafilter on $\mathbb N$ and let
$g:X\to\mathcal P(\mathbb N)$ have range a base for $p$. This means
that $g(x)\in p$ for each $x$ and every member of $p$ contains some
$g(x)$. Suppose each coordinate set
$$
U_n=\{x\in X:n\in g(x)\}
$$
is open. Then $X$ fails to [split finite blocks](polarized-omega-covers.md).

## Proof

Each $U_n$ is proper, since $\mathbb N\setminus\{n\}\in p$ and some
$g(x)$ is contained in this complement. For finite $F\subseteq X$ the
intersection $\bigcap_{x\in F}g(x)$ belongs to $p$. Any index $n$ in
it gives $F\subseteq U_n$. Thus the singleton blocks $\{U_n\}$ together
form an $\omega$-cover.

If the blocks with indices in $I$ cover even the individual points,
then $I$ meets every $g(x)$. Hence $I\in p$, for otherwise its
complement would contain a base member. No ultrafilter contains both
parts of a partition, so no split works. $\blacksquare$
