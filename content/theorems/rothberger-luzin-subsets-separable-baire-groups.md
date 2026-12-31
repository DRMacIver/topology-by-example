---
name: Luzin subsets of separable Baire groups are hereditarily Rothberger
kind: general
concerns:
  properties: [rothberger, separable, baire, admits-topological-group-structure]
status: lean
lean: TopologyByExample.LuzinBoolean.rothberger_of_luzin
references:
  - {source: just-miller-scheepers-szeptycki-1995, locator: "Theorem 2.7", note: "The classical case of Lusin sets of reals."}
---
## Statement

Let $L$ be a Luzin subset of a [separable](../properties/separable.md)
[Baire](../properties/baire.md)
[topological group](../properties/admits-topological-group-structure.md) $K$,
meaning that $L$ is uncountable and meets each meagre subset of $K$
in at most countably many points. Every space embedded in $K$ with image
in $L$ is [Rothberger](../properties/rothberger.md).

## Proof

For any nowhere dense $M$ in $K$, every subset of $L\cap M$ is countable.
One can allocate a separate cover to each point and choose a member
containing it, making arbitrary choices from any unused covers.
The [nowhere dense remainder criterion](rothberger-separable-baire-group-remainders.md)
therefore applies to $L$. Pulling the selections back along the embedding
proves the statement. $\blacksquare$
