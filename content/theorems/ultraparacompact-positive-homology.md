---
name: 'Positive homology of ultraparacompact spaces vanishes'
kind: general
concerns:
  properties: [ultraparacompact, trivial-first-homology, torsion-free-homology]
status: lean
lean: TopologyByExample.UltraparacompactSpace.positiveHomology
---
## Statement

For every [ultraparacompact](../properties/ultraparacompact.md) space $X$ and every
commutative ring $R$, we have $H_n(X;R)=0$ for all $n\ge1$.

## Proof

The [homotopy equivalence](ultraparacompact-component-equivalence.md)
with the totally disconnected component space induces isomorphisms in
singular homology. In the component space all singular simplices are
constant, so [positive homology vanishes](totally-path-disconnected-implies-trivial-first-homology.md). $\blacksquare$
