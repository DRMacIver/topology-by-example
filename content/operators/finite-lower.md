---
name: Finite lower Vietoris hyperspace
arity: 1
lean: TopologyByExample.FiniteLower {arg1}
notation: '\mathcal{F}_{-}({arg1})'
phrase: the finite lower Vietoris hyperspace of {arg1}
---
## Definition

Write $\mathcal F_-(X)$ for the set of nonempty finite subsets of $X$.
For $U\subseteq X$ put
$$H(U)=\{A\in\mathcal F_-(X):A\cap U\ne\varnothing\}.$$
The **lower Vietoris topology** has the sets $H(U)$ for open $U$ as a
subbasis. Every open set is upward closed under inclusion, since
enlarging $A$ preserves membership in each $H(U)$.

## Notes

The [singleton map](../theorems/finite-lower-frechet-urysohn.md) embeds
$X$ in $\mathcal F_-(X)$. Binary union is continuous, a fact behind both
[coherence](../theorems/finite-lower-coherent.md) and the behaviour of
[ultrafilter limits](../theorems/finite-lower-directed-limits.md).
