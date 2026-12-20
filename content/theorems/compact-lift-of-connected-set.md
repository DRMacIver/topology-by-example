---
name: 'Connecting countably many lifts over a locally connected continuum'
kind: general
status: lean
lean: TopologyByExample.Crossing.compact_lift
concerns:
  properties: [compact, t2, locally-connected, perfectly-normal, second-countable, metrizable]
---
## Statement

Let $q:X\to Z$ be a continuous surjection from a
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[perfectly normal](../properties/perfectly-normal.md) space to a compact
metric space. Suppose $L\subseteq Z$ is a nonempty compact connected
[locally connected](../properties/locally-connected.md) set and
$W\subseteq X$ contains $q^{-1}[L]$. Suppose any two points of a
common fibre over $L$ lie together in a connected
[second-countable](../properties/second-countable.md) subspace of $W$,
and countably many compact second-countable subsets of $X$ together
meet every fibre over $L$ with at least two points. Then every
countable subset of $q^{-1}[L]$ lies in one connected second-countable
subspace of $W$.

## Proof

Restrict the compact sets $K_n$ to $q^{-1}[L]$ and put $A_n=q[K_n]$.
Form $S_0$ from the prescribed points, the $K_n$ and all lifts of
singleton fibres over $L$. The latter embed by $q$ since $q$ is closed.
The [countable union theorem](perfect-compact-countable-unions.md)
makes $S_0$ second countable, and $q[S_0]=L$.

Fix a countable connected open base in $L$, obtained by taking
components of basic open sets. For each basic $U$ meeting $A_n$ and
each component $C$ of $U\setminus A_n$, choose
$y\in\overline C\cap U\cap A_n$. Otherwise $C$ would be clopen in
$U$, since it is open by local connectedness and closed in the
complement of $A_n$ in $U$. Add one point over $y$ in the closure
of $S_0\cap q^{-1}[C]$, possible since $q$ is closed. This produces
a second-countable set $S$, as disjoint open families in $L$ are
countable.

Take countably many pairs dense in $\{(a,b)\in S\times S:q(a)=q(b)\}$
and add a connected second-countable witness in $W$ for each pair.
The resulting $T$ is second countable by the same union theorem.

A continuous colouring of $T$ in two discrete colours agrees at
the two points of each selected pair, hence by density on every pair
in $S$ with equal image. It induces a colouring $c$ of $L$, continuous
on each $A_n$ by compactness of $K_n$, and continuous at points off
their union by closedness of $q$ and uniqueness of the lift there.
The intersection $M$ of the closures of the two colour classes in
$L$ is therefore contained in $\bigcup_n A_n$.

If $M$ were nonempty, Baire's theorem would give a nonempty open
piece of $M$ inside some $A_n$. Take a basic $U$ meeting this piece
so small that $U\cap M\subseteq A_n$ and $c$ is constant on
$U\cap A_n$. Each component $C$ of $U\setminus A_n$ misses $M$,
hence has constant colour by connectedness. The point added over
$\overline C\cap U\cap A_n$ forces that colour to agree with the
colour on $U\cap A_n$, by continuity upstairs. Thus $U$ has just
one colour, impossible. Hence $M$ is empty and $c$ is constant by
connectedness of $L$. Each witness meets $S$, so $T$ has just one
colour. This proves connectedness. $\blacksquare$
