---
property: strongly-2-homogeneous
value: true
when: [additive]
status: lean
lean: TopologyByExample.JonesGraph.Example.strongly_two
lean_proof: 'TopologyByExample.JonesGraph.Example.strongly_two h_additive'
---
Use first coordinates to denote points. Since the graph is a
[subgroup](admits-topological-group-structure.md), translations and
negation act by homeomorphisms. Apply these separately to the two
ordered pairs to put them in the form $(0,x)$ and $(0,y)$ with
$x,y>0$.

Choose a rational $r>1+y/x$ and put $s=y/(r-1)$. Then $0<s<x$.
The [change of scale](../results/stretch.md) with parameters $r,s$
fixes $0$ and sends $x$ to $x+rs-s=x+y$. Interchanging $x,y$ gives
a change of scale fixing $0$ and sending $y$ to $y+x$.
Compose the first with the inverse of the second and undo the
normalizations. $\blacksquare$
