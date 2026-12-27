---
name: 'Feeble compactness in products with a sequentially pseudocompact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.feebly-compact, ~arg2.sequentially-pseudocompact, result.feebly-compact]
exchange: true
status: lean
lean: TopologyByExample.FeeblyCompactSpace.prod_sequentiallyPseudocompact
---
## Statement

If $X$ is [feebly compact](../properties/feebly-compact.md)
and $Y$ is [sequentially pseudocompact](../properties/sequentially-pseudocompact.md),
then $X\times Y$ is feebly compact.
The same holds with the factors exchanged.

## Proof

Refine the given nonempty open sets to nonempty open rectangles
$U_n\times V_n$. Take a subsequence $(V_{n_k})$ eventually meeting
each neighbourhood of some $y$. By feeble compactness, choose $x$ each
of whose neighbourhoods meets $U_{n_k}$ for infinitely many $k$.
Then each basic neighbourhood of $(x,y)$ meets the corresponding
rectangles for infinitely many $k$. $\blacksquare$
