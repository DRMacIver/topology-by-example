---
name: The ends have the same continuous real images
order: 2
status: lean
lean: TopologyByExample.LayeredMoore.equal_poles
---
## Statement

Every continuous real-valued function on the
[layered Moore space](../index.md) takes equal values at the two ends.

## Proof

For a continuous $f$ and a rational $q$, apply
[separation across consecutive levels](countable-labels.md)
to $\{f<q\}$ and $\{f>q\}$ in both orders. Taking the countable
union of the exceptional sets over $q$ and $n$ leaves some label
$x$ for which $f(v(n,x))=f(v(n+1,x))$ for every $n$. These vertices
therefore all have the same image. As $n$ tends to either end of
$\mathbb Z$, the vertices tend to the corresponding end of the
space, which must have that same image. $\blacksquare$
