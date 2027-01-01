---
name: 'A countable Hausdorff Fréchet–Urysohn model for each local $\alpha$-profile'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countable, t2, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.point_model
---
## Statement

Consider the five properties [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md).
The *local $\alpha$-profile* of a point $x$ in a space $X$ consists
of the properties in this list whose selection condition holds at
$x$.

For every such $X$ and $x$ there are a
[Hausdorff](../properties/t2.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) topology on
$\mathbb N$ and a point $a\in\mathbb N$ such that every point
other than $a$ is isolated and, for each of the five properties,
the space has it exactly when it belongs to the local
$\alpha$-profile of $x$.

## Proof

No countably infinite set converges to an isolated point. Thus if
all five conditions hold at $x$, take the discrete topology on
$\mathbb N$ and $a=0$.

*Preserving the five conditions on a countable subspace.*
Otherwise, for each condition that fails at $x$ choose a sequence
of countably infinite sets converging to $x$ witnessing that failure.
In the case of $\alpha_{1.5}$ these sets are pairwise disjoint.
Let $D$ be the union of all the sets chosen in this way together
with $x$. There is at least one failure, so $D$ is countably infinite.

Give $D$ the subspace topology. A subset of $D$ converges to $x$
in $D$ exactly when it does in $X$. Thus the chosen witnesses
still give failures in $D$. Conversely, any condition holding at
$x$ in $X$ still holds there in $D$, since a selection for rows
in $D$ lies in their union, as in the
[heredity argument](alpha-properties-hereditary.md).

*Changing the topology.* Use the construction of the
[countable Fréchet–Urysohn test](alpha-countable-frechet-test.md).
Isolate every point of $D$ other than $x$. Declare a set containing
$x$ open if it contains all but finitely many points of each set
converging to $x$ in the subspace topology. This condition persists
under enlargement and finite intersection, so the rule gives a
topology. The definition preserves convergence of sets to $x$.
Every old neighbourhood of $x$ is now open, so convergence in the
new topology also implies convergence in the old one.

Every singleton away from $x$ is now open and has open complement,
giving Hausdorffness. If $x$ lies in the closure of $S\subseteq D$
and $x\notin S$, then $D\setminus S$ is not open. Thus some set
converging to $x$ meets $S$ in an infinite set. Enumerating that
intersection without repetition gives a sequence in $S$ converging
to $x$. This proves the Fréchet–Urysohn property, since the other
points are isolated.

Only $x$ needs to be tested for the five properties. Transport the
new topology along a bijection $D\to\mathbb N$, taking $a$ to be
the image of $x$.
$\blacksquare$
