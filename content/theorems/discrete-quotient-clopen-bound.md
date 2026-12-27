---
name: 'The clopen algebra of a discrete quotient'
kind: general
concerns:
  properties: [countably-many-clopen-sets, discrete]
status: lean
lean: TopologyByExample.Cardinals.two_pow_le_clopenCount
---
## Statement

If $X$ maps continuously onto a [discrete](../properties/discrete.md)
space $D$, then
$$2^{|D|}\leq\operatorname{clop}(X),$$
where $\operatorname{clop}(X)$ is the number of clopen sets of $X$
with a minimum of $\aleph_0$.

## Proof

Every subset of $D$ is clopen. Its inverse image is clopen in $X$,
and distinct subsets have distinct inverse images by surjectivity. $\blacksquare$
