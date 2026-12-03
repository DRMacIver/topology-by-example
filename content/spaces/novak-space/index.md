---
name: Novak space
cross_ids:
  steen-seebach: [112]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NovakSpace.Carrier
  module: TopologyByExample.Spaces.NovakNotNormal
references:
  - {source: steen-seebach-2e, locator: 'Example 112, pp. 134–135'}
  - {source: gillman-jerison, locator: 'Example 9.15, pp. 135–136'}
forms:
  subject: Novak's space
---
## Definition

Write $D$ for the principal ultrafilters in the
[Stone–Čech compactification $\beta\mathbb N$](../stone-cech-naturals/index.md).
Let $f$ be the self-homeomorphism of $\beta\mathbb N$ obtained by extending the
permutation that swaps $2n$ and $2n+1$ for each $n\in\mathbb N$.
It is an involution without fixed points: it interchanges the complementary
clopen sets determined by the even and odd integers.

Let $\kappa$ be the initial ordinal of cardinality $2^{\mathfrak c}$.
Enumerate all countably infinite subsets of $\beta\mathbb N$, without
repetitions, as $(B_\alpha)_{\alpha<\kappa}$. Recursively choose
$$p_\alpha\in\overline{B_\alpha}\setminus
\left(B_\alpha\cup D\cup\{p_\beta,f(p_\beta):\beta<\alpha\}\right).$$
The [eligible sets have cardinality $2^{\mathfrak c}$](results/selection.md),
so these choices are possible at every stage. Put
$$P=\{p_\alpha:\alpha<\kappa\},\qquad X=D\cup P,$$
and give $X$ the subspace topology from $\beta\mathbb N$.

## Description

Novak's space is [countably compact](countably-compact.md), but
[its square is not pseudocompact](results/square-not-pseudocompact.md).
Together with its involution image, it gives a
[Novák–Terasaka pair](results/novak-terasaka-pair.md).
It is [separable](separable.md) and
[extremally disconnected](extremally-disconnected.md).
Every [compact subset is finite](results/compact-subsets.md), and the space is
[not weakly locally compact](weakly-locally-compact.md). It is
[completely regular](completely-regular.md) but [not normal](normal.md).
