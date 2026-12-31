---
name: 'A fixed-point-free map collapsing all close pairs'
kind: general
concerns:
  properties: [compact, connected, metrizable, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.disconnected_witness
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space that
is empty or disconnected. There are $\delta>0$ and a self-map
$f:X\to X$ without fixed points such that
$$
d(x,y)<\delta\ \Longrightarrow\ f(x)=f(y).
$$

## Proof

On the empty space take the identity map. Otherwise choose a
partition into nonempty clopen sets $A,B$ and take $a\in A$ and
$b\in B$. Send $A$ to $b$ and $B$ to $a$. The distance between
$A$ and $B$ is positive since they are disjoint compact sets.
Taking it as $\delta$ gives the assertion. $\blacksquare$
