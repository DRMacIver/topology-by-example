---
name: 'Open products inside open sets of semitopological groups'
kind: general
concerns:
  properties: [regular, cech-complete, countably-pracompact, admits-topological-group-structure]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.ClusterCovers.rectangle
---
## Statement

Let $G$ be a group with a [regular](../properties/regular.md) topology
and separately continuous multiplication. Suppose $G$ has a dense
set $D$ and neighbourhoods $U_n(x)$ satisfying the
[cluster point hypothesis](cluster-covers-and-neighbourhood-assignments.md).
Then each nonempty open $A$ contains $VW$ for some open neighbourhood
$V$ of $1$ and some nonempty open $W\subseteq A$.

## Proof

Suppose the conclusion fails for $A$. Choose nonempty open $B,C$
with $\overline B\subseteq A$ and $\overline C\subseteq B$.
For any open $V\ni1$ and nonempty open $W\subseteq C$ there are
$a\in D\cap V$ and $b\in D\cap W$ with $ab\notin\overline B$.
Indeed there is a pair with product outside $A$. Keeping the second
coordinate fixed, move the first into $D\cap V$ while avoiding
$\overline B$, then do the same with the second coordinate.
Separate continuity permits both choices.

Starting with $W_0=C$, choose such $a_n,b_n$ for $W_n$ and an open
neighbourhood $V_n$ of $1$ inside
$$
\bigcap_{i\le n}U_i(1)\ \cap\
\bigcap_{i<n}\{g:g b_i\in C\}.
$$
This is possible since each earlier $b_i$ belongs to $C$.
Choose an open neighbourhood $W_{n+1}$ of $b_n$ inside
$W_n\cap U_n(b_n)$ on which $a_nW_{n+1}$ misses $\overline B$.

The two sequences have cluster points $x$ and $y$, respectively,
by the hypothesis on $D$. For each $n$ we have $a_m b_n\in C$ for
$m>n$, hence $x b_n\in\overline C$. Letting $n$ vary gives
$xy\in\overline C\subseteq B$. On the other hand $a_n b_m\notin B$
for $m>n$, hence $a_n y\notin B$ for each $n$ and $xy\notin B$.
Both passages use separate continuity, giving a contradiction.
$\blacksquare$
