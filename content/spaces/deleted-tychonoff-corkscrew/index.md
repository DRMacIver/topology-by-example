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
  module: TopologyByExample.Spaces.DeletedTychonoffCorkscrew
forms:
  subject: the deleted Tychonoff corkscrew
references:
  - {source: steen-seebach-2e, locator: 'Example 91, pp. 109–111'}
  - {source: pi-base, locator: S000089}
---
## Definition

Remove the lower ideal point $a^-$ from the
[Tychonoff corkscrew](../tychonoff-corkscrew/index.md) and give the
remaining set the subspace topology. It contains every plank quadrant
$P_n$ for $n\in\mathbb Z$ and the upper end $a^+$. An open set containing
$a^+$ includes every quadrant of sufficiently large index.

## Description

[Clopen sets separate any two points](totally-separated.md). Nevertheless,
a [closed set and the upper end cannot be separated by a continuous
function](completely-regular.md). The negative quadrants support an
[unbounded continuous real function](pseudocompact.md).
