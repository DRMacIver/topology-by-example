---
name: The bounding number and locally compact countably compact extensions
kind: general
status: lean
lean: TopologyByExample.Nyikos.locallyCompact_tfae
concerns:
  properties: [locally-compact, first-countable, countably-compact, t2]
references:
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Theorem 3.2"}
---
## Statement

The following are equivalent.

1. The [bounding number](../axioms/bounding-number-aleph-one.md)
   $\mathfrak b$ equals $\mathfrak c$.
2. Every [locally compact](../properties/locally-compact.md)
   [first countable](../properties/first-countable.md) Hausdorff space of
   [weight](nyikos-weight.md) less than $\mathfrak c$ embeds densely
   in a locally compact first countable
   [countably compact](../properties/countably-compact.md) Hausdorff space.
3. Every locally compact first countable Hausdorff space of cardinality
   less than $\mathfrak c$ embeds densely in a first countable countably
   compact Hausdorff space.

## Proof

*From $\mathfrak b=\mathfrak c$ to the weight assertion.* If $X$ is
empty, take the empty extension. Otherwise work in the
[first countable space of filters $P(X)$](nyikos-filters.md).
The map $x\mapsto\mathcal N_x$ [embeds $X$ there](nyikos-embedding.md).
Its image is
[dense](nyikos-base-copy.md).

Apply the [iteration theorem](nyikos-iteration.md) to pairs $(Y,D)$.
Here $Y$ is a locally compact Hausdorff subspace of $P(X)$ containing
$X$, and $D$ is a family of subsets of $X$ such that for each $p\in Y$
and $U\in p$ some $V\in D$ satisfies $V\in p$ and $V\subseteq U$.
Initially use $X$ and a base of size below $\mathfrak c$.
The [weight bound](nyikos-filter-weight.md) gives $w(Y)\le |D|$,
so [first countability bounds the cardinality](nyikos-size.md)
by $\mathfrak c$ whenever $|D|\le\mathfrak c$.

*Unions of chains.* The refinement condition persists under unions.
Two distinct filters in a union already belong to a common stage.
There they have disjoint basic neighbourhoods $O(U)$ and $O(V)$
relative to that stage. Replace $U,V$ by their interiors, which remain
in the respective filters. The interiors are disjoint, since the stage
contains $X$. No proper filter contains both, so the same neighbourhoods
separate the points in the union. Each stage is dense in the Hausdorff
union and therefore [open there](nyikos-locally-compact-open.md).
Local compactness follows.

*Adjoining a limit.* If $|D|<\mathfrak c$ and a sequence has no cluster
point in $Y$, use $w(Y)<\mathfrak b$ to obtain the
[graph extension $Z$](nyikos-graph-extension.md). The dense copy of
$X$ in $Z$ gives an [embedding of $Z$ in $P(X)$](nyikos-filters.md).
This embedding fixes every $p\in Y$. Indeed the traces on $X$ of
neighbourhoods of $p$ in $Z$ generate the same filter as the traces
in $Y$. The basic neighbourhoods of $p$ in $Y$ have traces
$\operatorname{int}U$ for $U\in p$, and these generate $p$.

Add to $D$ the traces on $X$ of the countable family given by the
graph extension. These refine all the new filters, since their members
refine every neighbourhood of every new point. This verifies the last
requirement for the iteration theorem. It yields a countably compact
$Y$ with all the stated properties.

*From weight to cardinality.* A first countable space of cardinality
less than $\mathfrak c$ has [weight less than $\mathfrak c$](nyikos-weight.md).
The second assertion therefore gives the third.

*From the cardinality assertion to $\mathfrak b=\mathfrak c$.*
The [locally compact obstruction](nyikos-bounding-obstruction.md)
has size at most $\mathfrak b$ and admits no such embedding.
Thus $\mathfrak b\ge\mathfrak c$, and
[the opposite inequality always holds](bounding-dominating-splitting-numbers.md).
$\blacksquare$
