---
name: Sequentially compact T1 P-spaces are finite
kind: general
status: lean
lean: TopologyByExample.PSpace.finite_of_seqCompactSpace
references:
- source: misra-1972
  locator: Proposition 4.1
concerns:
  properties:
  - p-space
---
## Statement

Every sequentially compact T₁ P-space is finite.

## Proof

If $X$ were infinite, an injective sequence in $X$ would have a convergent subsequence. A convergent sequence in a T₁ P-space is [eventually equal to its limit](p-space-sequentially-discrete.md), whereas a subsequence of an injective sequence is injective. This is a contradiction. $\blacksquare$
