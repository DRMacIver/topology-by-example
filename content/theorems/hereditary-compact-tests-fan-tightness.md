---
name: 'Compact coherence of hereditarily paracompact pseudoradial spaces with countable fan tightness'
kind: implication
hypotheses: [hereditarily-paracompact, pseudoradial, countable-fan-tightness]
conclusion: k1-space
status: lean
lean: TopologyByExample.CompactRadialLayers.compactlyCoherent_hp
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[pseudoradial](../properties/pseudoradial.md) space $X$ with
[countable fan tightness](../properties/countable-fan-tightness.md)
is a [$k_1$-space](../properties/k1-space.md).

## Proof

Suppose $A\cap C$ is closed in $C$ for each compact $C\subseteq X$,
and take $x\in\overline A$. By
[countable tightness](countable-fan-tightness-implies-countable-tightness.md)
some countable $S\subseteq A$ has $x\in K=\overline S$.

The space $K$ is separable and hereditarily paracompact, hence
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
It inherits pseudoradiality since it is closed. Indeed, a radially
closed subset of $K$ is radially closed in $X$ since all limits in $X$
of transfinite sequences in $K$ belong to $K$. Countable fan tightness
passes to every subspace by taking relative closures. As $K$ is also
paracompact, it satisfies the
[compact test for countably paracompact spaces](irreducible-fan-para.md).

Consequently $A\cap K$ is closed in $K$, since each compact subset of
$K$ is compact in $X$. It contains $S$, so it contains $x$. $\blacksquare$
