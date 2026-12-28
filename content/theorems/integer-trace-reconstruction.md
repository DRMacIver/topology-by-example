---
name: 'Recovering an extension from its compact open sets'
kind: general
concerns:
  properties: [locally-compact, t2, compact-open-basis]
status: lean
lean: TopologyByExample.CompactTraces.Presentation.reconstruction
---
## Statement

Let a [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space $Y$ be the disjoint union
of a subspace $X$ and a dense copy of $\mathbb N$ consisting
of isolated points. Given any [compact open base](../properties/compact-open-basis.md)
$\mathcal B$ of $X$, one can assign traces on $\mathcal B$
so that the [integer trace extension](../families/moore-trace-extensions/index.md)
is homeomorphic to $Y$ by the map fixing the given points
of $X$ and $\mathbb N$.

## Proof

*Compact open lifts.* For $B\in\mathcal B$ choose an open $U$
containing $B$ whose closure is compact and misses $X\setminus B$.
Indeed, $X$ is closed, so $X\setminus B$ is closed in $Y$.
Use local compactness and regularity at each point of $B$,
then take a finite subcover of $B$.
The boundary of $U$ misses $X$ and contains no isolated point.
Thus $U$ is compact and open. Denote it by $U_B$ and put
$A_B=U_B\cap\mathbb N$.

*Trace conditions.* If $B$ is nonempty, a finite trace could
be removed from $U_B$ to leave a nonempty open set missing the
dense integers. If $B,C$ are disjoint then $U_B\cap U_C$
is a compact set of isolated points, hence finite.
For $B\subseteq\bigcup_{i=1}^m C_i$ the compact set
$U_B\setminus\bigcup_{i=1}^m U_{C_i}$ is finite for the same reason.

*Topology.* Each lift $B^k$ is open in $Y$, being obtained
from $U_B$ by deleting finitely many integers.
Conversely, for an open $V\subseteq Y$ and $x\in V\cap X$
take $B$ with $x\in B\subseteq V\cap X$.
The set $U_B\setminus V$ is compact and consists of integers,
so $B^k\subseteq V$ for some $k$. At integers the singleton
neighbourhoods suffice. $\blacksquare$
