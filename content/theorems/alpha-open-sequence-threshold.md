---
name: 'The sharp finite fibre sizes for an open map from a third-gap compactum to a convergent sequence'
kind: general
concerns:
  properties: [alpha-1, alpha-2, alpha-3, compact, t2, separable, hereditarily-realcompact, finite-cantor-bendixson-rank, strongly-frechet-urysohn]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.sharp_open_sequence
---
## Statement

Let $(m_n)$ be any sequence of positive integers. The following
are equivalent in ZFC.

1. $m_n\to\infty$.
2. There is a continuous open surjection $f:X\to\mathbb N\cup\{\infty\}$
   onto an ordinary convergent sequence with $|f^{-1}\{n\}|=m_n$,
   satisfying all the conditions below.

* $X$ is compact Hausdorff, separable,
  [hereditarily realcompact](../properties/hereditarily-realcompact.md)
  and [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
  It has [$\alpha_3$](../properties/alpha-3.md) and fails
  [$\alpha_2$](../properties/alpha-2.md).
* Every fibre has [$\alpha_1$](../properties/alpha-1.md).
* The limit fibre is exactly the first
  [Cantor–Bendixson derivative](../glossary/cantor-bendixson-derivative.md)
  $X'$. Both its cardinality and its pseudocharacter equal the
  [bounding number](bounding-dominating-splitting-numbers.md)
  $\mathfrak b$. The second derivative is a singleton.
* For each $x\in X'$ there is a continuous section $s$ with
  $f\circ s=\mathrm{id}$ and $s(\infty)=x$.

## Proof

*Necessity.* If the sizes do not diverge,
[openness forces $\alpha_1$](alpha-open-sequence-obstruction.md),
hence $\alpha_2$.

*Sufficiency.* We construct $X$ for every diverging sequence.

**The original traces.** Take an
[unbounded scale](bounding-scales.md) $(u_i)_{i<\mathfrak b}$
of functions on $\mathbb N$ and distinct Cantor labels $x_i$.
On a countable ground set $D$ of pairs of a finite binary string
and an integer put
$$
A_i=\{(x_i\mathbin{\upharpoonright}k,j):0\le j\le u_i(k)\}.
$$
These are almost disjoint since distinct labels share only finitely
many prefixes. The [compactified Ψ-space](compact-psi-alpha-correspondence.md)
of these traces fails $\alpha_2$. Indeed each column
$\{(w,j):j\in\mathbb N\}$ meets every trace in a finite set.
If a set meeting every column also met each trace finitely, let
$h(w)$ be the first selected height in column $w$. For every $i$,
eventually $h(x_i\mathbin{\upharpoonright}k)>u_i(k)$, giving the
contradictory common bound $k\mapsto\max_{|w|=k}h(w)$.

**Fitting all traces into the prescribed blocks.** Take a new ground
set made of disjoint blocks $D_n$ of size $m_n$. We define a
finite-to-one surjection $q:\bigcup_n D_n\to D$. Map the first
point of each block to the $n$th member of a fixed enumeration of
$D$ without repetitions. When a second point is available, map it
to $(\varnothing,n)$, using the empty string.

Choose $k(n)\to\infty$ so slowly that $2^{k(n)}+2\le m_n$ for
all sufficiently large $n$. For each such $n$, use the remaining
positions to represent all the markers
$$
(w,0),\qquad |w|=k(n).
$$
Map unused positions to the same point as the first. This map is
finite-to-one because any given string length occurs at only
finitely many stages. Every $q^{-1}[A_i]$ meets every sufficiently
late block by the marker at $x_i\mathbin{\upharpoonright}k(n)$.
The preimage of the empty-string column also meets every sufficiently
late block and meets each expanded trace finitely.

**The compactum.** Take $X$ to be the one-point compactification of
the Ψ-space of the expanded traces $q^{-1}[A_i]$.
[Finite replication](alpha-1-5-weighted-psi.md) preserves failure
of $\alpha_2$. Label each point of $D$ by a Cantor sequence
extending its string, and pull back these labels by $q$.
They converge to $x_i$ on the expanded trace with index $i$.
The [labelling argument](labelled-psi-compactification.md), valid
also for subsets of the Cantor labels, gives all the asserted
properties of $X$, including $\alpha_3$.

Its first derivative consists of the $\mathfrak b$ tips and the
compactification point. In this subspace the tips are isolated and
the neighbourhoods of the compactification point are cofinite.
Thus $X'$ has $\alpha_1$, the second derivative of $X$ is a
singleton, and $\psi(X')=|X'|=\mathfrak b$.

**The projection and sections.** Send each $D_n$ to $n$ and $X'$
to $\infty$. The blocks are finite sets of isolated points, hence
clopen. This proves continuity, including at the limit since its
neighbourhoods have finite complement. For a section through a
given tip, choose one point in its trace on each sufficiently late
block. For a section through the compactification point, choose
the point representing $(\varnothing,n)$. Its range meets each
expanded trace finitely, so it
[converges to the compactification point](compact-psi-convergence.md).
Fill the finitely many missing choices arbitrarily.

Finally if $U$ is open and $\infty\in f[U]$, choose a section $s$
through a point of $U$ in the limit fibre. Then $s^{-1}[U]$ is a
neighbourhood of $\infty$ contained in $f[U]$. All other image
points are isolated. This proves openness. $\blacksquare$

The value $\mathfrak b$ is also sharp. Below it,
[small pseudocharacter on the derivative](alpha-small-derivative.md)
forces $\alpha_1$.
