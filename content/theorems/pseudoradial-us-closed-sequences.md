---
name: 'Closed converging sequences in pseudoradial spaces with unique sequential limits'
kind: general
concerns:
  properties: [pseudoradial, unique-sequential-limits]
status: lean
lean: TopologyByExample.FanTightness.closed_convergent
---
## Statement

In a [pseudoradial](../properties/pseudoradial.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
the range of each converging sequence together with its limit is closed.

## Proof

Let $s_n\to x$, and suppose $y$ lies in the closure of the range with
$x$ adjoined but outside this set. The space is $T_1$, so every
neighbourhood of $y$ contains infinitely many terms, as otherwise we
could remove those terms and $x$. Now $y$ is a cluster point in the
open set $X\setminus\{x\}$. By pseudoradiality some subsequence has a
[limit there](pseudoradial-cluster-subsequence.md). This contradicts
uniqueness. $\blacksquare$
