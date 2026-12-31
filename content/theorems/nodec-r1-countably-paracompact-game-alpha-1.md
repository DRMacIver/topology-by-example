---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game in countably paracompact nodec $R_1$ spaces'
kind: implication
hypotheses: [countably-paracompact, alpha-4, nodec, r1, strategically-k-menger]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_nodec_game
lean_proof: "@TopologyByExample.Alpha.one_of_nodec_game X t h1 h2 h3 (.inl h4) h5"
---
## Statement

A [countably paracompact](../properties/countably-paracompact.md)
[nodec](../properties/nodec.md) [$R_1$](../properties/r1.md) space
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md) has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Every closed subspace is nodec, so each countably compact closed
subspace is [compact](nodec-countably-compact-imply-compact.md).
Each compact subspace [has $\alpha_1$](nodec-compact-subspace-selection.md).
The conclusion follows from the
[compact test for the game](countably-paracompact-alpha-4-strategic-k-menger-compact-tests.md).
$\blacksquare$
