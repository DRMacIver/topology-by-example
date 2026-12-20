---
name: Few indistinguishability classes when T₀ fails
kind: general
concerns:
  properties: [toronto, t0]
status: lean
lean: TopologyByExample.WeaklyQuasiMinimal.few_classes
references:
  - {source: matthews-mcmaster-1994, locator: "pp. 8–9", note: "Weak and strong quasi-minimality"}
---
## Statement

Let $X$ fail [T₀](../properties/t0.md) and embed into every subspace
of size $|X|$. If $p:X\to I$ is a surjection taking equal values
exactly on points belonging to the same open sets, then $|I|<|X|$.

## Proof

Choose one point of each fibre of $p$. These points form a T₀
subspace of size $|I|$ since distinct representatives are
distinguished by an open set. If $|I|\ge |X|$, the representatives
would have cardinality $|X|$. Embedding $X$ into that T₀ space
would make $X$ itself T₀. $\blacksquare$
