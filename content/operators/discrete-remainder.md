---
name: Stone–Čech remainder of the underlying discrete set
arity: 1
lean: PaperOmegaStar.FreeUltrafilters {arg1}
notation: 'D({arg1})^*'
phrase: 'the space of free ultrafilters on the underlying set of {arg1}'
references:
- source: rodrigues-katowice
  locator: Introduction
---
## Definition

Give the underlying set of $X$ the discrete topology, obtaining $D(X)$. Its **Stone–Čech remainder** $D(X)^*$ is the space of free ultrafilters on that set. For each $A\subseteq X$, the ultrafilters containing $A$ form a basic clopen set.

## Notes

For infinite sets the homeomorphism type of the remainder determines the cardinality of the set. In particular, the [remainder of the natural numbers](../spaces/stone-cech-remainder/index.md) and the [remainder of discrete $\omega_1$](../spaces/omega-one-remainder/results/katowice.md) are not homeomorphic.
