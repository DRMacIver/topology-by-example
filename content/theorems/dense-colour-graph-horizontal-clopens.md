---
name: Clopen subsets of graphs with connected colour space
kind: general
concerns: {properties: [connected, countably-many-clopen-sets, baire, p-space, second-countable]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.clopen_iff
---
## Statement

Let $D$ be a Baire P-space and $Y$ connected, regular and
second countable. Let $X$ be the graph of a function $D\to Y$
with every fibre dense in $D$. Its clopen subsets are exactly
the inverse images of clopen sets of $D$ under the first
projection $p$.

## Proof

Suppose $A$ is clopen. Around any $(d,y)\in A$ take an open
rectangle $H\times K$ with trace in $A$. In fact every graph
point over $H$ belongs to $A$. Otherwise choose a second open
rectangle $J\times L$ with nonempty trace in the complement and
$J\subseteq H$.

On some nonempty open $U\subseteq J$, membership in $A$ is
[decided by a clopen subset of $Y$](dense-colour-graph-local-clopen.md).
Since every colour occurs above $U$, that clopen set contains
$K$ and misses $L$, contradicting connectedness.

Thus $p(A)$ is open, and the same applies to $p(X\setminus A)$.
Since $p$ is bijective, $p(A)$ is clopen and $A=p^{-1}(p(A))$.
The converse is continuity of $p$. $\blacksquare$
