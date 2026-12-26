---
name: Zero-dimensional first countable countably compact extensions
kind: general
status: lean
lean: TopologyByExample.Nyikos.zeroDimensional_tfae
concerns:
  properties: [zero-dimensional, t2, first-countable, countably-compact]
references:
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Theorem 3.4"}
---
## Statement

The following are equivalent.

1. The [bounding number](../axioms/bounding-number-aleph-one.md)
   $\mathfrak b$ and the [splitting number](../axioms/splitting-number-aleph-one.md)
   $\mathfrak s$ both equal $\mathfrak c$.
2. Every [zero-dimensional](../properties/zero-dimensional.md)
   [first countable](../properties/first-countable.md) Hausdorff space
   of [weight](nyikos-weight.md) less than $\mathfrak c$ embeds densely
   in a zero-dimensional first countable
   [countably compact](../properties/countably-compact.md) Hausdorff space.
3. The same dense embedding exists for every zero-dimensional first
   countable Hausdorff space of cardinality less than $\mathfrak c$.

## Proof

*From the cardinal equalities to the weight assertion.* If $X$ is
empty, use the empty extension. Otherwise take a base $\mathcal B$
of size less than $\mathfrak c$. We first obtain a clopen base of
size less than $\mathfrak c$. For each $U,V\in\mathcal B$ choose
one clopen $C$ with $U\subseteq C\subseteq V$ whenever possible.
Given $x\in V$, there is a clopen neighbourhood of $x$ inside $V$,
and it contains some $U\in\mathcal B$ about $x$. The chosen $C$
for this pair also contains $x$. Thus the chosen sets form a base,
and their number is at most $|\mathcal B|^2<\mathfrak c$.

Use the construction in the [regular extension theorem](nyikos-regular.md)
with only pairs $(C,C)$ from this clopen base. They refine the original
neighbourhoods, and at each point either $C$ or its complement is
a neighbourhood. The construction preserves equality of the two
members of each pair. At a successor step the new pairs are formed
by taking the same unions on both sides, and at a limit step all
pairs come from earlier stages. In the final space each $O(C)$
from such a pair is clopen relative to the extension. Its complement
there is $O(X\setminus C)$ by the second condition on the pairs.
The first condition gives a base of these clopen sets. Hence the
countably compact extension is zero-dimensional.

*From weight to cardinality.* The [weight bound](nyikos-weight.md)
for first countable spaces gives $w(X)<\mathfrak c$ if $|X|<\mathfrak c$.

*From the cardinality assertion to the cardinal equalities.*
The targets in the third assertion are regular since they have clopen
neighbourhood bases. Apply the [necessary bounds theorem](nyikos-necessary-bounds.md)
to the separable spaces among the allowed inputs. $\blacksquare$
