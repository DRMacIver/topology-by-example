---
name: 'Pseudoradial hereditarily Lindelöf spaces with countable fan tightness and a countable dispersion set are sequential'
kind: implication
hypotheses: [pseudoradial, hereditarily-lindelof, has-countable-dispersion-set, countable-fan-tightness]
conclusion: sequential
status: lean
lean: TopologyByExample.FanTightness.sequential_dispersion
---
## Statement

A [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[pseudoradial](../properties/pseudoradial.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md) and
[a countable dispersion set](../properties/has-countable-dispersion-set.md)
is [sequential](../properties/sequential.md).

## Proof

Let $E$ be a countable dispersion set. If a sequentially closed set
$A$ misses a point $x$ of its closure, choose an
[irreducible subset](irreducible-dispersion-avoidance.md)
$B\subseteq A\setminus E$ with $x\in\overline B$.
Since $B$ is connected and lies in the totally disconnected
complement of $E$, it is a singleton. The constant sequence at
its point converges to $x$, contrary to sequential closedness.
$\blacksquare$
