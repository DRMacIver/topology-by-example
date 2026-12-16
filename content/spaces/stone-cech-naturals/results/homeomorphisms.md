---
name: Extending permutations
status: lean
lean: TopologyByExample.StoneCechNaturals.bijective_extend
order: 5
---
## Statement

Every homeomorphism of $\beta\mathbb N$ is the unique extension of a permutation of $\mathbb N$.

## Proof

A permutation $\sigma$ sends an ultrafilter $u$ to the ultrafilter consisting of those $A$ for which $\sigma^{-1}(A)\in u$. The inverse image of $\widehat A$ is $\widehat{\sigma^{-1}(A)}$, so the extension is continuous. Extending the inverse permutation gives its inverse.

The principal ultrafilters are isolated and dense, so they are precisely the isolated points. Every homeomorphism therefore restricts to a permutation of them. Two continuous maps to a Hausdorff space agreeing on this dense set agree everywhere. $\blacksquare$
