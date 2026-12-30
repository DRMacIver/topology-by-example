---
name: Fences with a common point at infinity
kind: general
concerns: {properties: [anticompact, fixed-point-property, strongly-paracompact]}
status: lean
lean: TopologyByExample.FenceArms.op
---
## Statement

Let $I$ be an index set and $\mathcal U$ a free
[ultrafilter](../glossary/filter-and-ultrafilter.md) on $\mathbb N$.
Put $A=I\times\mathbb N$. Write $N_r C$ for the points of $A$
at distance at most $r$ from $C$, measuring the usual distance
within each arm $\{i\}\times\mathbb N$ and taking points on
different arms to be infinitely far apart.

Call $C\subseteq A$ large if $\{n:(i,n)\in C\}\in\mathcal U$
for every $i$. Call $B\subseteq A$ small if some large $C$ satisfies
$$
|B\cap N_r C|<\aleph_0\qquad\text{for every }r\in\mathbb N.
$$
There is a topology on $X=A\cup\{p\}$ in which $V$ is open
exactly when it satisfies both conditions below.

* Within each arm, whenever $V$ contains an even index, it also
  contains the adjacent odd indices. In other words the arm has
  the upper set topology of the fence $0<1>2<3>\cdots$.
* If $p\in V$, the set $A\setminus V$ is small.

## Proof

The small sets form an ideal. For a finite set take $C=A$.
For a union of two small sets intersect their large witnesses.
This stays large by the filter property, and its $r$-neighbourhood
lies in both of the original $r$-neighbourhoods. Heredity is immediate.
Together with the upper set condition this gives the topology axioms.

The ideal is also closed under fixed finite thickenings. Indeed
$(N_s B)\cap N_r C\subseteq N_s(B\cap N_{r+s}C)$, a finite set
since each finite-radius ball is finite. Hence one can avoid any
small set by an open neighbourhood of $p$. Take $p$ and all points
whose principal upper sets miss the given set. The omitted points
lie within distance one of that set. $\blacksquare$
