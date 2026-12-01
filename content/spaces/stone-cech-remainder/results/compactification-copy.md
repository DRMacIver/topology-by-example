---
name: A closed copy of the compactification
status: lean
lean: TopologyByExample.StoneCechRemainder.isClosedEmbedding_betaEmbedding
---
## Statement

The remainder $\mathbb N^*$ contains a closed copy of $\beta\mathbb N$.

## Proof

Partition $\mathbb N$ into infinite pairing columns $C_n$, and choose a free ultrafilter $p_n$ containing $C_n$. The map $n\mapsto p_n$ extends continuously to $g:\beta\mathbb N\to\mathbb N^*$, since the remainder is compact Hausdorff.

Let $q:\mathbb N\to\mathbb N$ send every member of $C_n$ to $n$. Its map on ultrafilters is continuous: the inverse image of a basic set indexed by $A$ is the basic set indexed by $q^{-1}(A)$. It sends $p_n$ to the principal ultrafilter at $n$. Composing it with the inclusion and $g$ therefore gives the identity on the dense principal ultrafilters, hence on all of $\beta\mathbb N$. Thus $g$ is injective. A continuous injection from a compact space into a Hausdorff space is a closed embedding. $\blacksquare$
