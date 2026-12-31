---
name: A Sierpiński join is hereditarily connected iff both summands are
kind: transfer
operator: sierpinski-join
rule: iff-all
property: hereditarily-connected
status: lean
lean: TopologyByExample.SierpinskiJoin.hereditarilyConnectedSpace_iff
---
## Statement

$X \triangleleft Y$ is [hereditarily connected](../properties/hereditarily-connected.md) if and only if both $X$ and $Y$ are hereditarily connected.

## Proof

*If $X$ and $Y$ are hereditarily connected.* In any hereditarily connected space, the open sets are totally ordered by inclusion: if $U$ and $V$ were incomparable open sets, picking $x \in U \setminus V$ and $y \in V \setminus U$ would disconnect the subspace $\{x, y\}$. Thus the open sets of $X$ and those of $Y$ each form chains under inclusion. An open set of $X \triangleleft Y$ that avoids $X$ is open in $Y$, while one meeting $X$ has the form $U \cup Y$ with $U$ nonempty open in $X$ and hence contains every open subset of $Y$. Thus the open sets of $X \triangleleft Y$ form a chain, so every subspace $S \subseteq X \triangleleft Y$ has totally ordered open sets and cannot decompose into two nonempty disjoint open subsets.

*If $X \triangleleft Y$ is hereditarily connected.* Every subset of the subspace $X$ or $Y$ is a subset of $X \triangleleft Y$, hence preconnected. $\blacksquare$
