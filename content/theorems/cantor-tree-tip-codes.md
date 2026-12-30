---
name: Coding arbitrary sets of tips in a normal Cantor tree space
kind: general
concerns: {properties: [normal]}
status: lean
lean: TopologyByExample.PrefixLayers.prefix_codes
---
## Statement

Let $Q\subseteq 2^\omega$. Suppose the
[Cantor-tree Mrówka space](../spaces/mrowka-qset/index.md)
on $Q$ is normal. Every $A\subseteq Q$ admits a set
$P\subseteq 2^{<\omega}$ such that for each $q\in Q$ and all
sufficiently large $n$,
$$
q\upharpoonright n\in P\quad\Longleftrightarrow\quad q\in A.
$$

## Proof

Both $A$ and $Q\setminus A$ are closed as sets of tips. Take disjoint
open neighbourhoods of these two sets. Let $P$ consist of the finite
nodes in the first neighbourhood. A tip in $A$ has all sufficiently
long prefixes in $P$, while the remaining tips have all sufficiently
long prefixes in the second neighbourhood. $\blacksquare$
