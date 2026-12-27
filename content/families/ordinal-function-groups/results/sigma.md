---
name: 'The exact threshold for $\Sigma$-product embeddings'
order: 10
status: lean
lean: TopologyByExample.OrdinalFunction.sigma_iff
---
## Statement

$H_\alpha(G)$ embeds in a
[$\Sigma$-product](../../../theorems/sigma-product-local-intersections.md)
of first countable spaces if and only if $\alpha\le 1$.

## Proof

*Domains of size at most $\aleph_1$ give embeddings.* Retain the
value $f(\kappa)$ at the last coordinate and put $f(x)-f(\kappa)$
at every other coordinate. This map into $G^K$ is continuous.
The original function is recovered continuously on the image by
adding the last coordinate on the right at every earlier point.

Each neighbourhood of $\kappa$ has countable complement when
$\alpha\le 1$, since its complement lies in a bounded initial
segment of $[0,\kappa)$. Take a countable local base at $f(\kappa)$.
Outside the union of the complements of its inverse images,
$f(x)=f(\kappa)$. The image therefore lies in the $\Sigma$-product
at zero, and $G$ is first countable.

*An embedding forces $\alpha\le 1$.* For $\alpha>1$ the group
contains zero and all the [interval indicators](steps.md)
obstructing an embedding. $\blacksquare$
