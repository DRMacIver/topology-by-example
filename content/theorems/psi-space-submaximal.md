---
name: 'All $\Psi$-spaces are submaximal'
kind: general
concerns:
  properties: [submaximal]
status: lean
lean: TopologyByExample.PsiSpace.submaximal
---
## Statement

Let $\mathcal A$ be any family of subsets of $\mathbb N$. Give
$\mathbb N\sqcup\mathcal A$ the topology in which natural numbers are
isolated and a basic neighbourhood of $A\in\mathcal A$ consists of the
point $A$ together with all but finitely many elements of $A$.
The resulting $\Psi$-space is [submaximal](../properties/submaximal.md).

## Proof

A dense set must contain every natural number. At each added point it
contains, the set therefore includes a basic neighbourhood. Hence it
is open. $\blacksquare$
