---
name: 'Nonempty countable open sets in a crowded homogeneous zero-dimensional T₁ space are homeomorphic, with prescribed images of closed discrete sets'
kind: general
concerns:
  properties: [countable, homogeneous, zero-dimensional, t1, has-isolated-point]
status: lean
lean: TopologyByExample.ShiftOrbit.Patches.matching_subsets
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md),
[zero-dimensional](../properties/zero-dimensional.md)
[$T_1$](../properties/t1.md) space
[without isolated points](../properties/has-isolated-point.md), and
let $U,V$ be nonempty [countable](../properties/countable.md) open
subsets. Let $A\subseteq U$ and $B\subseteq V$ be closed discrete
subsets of $X$. Every bijection $f\colon A\to B$ extends to a
homeomorphism $U\to V$.

## Proof

Call the points of $A$ and of $B$ *marked*. Call $(x,y)\in U\times V$
admissible if $x\notin A$ and $y\notin B$,
or $x\in A$ and $y=f(x)$. A nonempty open subset of $X$ cannot be
contained in a discrete subspace, since isolating one of its points
would give an isolated point of $X$. Thus admissible pairs project
onto both open sets. Enumerate all such pairs.

Keep two nonempty open remainders $P,Q$, starting with $U,V$, so
that corresponding marked points are still present in pairs. For
each requested pair $(x,y)$ keep $x$ if it remains in $P$ and
otherwise choose any unmarked point of $P$. Make the same choice
for $y$ in $Q$. The resulting pair $(a,b)$ is admissible, since
marked points of a requested pair have either both been removed or
both been retained.

Choose an ambient homeomorphism $h$ taking $a$ to $b$. Choose open
neighbourhoods $P'$ of $a$ and $Q'$ of $b$ inside the remainders
which contain no other marks. Closed discreteness permits this.
Keep at least one point of each remainder outside its neighbourhood,
using $T_1$ and the absence of isolated points. Take a clopen
neighbourhood $C$ of $a$ inside $P'\cap h^{-1}(Q')$. Match $C$
to $h(C)$ by $h$ and remove both. The smaller remainders meet the
same requirements.

Each requested point is covered by its turn. We have partitioned
both open sets into corresponding open pieces on which the chosen
maps agree with all prescriptions. Gluing the maps and their
inverses proves the claim. $\blacksquare$

Taking $A$ and $B$ empty shows that any two nonempty countable open
subsets of $X$ are homeomorphic.
