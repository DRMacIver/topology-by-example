---
property: regular-gdelta-diagonal
when: [stabilising]
value: false
status: lean
lean: TopologyByExample.FiniteTests.Data.no_regular_diagonal
lean_proof: 'TopologyByExample.FiniteTests.Data.no_regular_diagonal D h_stabilising'
---
Let $O$ be an open neighbourhood of the diagonal. At each tip
$y_\alpha$ choose a neighbourhood $W_\alpha$ with square in $O$.
By [stabilisation](../results/stabilisation.md), any two
neighbourhoods of sufficiently late tips both meet the same
$W_{\alpha_n}$. Thus $\overline O$ contains the square of a tail.
Countably many such closures still contain the square of a tail
and cannot cut out the diagonal. $\blacksquare$
