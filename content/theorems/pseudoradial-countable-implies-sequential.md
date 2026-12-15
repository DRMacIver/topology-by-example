---
name: A space that is pseudoradial and countable is sequential
kind: implication
hypotheses:
- pseudoradial
- countable
conclusion: sequential
status: lean
lean: TopologyByExample.ForbiddenTriples.r5_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_2 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is pseudoradial](../properties/pseudoradial.md) and [is countable](../properties/countable.md), then $X$ [is sequential](../properties/sequential.md).

## Proof

If $A\subseteq X$ is not closed, pseudoradiality gives a transfinite
sequence $(a_\alpha)_{\alpha<\kappa}$ in $A$ converging to $x\notin A$.
If some value occurs in every tail, it belongs to every neighbourhood
of $x$, so the constant sequence at that value converges to $x$.

Otherwise list the nonempty countable range as $y_0,y_1,\dots$,
with repetitions if finite. For each $n$ choose an index $\beta_n$
from which $y_n$ never occurs. No index can be at least every $\beta_n$,
since its term would then differ from every value in the range.
Consequently $\gamma_n=\max\{\beta_0,\ldots,\beta_n\}$ eventually
exceeds any given index, so $a_{\gamma_n}\to x$. In either case an
ordinary sequence in $A$ converges outside $A$, proving sequentiality. $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is countable and is pseudoradial.
* [Appert space](../spaces/appert-space/index.md) is countable and is not sequential.
* [The long circle](../spaces/long-circle/index.md) is pseudoradial and is not sequential.
