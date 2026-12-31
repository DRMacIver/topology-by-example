---
name: Irreducible subsets detecting nonclosedness of sequentially closed sets
kind: general
concerns: {properties: [pseudoradial, hereditarily-lindelof, countable-fan-tightness, sequential]}
status: lean
lean: TopologyByExample.FanTightness.irreducible_subset
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) and
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Suppose $A\subseteq X$ is [sequentially closed](../properties/sequential.md) and
$x\in\overline A\setminus A$. Then some [irreducible](../glossary/irreducible-closed-set.md) $B\subseteq A$
has $x\in\overline B$.

## Proof

Consider the family of closed $F\subseteq X$ for which
$x\in\overline{A\cap F}$. It contains $X$. First take a decreasing
sequence $F_n$ in this family. Choose finite $D_n\subseteq A\cap F_n$
with $x\in\overline{\bigcup_n D_n}$. The closure of each singleton in
$A$ lies in $A$, by considering constant sequences. Hence no finite
subset of the union has $x$ in its closure. Enumerating the union
without repetitions gives a sequence with cluster point $x$, eventually
in each $F_n$.

Every open neighbourhood of $x$ contains
[a subsequential limit](pseudoradial-cluster-subsequence.md).
All these limits belong to $A\cap\bigcap_n F_n$. Thus $\bigcap_n F_n$
belongs to the family. For a nonempty chain, hereditary Lindelöfness
gives countably many complements covering the complement of its
intersection. Taking successive finite intersections of the corresponding
members of the chain reduces the assertion to the decreasing sequence
case.

Zorn's lemma gives a minimal $M$ in the family. Put $B=A\cap M$.
If closed sets $C$ and $D$ cover $B$, then one of $B\cap C$ and
$B\cap D$ has $x$ in its closure. Minimality gives $M\subseteq C$
or $M\subseteq D$, so $B$ is irreducible. $\blacksquare$
