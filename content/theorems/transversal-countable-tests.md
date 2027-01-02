---
name: 'Countably many tests for convergence give a countable $k$-network'
kind: general
concerns:
  properties: [countable-k-network, countable, t2, almost-discrete]
status: lean
lean: TopologyByExample.Alpha.Transversal.TestsConvergence.kNetwork
---
## Statement

Suppose $X$ is countable Hausdorff, all its points except possibly $x$
are isolated, and there are sets $E_{i,n}\subseteq X$ for $i\in I$ and
$n\in\mathbb N$, where $I$ is countable, such that for every $A\subseteq X$
$$
 A\text{ converges to }x
 \quad\Longleftrightarrow\quad
 \forall i\ \exists n\quad A\setminus E_{i,n}\text{ is finite}.
$$
Here convergence means that every neighbourhood of $x$ contains
all but finitely many points of $A$. Then $X$ has a
[countable $k$-network](../properties/countable-k-network.md).

## Proof

Take all finite intersections of the $E_{i,n}$, including $X$
itself, and allow finitely many points to be added or removed.
Adjoin every finite subset of $X$. The resulting family is countable.

Let $K\subseteq U$ with $K$ compact and $U$ open. If $x\notin K$,
then $K$ is compact discrete, hence finite. Otherwise $K$ converges
to $x$ since the part outside any open neighbourhood of $x$ is
compact discrete.

For each $i$ choose $n_i$ with $K\setminus E_{i,n_i}$ finite.
Some finite intersection of the chosen sets has only finitely many
points outside $U$. Otherwise write $I=\bigcup_j F_j$ for increasing
finite $F_j$. Choose successively distinct points
$$
 a_j\in\Bigl(\bigcap_{i\in F_j}E_{i,n_i}\Bigr)\setminus U,
$$
where the empty intersection is $X$.
Their range passes every test and lies outside $U$, a contradiction.
The intersection misses only finitely many points of $K$. Add these
and remove the finitely many points outside $U$ to obtain a single
network member between $K$ and $U$. $\blacksquare$
