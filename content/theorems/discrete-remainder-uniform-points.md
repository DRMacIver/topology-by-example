---
name: Homeomorphisms of discrete remainders preserve uniformity
kind: general
concerns:
  operators: [discrete-remainder]
status: lean
lean: TopologyByExample.DiscreteRemainder.uniform_homeomorph_iff
---
## Statement

Let $X$ and $Y$ be infinite sets and $h:X^*\to Y^*$ a homeomorphism
of [discrete remainders](../operators/discrete-remainder.md).
A free ultrafilter on a set is *uniform* if every member has the size
of the underlying set. For $p\in X^*$, the ultrafilter $h(p)$ is
uniform if and only if $p$ is uniform.

## Proof

Write $m(q)=\min\{|A|:A\in q\}$. The
[Katowice theorem](katowice-cardinality.md) gives $|X|=|Y|$.

*Uniformity passes to the image.* Since $h$ is a local homeomorphism,
[it preserves the minimum](discrete-remainder-local-invariance.md).
If $p$ is uniform then $m(h(p))=m(p)=|X|=|Y|$, so $h(p)$ is uniform.

*Uniformity passes to the preimage.* Apply the same argument to the
inverse homeomorphism. $\blacksquare$
