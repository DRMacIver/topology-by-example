---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game in countably paracompact nodec $k_1$-Hausdorff spaces'
kind: implication
hypotheses: [countably-paracompact, alpha-4, nodec, k1-hausdorff, strategically-k-menger]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_nodec_game
lean_proof: "@TopologyByExample.Alpha.one_of_nodec_game X t h1 h2 h3 (.inr h4) h5"
---
## Statement

A [countably paracompact](../properties/countably-paracompact.md)
[nodec](../properties/nodec.md) [$k_1$-Hausdorff](../properties/k1-hausdorff.md)
space that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md) has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Closed subspaces inherit the nodec condition, so countable compactness
[implies compactness](nodec-countably-compact-imply-compact.md) on these
subspaces. The [compact test for the game](countably-paracompact-alpha-4-strategic-k-menger-compact-tests.md)
therefore applies. Every compact subspace
[has $\alpha_1$](nodec-compact-subspace-selection.md), giving the result.
$\blacksquare$
