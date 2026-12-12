---
name: Products of strategically Rothberger spaces with countable spaces are strategically Rothberger
kind: transfer
operator: product
clauses:
  - [~arg1.strategically-rothberger, ~arg2.countable, result.strategically-rothberger]
conditions: []
axioms: []
status: lean
lean: TopologyByExample.CoverGames.prod_countable
---
## Statement

If $X$ is strategically Rothberger and $Y$ is countable, then $X \times Y$
is strategically Rothberger.

## Proof

For nonempty $Y$, partition the turns into infinite subsequences indexed by
the points of $Y$. On the turns for $y$ restrict the current cover to
$X \times \{y\}$ and apply the strategy for $X$ to the successive restricted
covers on this subsequence. Choose an original member giving the prescribed
restriction. Each fibre is covered on its own turns, so the product is
covered. If $Y$ is empty any choice suffices. $\blacksquare$
