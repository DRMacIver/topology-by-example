---
name: A discrete sequence forcing infinite covering dimension
kind: general
concerns: {properties: [finite-dimensional, dim-at-most-one, countably-metacompact]}
status: lean
lean: TopologyByExample.Independence.InseparableSequence.not_finiteDimensional
---
## Statement

Let $(D_n)_{n<\omega}$ be pairwise disjoint subsets of $X$ whose
every subunion is closed. Suppose that for every choice of open
$U_n\supseteq D_n$ the intersection $\bigcap_n U_n$ is nonempty.
Then $X$ is not [finite-dimensional](../properties/finite-dimensional.md).

## Proof

Fix $m\ge2$. For $i<m$ put
$V_i=X\setminus\bigcup_{j<m,\,j\ne i}D_j$. These open sets cover $X$.
Each $D_i$ with $i<m$ can only be covered by $V_i$. Thus any open
shrinking covering $X$ gives open supersets of the first $m$ sets
$D_i$. Taking $X$ for all later supersets shows that the whole
shrinking has nonempty intersection. Hence some point lies in $m$
members for arbitrarily large $m$. $\blacksquare$
