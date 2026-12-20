---
value: true
status: lean
lean: TopologyByExample.ScottPowerChain.generated
---
Suppose $U\subseteq X$ has open inverse image under every continuous
map from a compact Hausdorff space.

*The lower trace is open.* If $A\in U\cap K$ and $A\subseteq B\in K$,
the constant sequence at $B$ converges to $A$. Mapping the points
$1/n$, $n\ge1$, to $B$ and their limit $0$ to $A$ gives a continuous
map from a compact Hausdorff space. Its inverse image of $U$ must be
a neighbourhood of $0$, giving $B\in U$.

Give $\{0,1\}$ the discrete topology and map the compact Hausdorff
cube $\{0,1\}^I$ to $K$ by taking the set of coordinates with value $1$.
This map is continuous since a basic open set in $K$ imposes finitely
many positive coordinate conditions. Its composite with the inclusion
in $X$ pulls $U$ back to an open subset of the cube.
For $A\in U\cap K$, this open set contains the characteristic function
of $A$ and hence every function agreeing with it on some fixed finite
set $F\subseteq I$. In particular $A\cap F\in U$. By the first paragraph,
the basic neighbourhood of $A$ consisting of all supersets of $A\cap F$
lies in $U\cap K$.

*The upper trace and the two pieces together.* Each point of $T$ has
a countable neighbourhood base of rays. If $U\cap T$ were not open in
$T$, a sequence outside this trace in $T$ would converge to a point
of the trace, contradicting the test with a convergent sequence and
its limit. Finally, a constant sequence at any point of $T$ converges
to every point of $K$. The same test gives $T\subseteq U$ whenever
$U$ meets $K$. Thus $U$ is open. $\blacksquare$
