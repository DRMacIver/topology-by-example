---
name: Fréchet convergence in finite-dimensional hereditarily paracompact spaces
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

Apply the [ultrafilter argument](finite-fan-hereditarily-lindelof-frechet.md)
to $S$ in place of $A$. It requires the Lindelöf property only for
the complement of the ultrafilter limits in $\overline S$.
Thus a sequence in $S$ converges to $x$. $\blacksquare$
