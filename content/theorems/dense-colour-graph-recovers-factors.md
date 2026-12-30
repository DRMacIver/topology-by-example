---
name: Recovering both factors from the topology of a graph
kind: general
concerns: {properties: [zero-dimensional, connected, regular, second-countable, baire, p-space]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.recover
---
## Statement

Suppose $D,D'$ are zero-dimensional Baire P-spaces and $Y,Y'$
are connected, second-countable regular $T_0$ spaces. Let $X,X'$
be nonempty graphs of functions $D\to Y$ and $D'\to Y'$ with
all fibres dense in their respective domains. If $X$ and $X'$
are homeomorphic, so are $D$ and $D'$, and so are $Y$ and $Y'$.

## Proof

Let $e:X\to X'$ be a homeomorphism. The horizontal projections
identify both graphs bijectively with their bases. Under these
identifications $e$ becomes a bijection $H:D\to D'$ preserving
clopen sets in both directions by the [description of graph
clopens](dense-colour-graph-horizontal-clopens.md).
Since both bases are zero-dimensional, $H$ is a homeomorphism.

The vertical coordinate of $e$ [factors locally](dense-colour-graph-local-factor.md).
There are a nonempty open $U\subseteq D$ and a continuous
$F:Y\to Y'$ such that
$$
e(d,y)=(H(d),F(y)) \qquad(d\in U,\ (d,y)\in X).
$$
Apply the same argument to $e^{-1}$ inside $H(U)$, obtaining
a nonempty open $V\subseteq H(U)$ and a continuous $G:Y'\to Y$.
Every colour of $Y$ occurs above $H^{-1}(V)$, so $G\circ F$ is
the identity on $Y$. Similarly, every colour of $Y'$ occurs
above $V$, so $F\circ G$ is the identity on $Y'$. $\blacksquare$
