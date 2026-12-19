---
name: Menger and Rothberger selection on finite powers of a generated group
kind: general
concerns:
  properties: [admits-topological-group-structure, menger, rothberger]
  operators: [free-topological-group, free-abelian-topological-group]
status: lean
lean: TopologyByExample.MarkovFree.point_selection_power_of_fin
---
## Statement

Let $\iota\colon X\to G$ be continuous into a topological group
generated algebraically by $\iota(X)$. If every finite power of $X$
is [Menger](../properties/menger.md), so is every finite power of $G$.
The same holds for the [Rothberger property](../properties/rothberger.md).

## Proof

Fix $m\ge 0$. To describe an element of $G^m$, write a
[signed word](topological-group-word-images.md) in the generators for
each coordinate. Fixing the $m$ lists of signs leaves the letters to
be specified. If the lengths of the lists are $n_1,\ldots,n_m$,
the resulting map
$$
X^{n_1+\cdots+n_m}\longrightarrow G^m
$$
is continuous since each coordinate is a word map on its own block of
letters. An empty list gives the identity, so the description works even
when $X$ is empty.

There are only countably many choices of the lists. The images cover
$G^m$, so the [countable union theorem](selection-countable-continuous-images.md)
applies. $\blacksquare$
