---
value: true
status: lean
lean: TopologyByExample.LongCircle.weakContractible
---
Let $q:L\to M^*$ send $0$ to $\infty$ and fix the other points of
the [long ray](../long-ray/index.md). This is a continuous bijection,
since each [basic neighbourhood](index.md) of $\infty$ contains a
short initial segment of $M$.

Its inverse preserves convergent sequences. Indeed the inverse images
of the terms and the limit all lie in a single closed interval $[0,b]$,
since [countable sets are bounded](../long-ray/results/countable-sets-bounded.md).
On that compact interval $q$ is a homeomorphism onto its image.

Thus for any continuous map $f:S^n\to M^*$ the map $q^{-1}\circ f$
is continuous, since $S^n$ is first countable. It is nullhomotopic
because the [long ray is weakly contractible](../long-ray/weakly-contractible.md).
Composing the homotopy with $q$ contracts $f$. $\blacksquare$

In particular the long circle is
[simply connected](../../theorems/weakly-contractible-implies-simply-connected.md)
and [acyclic](../../theorems/weakly-contractible-implies-acyclic.md).
