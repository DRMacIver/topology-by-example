---
name: Every discrete-domain bijection onto the convergent sequence is continuous
status: lean
lean: TopologyByExample.BookConvergentSequence.bijection_from_discrete
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 2, p. 60'}
---
## Statement

Let $H_0=\{0\}\cup\{1/n:n\geq1\}$ carry its real-subspace topology.
If $X$ is an infinite discrete space and $f:X\to H_0$ is a bijection, then
$f$ is continuous, but $X$ and $H_0$ are not homeomorphic.

## Proof

Every map from a discrete space is continuous. The convergent sequence
together with its limit is compact, while an infinite discrete space is
not compact. A homeomorphism would preserve compactness. $\blacksquare$
