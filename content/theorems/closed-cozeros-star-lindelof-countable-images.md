---
name: Countable real images from closed cozero sets and star selections
kind: general
concerns:
  properties: [star-lindelof, functionally-countable, f-space]
status: lean
lean: TopologyByExample.FunctionallyCountable.of_closed_cozero_starLindelof
---
## Statement

A [star-Lindelöf](../properties/star-lindelof.md) space in which
every [cozero set](../properties/f-space.md) is closed is
[functionally countable](../properties/functionally-countable.md).

## Proof

For a continuous real function $f$ and a real number $r$, the
complement of the fibre $f^{-1}(\{r\})$ is the cozero set of $f-r$.
Thus each fibre is open, so $f$ is locally constant. It therefore
[has countable range](star-lindelof-locally-constant-countable-range.md).
$\blacksquare$
