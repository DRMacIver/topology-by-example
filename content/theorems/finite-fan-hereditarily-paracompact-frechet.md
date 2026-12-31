---
name: 'Finite-dimensional pseudoradial hereditarily paracompact $R_0$ spaces with countable fan tightness are Fréchet–Urysohn'
kind: implication
hypotheses: [finite-dimensional, r0, pseudoradial, hereditarily-paracompact, countable-fan-tightness]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_dimensional_hp
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md),
[$R_0$](../properties/r0.md),
[pseudoradial](../properties/pseudoradial.md),
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space with [countable fan tightness](../properties/countable-fan-tightness.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Given $x\in\overline A$, choose a
[countable subset](countable-fan-tightness-implies-countable-tightness.md)
$S\subseteq A$ with $x\in\overline S$.
The closure $\overline S$ is separable and hereditarily paracompact,
hence [hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).

It inherits finite dimension and pseudoradiality as a closed subspace,
and it inherits the $R_0$ property and countable fan tightness. Hence
$\overline S$ is
[Fréchet–Urysohn](finite-fan-hereditarily-lindelof-frechet.md),
so a sequence in $S$ converges to $x$. $\blacksquare$
