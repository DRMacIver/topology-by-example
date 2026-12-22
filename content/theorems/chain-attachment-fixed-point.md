---
name: Finite chain attachments preserve the fixed-point property
kind: general
concerns: {properties: [fixed-point-property]}
status: lean
lean: TopologyByExample.ChainAttachment.fixed_iff
---
## Statement

Make the [chain attachments](artinian-chain-attachments.md) to a
space $X$, using the description by open sets. Here $X$ may be any
space and there may be any number of marks. The resulting space $Y$
has the [fixed-point property](../properties/fixed-point-property.md)
if and only if $X$ does.

## Proof

Write $r:Y\to X$ for the retraction sending each chain to its mark.
A fixed-point-free self-map of $X$ composed with $r$ gives a
fixed-point-free self-map of $Y$.

Conversely, suppose $X$ has the fixed-point property. For a continuous
$f:Y\to Y$ choose $x\in X$ with $r(f(x))=x$. Unless $f(x)=x$, we
have $x=a_i$ and $f(x)$ is on the $i$th chain. Write $q_j=q_{i,j}$.
As $q_m\le x$, we have $f(q_m)\le f(x)$, so $f(q_m)$ is on this
same chain.

If $f(q_m)\le q_m$, the iterates of $q_m$ form a decreasing sequence
in the finite initial segment through $q_m$. Otherwise they form an
increasing sequence and, after the first step, lie in the final
segment strictly above $q_m$, since no point of this segment
specialises to an old point. In either case the sequence stabilises
at a fixed point.
