---
name: "P-space, Core-compact implies Locally connected"
kind: implication
hypotheses: [p-space, core-compact]
conclusion: locally-connected
status: lean
lean: TopologyByExample.CoreCompactPSpace.locallyConnectedSpace
---
## Statement

Every [core-compact](../properties/core-compact.md) [P-space](../properties/p-space.md) is [locally connected](../properties/locally-connected.md).

## Proof

Let $X$ be a core-compact P-space and $U \subseteq X$ an open set. We show that $U$ is a union
of connected open sets.

Call a set $C \subseteq U$ *clopen in $U$* if $C$ and $U \setminus C$ are both open. The
complement in $U$ of such a set is another one, and so is the intersection of countably many
of them, because $X$ is a P-space. Call two points of $U$ equivalent if every set that is
clopen in $U$ contains both of them or neither. If $y$ and $z$ are not equivalent, then there
is a set clopen in $U$ that contains $y$ and not $z$.

*If $W$ is open and $W \ll U$, then only finitely many equivalence classes meet $W$.* Here
$W \ll U$ means that every open cover of $U$ has a finite subfamily covering $W$. Suppose
that $y_0, y_1, \dots$ are points of $W$ in distinct classes. For each $i$, intersecting
countably many sets gives a set $D_i$ that is clopen in $U$ and contains $y_i$ but no $y_j$
with $j \ne i$. Put $E_i = D_i \setminus \bigcup_{k < i} D_k$. The sets $E_i$ are clopen in
$U$ and pairwise disjoint, and $y_i \in E_i$. The set $U \setminus \bigcup_i E_i$ is open, as a
countable intersection of open sets. Together with the sets $E_i$ it forms an open cover of
$U$ in which $E_i$ is the only member containing $y_i$. So no finite subfamily covers $W$, a
contradiction.

*Each equivalence class $C$ is open.* Let $x \in C$, and by core-compactness choose an open
$W \ll U$ with $x \in W$. Let $C_1, \dots, C_r$ be the classes other than $C$ that meet $W$.
For each $i$ there is a set $S_i$, clopen in $U$, that contains $x$ and misses some point of
$C_i$; by the definition of the classes it then misses all of $C_i$. The open set
$W \cap S_1 \cap \dots \cap S_r$ contains $x$ and is contained in $C$.

*Each class $C$ is connected.* Suppose that $C$ is the union of two disjoint nonempty sets $A$
and $B$ that are open in $C$. They are open in $X$, since $C$ is. The set $U \setminus A$ is the
union of $B$ and the other classes, so it is open too. So $A$ is clopen in $U$, and it contains a
point of $C$ and misses another, contradicting the definition of the classes.

So $U$ is the union of its equivalence classes, which are connected and open. $\blacksquare$
