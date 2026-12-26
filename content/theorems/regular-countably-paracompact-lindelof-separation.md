---
name: Separating a closed Lindelöf set in a regular countably paracompact space
kind: general
status: lean
lean: TopologyByExample.separatedNhds_of_closed_lindelof
---
## Statement

Let $A$ and $B$ be disjoint closed subsets of a
[regular](../properties/regular.md)
[countably paracompact](../properties/countably-paracompact.md) space $X$.
If $A$ is [Lindelöf](../properties/lindelof.md), then $A$ and $B$ have
disjoint open neighbourhoods.

## Proof

By regularity each point of $A$ has an open neighbourhood whose closure
misses $B$. Countably many of these neighbourhoods cover $A$. Adjoin
$X\setminus A$ and take a locally finite open refinement of the resulting
countable cover of $X$.

Keep all members of the refinement whose closures miss $B$. Every
point of $A$ still lies in some member, since a set containing such
a point is not contained in $X\setminus A$ and so lies in one of the chosen
neighbourhoods. The union of the retained members is
therefore an open neighbourhood of $A$. Their closures form a locally
finite family of closed sets, so their union is closed. Its complement
is the required open neighbourhood of $B$. $\blacksquare$
