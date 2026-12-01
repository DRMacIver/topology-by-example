---
name: A Cauchy enumeration escaping every point
status: lean
lean: TopologyByExample.BookIllustrations.compressed_sequence
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 8, p. 152'}
---
## Statement

For the compatible metric
$$\delta(x,y)=\left|\frac{x}{1+|x|}-\frac{y}{1+|y|}\right|$$
on $\mathbb R$, one has $\delta(x,y)\leq|x-y|$. The sequence
$0,1,2,\dots$ is Cauchy for $\delta$, but has no cluster point in
$\mathbb R$.

## Proof

For $x,y\geq0$, the distance is
$|x-y|/((1+x)(1+y))\leq|x-y|$; reflecting both points gives the same
bound when both are nonpositive. For points on opposite sides of zero,
compression decreases their respective distances to zero, hence also their
distance from each other.

The compression map $f(x)=x/(1+|x|)$ sends $n$ to $1-1/(n+1)$, which tends
to one. It is an isometry for $\delta$, so the enumeration is Cauchy.
A cluster point of a Cauchy sequence would be its limit. Such a limit $x$
would satisfy $f(x)=1$, impossible because $f(\mathbb R)=(-1,1)$.
$\blacksquare$
