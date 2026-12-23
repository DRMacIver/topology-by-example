---
name: Weak networks of rigid squares as closed images
kind: general
status: lean
lean: TopologyByExample.Cayley.Plan.glue_closed_surjection
concerns:
  spaces: [rigid-square]
---
## Statement

Let $K$ be the [rigid square](../spaces/rigid-square/index.md) and write $p(t)=(0,t)\in K$ for $t\in[0,1]$. Let $V$ and $E$ be sets. Give each $e\in E$ a source $s(e)\in V$, a target $t(e)\in V$ different from $s(e)$, and a height $h(e)\in(0,1]$, in such a way that every $v\in V$ is the source or target of infinitely many $e\in E$. Take a copy $K_e$ of $K$ for each $e\in E$, called an *edge*. For every $v\in V$ identify to one point, the *vertex* $v$, all points $p(h(e))$ of edges with $s(e)=v$ and all points $p(0)$ of edges with $t(e)=v$. Let $N$ be the resulting set with the weak topology: a subset of $N$ is open if its intersection with each edge is open in that copy of $K$.

The natural map $q:\bigsqcup_{e\in E}K_e\to N$ is a closed continuous surjection.

## Proof

The map $q$ is continuous by the definition of the weak topology. It is surjective because every vertex is an end of some edge.

Each edge $K_e$ maps injectively to $N$, since its two ends are different vertices. Let $A$ be a closed subset of the sum and $A_e=A\cap K_e$. A point of $q(A)$ in the edge $e$ that does not come from $A_e$ comes from a different edge, so it is one of the two ends of $e$. The intersection of $q(A)$ with the edge $e$ is therefore the union of the closed set $A_e$ and a set with at most two points. The rigid square is Hausdorff, so this union is closed in $K_e$. This holds for every edge, so $q(A)$ is closed in the weak topology. $\blacksquare$
