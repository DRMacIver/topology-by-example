---
name: A linearly ordered space without a greatest element is not compact
kind: general
status: lean
lean: TopologyByExample.not_compactSpace_of_noMaxOrder
concerns:
  properties: [compact, linearly-orderable]
---
## Statement

Let $X$ be a nonempty set with a linear order $<$ that has no greatest element, and give $X$ the
order topology. Then $X$ is not [compact](../properties/compact.md).

## Proof

The open rays $\{s : s < a\}$, $a \in X$, cover $X$, since every $x \in X$ lies below some $a$. The
union of finitely many of them is the ray below the largest $a$ involved (or empty, if there are
none), which misses that $a$ (or any point of the nonempty space $X$). So the cover has no finite
subcover. $\blacksquare$
