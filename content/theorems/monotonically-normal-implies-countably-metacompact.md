---
name: Monotonically normal spaces are countably metacompact
kind: implication
hypotheses: [monotonically-normal]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.MonotonicallyNormalSpace.countablyMetacompact
references:
  - {source: handbook-set-theoretic-topology, locator: "M. E. Rudin, Dowker spaces, Chapter 17, Theorem 2.3, pp. 766–767"}
---
## Statement

Every [monotonically normal](../properties/monotonically-normal.md) space
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

For a nonempty countable open cover enumerate its members as
$U_0,U_1,\ldots$, allowing repetitions. Take a
[closed shrinking](monotonically-normal-closed-shrinking.md)
$C_n\subseteq U_0\cup\cdots\cup U_n$ covering the space.
The open sets
$$
U_n\setminus\bigcup_{j<n}C_j
$$
still cover, since a point remains in the first member containing
it. Each point belongs to some $C_j$, so occurs only in sets
indexed by $n\le j$. The empty cover is already point finite.
$\blacksquare$
