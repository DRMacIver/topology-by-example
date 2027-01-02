---
name: 'A countable $k$-network for a grid of converging columns'
kind: general
concerns:
  properties: [countable, t2, frechet-urysohn, almost-discrete, countable-k-network, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Slice.exists_space
---
## Statement

There is a countable Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space $X$ with a unique nonisolated point $x$ and an injection
$p:\mathbb N^3\to X$ with image $X\setminus\{x\}$ such that for
every $A\subseteq\mathbb N^3$,
$$
 p[A]\longrightarrow x
 \quad\Longleftrightarrow\quad
 \{k\mid \exists m,\ (n,k,m)\in A\}\text{ is finite for every }n.
$$
A set *converges* to $x$ if each neighbourhood of $x$ contains
all but finitely many of its points.

The space has a [countable $k$-network](../properties/countable-k-network.md)
and [countable $cs^*$-character](transversal-network-tests.md).
It satisfies the [unrestricted full dichotomy](transversal-overlap.md)
and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

In $D=\mathbb N^3$ call the points with fixed $n$ a *slice* and those
with fixed $(n,k)$ a *column*. The condition on $A$ allows only
finitely many columns in each slice. We use these sets to define a
topology and then specify each network member by finitely many
slice indices, column indices and points.

*The space.* Adjoin $x$ to $D$ and take $p$ to be the inclusion.
Make the grid points isolated. A set $U$ containing $x$ is open
exactly when it contains all but finitely many points of every $A$ satisfying
the condition. This gives a topology, since two finite sets of
omitted points have finite union, and enlarging $U$ preserves the
condition. The set $D\cup\{x\}$ is countable. The space is Hausdorff
because each grid singleton and its complement are open. Every column
converges to $x$, so $x$ is nonisolated. A
[topology defined by converging sets](frechet-from-converging-sets.md)
is Fréchet–Urysohn.

*The convergence test.* Every set satisfying the condition converges
to $x$ by construction. If $A$ uses infinitely many columns in a
single slice, choose one point of $A$ from each of these columns.
The chosen set meets every set satisfying the condition only
finitely, so its complement is an open neighbourhood of $x$
missing infinitely many points of $A$.

*The network.* For finite sets $F$ of slice indices and $C$ of
column indices, take the union of $\{x\}$, all slices outside $F$
and all columns in $C$. Allow deletion of any finite set $E$ of
grid points. Together with all finite subsets of $X$ these sets
form a countable family.

Let $K\subseteq U$ with $K$ compact and $U$ open. If $x\notin U$,
then $K$ is compact discrete and hence finite. Suppose $x\in U$.
Only finitely many slices meet $X\setminus U$, since one omitted
point from each such slice would otherwise give an infinite set
converging to $x$ outside $U$. Use their indices for $F$.

For every open neighbourhood $V$ of $x$, the compact set
$K\setminus V$ is discrete and hence finite. Thus $K\cap D$
converges to $x$. It uses only finitely many columns in the slices
indexed by $F$. Use these columns for $C$ and delete just their
points outside $U$. This gives a finite $E$ since each column
converges to $x$. The resulting network member contains $K$ and
lies in $U$.

The [countable $k$-network gives countable $cs^*$-character](countable-k-network-cs-star.md),
which [gives both required dichotomies](transversal-network-inducing.md).
$\blacksquare$
