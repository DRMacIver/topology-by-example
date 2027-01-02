---
name: 'Testing both transversal dichotomies and the five $\alpha$-properties on an almost discrete space'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy, countably-infinite, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Transversal.almostDiscrete_model
---
## Statement

For any space $X$ there is a Hausdorff
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) topology on
$\mathbb N$ such that the resulting space and $X$ agree on each
of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md),
[$\alpha_4$](../properties/alpha-4.md) and the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies.

## Proof

Choose a [point $y$ in a space $Y$](transversal-profile-point.md)
whose seven local conditions agree with the seven global properties
of $X$. This also covers empty $X$. Write $A\to y$ if every
neighbourhood of $y$ misses only finitely many points of $A$.

*Obtaining a countably infinite space.* If no countably infinite
set converges to $y$, all seven conditions hold there. Use the
indiscrete topology on $\mathbb N$ with distinguished point $0$.
Every set converges to $0$, so the union of the input sets solves
every selection problem there.

Otherwise take a countably infinite $A\to y$ and adjoin $A$ to the
[countable set preserving the seven conditions](transversal-countable-support.md)
at $y$. Give the union the subspace topology of $Y$. It is countably
infinite, all seven local conditions at $y$ are unchanged and $A$
still converges to $y$.

*Isolating all but one point.* In either case call the countably
infinite space $D$ and its distinguished point $a$. Some infinite
set converges to $a$. Use the topology from the
[countable Fréchet–Urysohn test](alpha-countable-frechet-test.md).
Make every point other than $a$ isolated. Declare a set containing
$a$ open if it contains all but finitely many points of each set
converging to $a$ in the original topology on $D$. The condition is
preserved under enlargement and finite intersection. It preserves
convergence at $a$ in both directions, since each old neighbourhood
of $a$ is open in the new topology.

Each singleton away from $a$ is clopen, giving Hausdorffness.
The infinite converging set ensures that $a$ is nonisolated. If $a$
lies in the new closure of $S$ and $a\notin S$, then $D\setminus S$
is not open. Thus some set converging to $a$ meets $S$ infinitely.
Enumerating this intersection without repetition gives a sequence
from $S$ converging to $a$. This proves the Fréchet–Urysohn property.

Only $a$ admits an infinite converging set, and all seven local
conditions there depend only on which sets converge to $a$.
Transport this topology along a bijection from $D$ to $\mathbb N$.
$\blacksquare$
