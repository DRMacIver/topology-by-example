---
name: Disjoint connected subsets of a biconnected space
kind: general
concerns: {properties: [biconnected, connected]}
status: lean
lean: TopologyByExample.BiconnectedSpace.subsingleton_or_subsingleton
references:
  - {source: pi-base, locator: "P000044, equivalent description and proof reference"}
---
## Statement

If $P$ and $Q$ are disjoint connected subsets of a [biconnected](../properties/biconnected.md)
space $X$, then at least one of them has at most one point.

## Proof

Call two sets *separated* if neither meets the closure of the other. A
disconnected set splits into two nonempty separated sets, and any connected
subset of their union lies wholly on one side because both sides are open and
closed in their union.

If $P$ is empty, it already has at most one point. Suppose now that $P$ is
nonempty. Take $x \in P$ and let $T$ be the connected component of $x$ in
$X \setminus Q$. Since $P$ is connected and contained in $X \setminus Q$, we
have $P \subseteq T$ and $Q \subseteq X \setminus T$.

We show that $X \setminus T$ is connected. Suppose for contradiction that
$X \setminus T$ splits into nonempty separated sets $A$ and $B$. Because $Q$ is
connected and contained in $A \cup B$, we may name the sides so that
$Q \subseteq A$. Then $T \cup B$ is connected: if it split into nonempty
separated sets $C$ and $D$, naming them so that $T \subseteq C$ would give
$D \subseteq B$, so $D$ would be separated from $A$ as well as from $C$. Hence
$\overline{D} \cap (A \cup C) = \emptyset$ and
$D \cap \overline{A \cup C} = D \cap (\overline{A} \cup \overline{C}) = \emptyset$,
so $D$ and $A \cup C$ would separate $X$, contradicting the connectedness of
$X$. Because $B$ is nonempty, disjoint from $T$, and contained in
$X \setminus A \subseteq X \setminus Q$, the connected set $T \cup B$ lies in
$X \setminus Q$ and strictly contains the component $T$, a contradiction.

Thus $T$ and $X \setminus T$ are disjoint connected subsets covering $X$. Since
$X$ is biconnected, one of $T$ and $X \setminus T$ has at most one point, and
since $P \subseteq T$ and $Q \subseteq X \setminus T$, the corresponding set
among $P$ and $Q$ also has at most one point. $\blacksquare$
