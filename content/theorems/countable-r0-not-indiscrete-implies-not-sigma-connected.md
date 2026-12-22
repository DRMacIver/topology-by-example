---
name: 'A closed partition of a countable R₀ space'
kind: implication
hypotheses: [countable, r0, ~indiscrete]
conclusion: ~sigma-connected
status: lean
lean: TopologyByExample.not_sigma_of_countable
cross_ids:
  pi-base: [T000487]
---
## Statement

Every countable $R_0$ space that is not indiscrete fails to be $\sigma$-connected.

## Proof

The classes of topologically indistinguishable points are closed
in an $R_0$ space. These classes form a countable partition here,
and there is more than one class since the space is not indiscrete.
$\blacksquare$
