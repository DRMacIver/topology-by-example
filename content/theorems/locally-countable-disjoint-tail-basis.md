---
name: 'Compact open bases built from disjoint tails'
kind: general
concerns:
  properties: [locally-countable, locally-compact, t2, scattered, zero-dimensional]
status: lean
lean: TopologyByExample.HalfLineBridges.disjoint_tails
---
## Statement

Let $X$ be [locally countable](../properties/locally-countable.md),
[locally compact](../properties/locally-compact.md) and
[Hausdorff](../properties/t2.md).
There is a well-founded relation $\prec$ on $X$ and, at each $x\in X$,
a neighbourhood base $(K(x,n))_{n\in\mathbb N}$ of
[countable](../properties/countable.md)
[compact](../properties/compact.md) open sets with the following properties.

* For an isolated $x$, all $K(x,n)$ equal $\{x\}$.
* For every other $x$ there is a sequence $P_j=K(x_j,m_j)$ with
  $x_j\prec x$. These sets are pairwise disjoint, miss $x$, and satisfy
  $$
  K(x,n)=\{x\}\cup\bigcup_{j\ge n}P_j.
  $$

## Proof

*Initial compact open sets.* Each nonempty closed subspace is itself
locally countable, locally compact and Hausdorff. Hence it is
[regular](t2-weakly-locally-compact-implies-regular.md) and
[Baire](regular-weakly-locally-compact-implies-baire.md), and has
[an isolated point](baire-locally-countable-t1-implies-isolated-point.md).
Starting with $X$, remove all isolated points at each successor stage
and intersect the remaining closed sets at limit stages. This must
exhaust $X$ since each nonempty stage loses a point. Let $r(x)$ be
the stage at which $x$ is isolated and put $y\prec x$ if $r(y)<r(x)$.

By construction $x$ has a neighbourhood in which every other point has
lower rank. Inside it take a countable compact neighbourhood, using local
countability and local compactness. The space is
[zero-dimensional](regular-locally-countable-implies-zero-dimensional.md),
so inside this neighbourhood we can take a clopen neighbourhood $C_x$
of $x$. It is still countable and compact.

*The recursion.* Proceed by rank, taking the stated singleton base at
isolated points. For a nonisolated $x$, assign distinct natural numbers
to the points of $C_x$. Set $K(x,0)=C_x$. Given a compact open $K(x,j)$
containing $x$, it contains another point since $x$ is nonisolated.
Take the point $x_j$ of least assigned number other than $x$ still
in $K(x,j)$. It has lower rank, so choose a previously constructed
$P_j=K(x_j,m_j)$ inside the open set $K(x,j)\setminus\{x\}$.
Set $K(x,j+1)=K(x,j)\setminus P_j$. This remains compact and open
because $P_j$ is open and closed.

*The base property.* The assigned numbers of the $x_j$ increase
strictly. Every other point of $C_x$ must eventually be removed, for
while a point remains its number bounds the number selected at that step.
This gives the stated disjoint tails. If $U$ is open about $x$, the
compact set $C_x\setminus U$ is covered by the $P_j$. Finitely many
suffice, so all sufficiently late $K(x,n)$ are contained in $U$.
$\blacksquare$
