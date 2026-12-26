---
name: 'Discrete pieces of a space of finite words'
kind: general
concerns:
  operators: [short-words]
  properties: [countable-dimensional]
status: lean
lean: TopologyByExample.ShortWord.countableDimensional
---
## Statement

If $X$ is a countable union of discrete subspaces, the
[space of finite words](../operators/short-words.md) $W(X)$ is
[countable-dimensional](../properties/countable-dimensional.md).

## Proof

Give each letter the index of the first piece containing it. Group
words by the finite list of their indices. Each group lies in a fixed
finite power of $X$ and is a subspace of a product of finitely many
discrete spaces, so is discrete. These countably many groups are
therefore zero-dimensional and cover $W(X)$. $\blacksquare$
