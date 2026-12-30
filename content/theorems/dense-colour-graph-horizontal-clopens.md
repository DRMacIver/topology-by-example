---
name: Clopen subsets of graphs with connected colour space
kind: general
concerns: {properties: [connected, countably-many-clopen-sets, baire, p-space, second-countable]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.clopen_iff
---
## Statement

Let $D$ be a [Baire](../properties/baire.md)
[P-space](../properties/p-space.md) and $Y$ a
[connected](../properties/connected.md),
[regular](../properties/regular.md) and
[second-countable](../properties/second-countable.md) space. Let
$X=\{(d,f(d)):d\in D\}\subseteq D\times Y$ be the graph of a function
$f:D\to Y$ with every fibre $f^{-1}(y)$ dense in $D$. Its clopen subsets are exactly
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
Since every $y\in Y$ is a value of $f$ on $U$, that clopen set contains
$K$ and misses $L$, contradicting connectedness.

Thus $p(A)$ is open, and the same applies to $p(X\setminus A)$.
Since $p$ is bijective, $p(A)$ is clopen and $A=p^{-1}(p(A))$.
The converse is continuity of $p$. $\blacksquare$
