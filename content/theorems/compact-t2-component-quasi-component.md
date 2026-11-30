---
name: In a compact Hausdorff space the component of a point is the intersection of the clopen sets containing it
kind: general
status: lean
lean: connectedComponent_eq_iInter_isClopen
concerns:
  properties: [compact, connected, totally-disconnected, totally-separated]
references:
  - {source: willard, locator: "29D", note: "in a compact Hausdorff space quasi-components are components"}
---
## Statement

Let $X$ be a compact Hausdorff space and $x \in X$. Then the component of $x$ (the
union of the [connected](../properties/connected.md) subsets of $X$ containing
$x$) is the intersection $Q$ of the subsets of $X$ that are both open and closed and
contain $x$.

## Proof

Let $C$ be the component of $x$. It is connected, so it lies in every open and
closed set that contains $x$, by the theorem that
[a preconnected set meeting a clopen set lies in it](preconnected-subset-clopen.md).
So $C \subseteq Q$.

For the converse it suffices to show that $Q$ is connected, since it contains $x$.
Suppose that $Q = A \cup B$ with $A$ and $B$ disjoint and open in $Q$, hence also
closed in $Q$, and $x \in A$; we show that $B$ is empty. The set $Q$ is closed, so
$A$ and $B$ are closed in $X$. The space $X$ is
[normal](compact-t2-implies-normal.md), so there are disjoint open sets
$U \supseteq A$ and $V \supseteq B$. The complements of the open and closed sets
containing $x$ are open sets covering $X \setminus (U \cup V)$, since their union
is $X \setminus Q$. This set is closed in the compact space $X$, so finitely many
of them cover it, and the intersection $D$ of the corresponding open and closed
sets ($D = X$ if none is needed) is open and closed, contains $x$ and lies in
$U \cup V$. The set $D \cap U = D \setminus V$ is open, and closed as the
intersection of $D$ with the closed set $X \setminus V$. It contains $x$, so
$Q \subseteq D \cap U$, and $B \subseteq Q \cap V = \emptyset$. $\blacksquare$

In a [totally disconnected](../properties/totally-disconnected.md) compact Hausdorff space the component of $x$ is $\{x\}$, so $Q = \{x\}$ for every $x$, and the space is [totally separated](../properties/totally-separated.md).
