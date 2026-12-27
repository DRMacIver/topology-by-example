---
name: 'Strong hereditary final covering'
order: 4
status: lean
lean: TopologyByExample.DiamondRows.CoversPatterns.strong
---
## Statement

The [row space](../index.md) is strongly $\mathrm{HFC}_w$.
More precisely, take an uncountable disjoint family $\mathcal F$ of
$m$-tuples as in the [simultaneous pattern theorem](patterns.md).
For each index $i$ in an uncountable set let $A_i\subseteq X_C$
be finite, with the $A_i$ pairwise disjoint. Assign a word
$w_{i,y}\in 2^m$ to each $y\in A_i$. There exists $s\in\mathcal F$
such that, for uncountably many $i$, every $y\in A_i$ satisfies
$y[s]=w_{i,y}$.

## Proof

Take $\mathcal G$ and $E$ from the theorem. The indices whose domains
$A_i$ meet $E$ form a countable set by disjointness. For each remaining
index some tuple in $\mathcal G$ realises all the requested words.
Since $\mathcal G$ is countable, one tuple works uncountably often.
The [cardinality](../values/cardinality-aleph-one.md) of the row
space is $\aleph_1$. $\blacksquare$
