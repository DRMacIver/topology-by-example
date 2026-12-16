---
name: Deleted Tychonoff corkscrew
cross_ids:
  steen-seebach: [91]
  pi-base: S000089
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DeletedTychonoffCorkscrew.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
forms:
  subject: the deleted Tychonoff corkscrew
references:
  - {source: steen-seebach-2e, locator: 'Example 91, pp. 109–111'}
  - {source: pi-base, locator: S000089}
---
## Definition

The deleted Tychonoff corkscrew is obtained from the
[Tychonoff corkscrew](../tychonoff-corkscrew/index.md) by removing the lower ideal point $a^-$
and giving the remaining set the subspace topology. Its points are the upper ideal point $a^+$
together with the *ordinary points*, namely the images in the quotient of the plank quadrants
$P_n$ ($n \in \mathbb{Z}$), each a copy of the
[deleted Tychonoff plank](../deleted-tychonoff-plank/index.md) glued along alternating top and
right edges as in the Tychonoff corkscrew.

Since $\{a^-\}$ is closed in the Tychonoff corkscrew, the deleted Tychonoff corkscrew is an
open subspace of it. A subset $U$ is open if and only if its preimage in each quadrant $P_n$
is open and, whenever $a^+ \in U$, $U$ contains $P_n$ for all sufficiently large $n$.

## Description

The deleted Tychonoff corkscrew is [regular](regular.md) and
[totally separated](totally-separated.md), yet [not completely regular](completely-regular.md):
if $U$ and $V$ are disjoint open neighbourhoods of $a^-$ and $a^+$ in the Tychonoff corkscrew, no
continuous real-valued function on the deleted corkscrew separates $a^+$ from the closed complement
of $V$. It is [scattered](scattered.md) and
[countably metacompact](countably-metacompact.md), but [not pseudocompact](pseudocompact.md)
(the negative quadrants support an unbounded continuous real-valued function),
[not countably paracompact](countably-paracompact.md), [not metacompact](metacompact.md),
[not first countable](first-countable.md), and
[does not satisfy the countable chain condition](countable-chain-condition.md).
