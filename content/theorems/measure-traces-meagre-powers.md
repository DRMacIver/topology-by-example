---
name: 'Why a measure refinement has meagre higher powers'
kind: general
concerns:
  properties: [baire, second-category, countable-sets-closed]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.BooleanSierpinski.meagre_power
---
## Statement

Let $S\subseteq\mathbb R$ satisfy the
[null tuple avoidance condition](measure-traces-hurewicz-powers.md)
and have finite outer measure. For the
[measure refinement](measure-traces-closures.md) $X$ of $S$,
every power $X^I$ with at least two coordinates is meagre in itself.

## Proof

The real coordinate map is continuous. Indeed, for $x$ in an
ordinary open interval take a smaller closed interval $K$
containing $x$ in its interior. Then $x\in K^*\subseteq K$,
since each ultrafilter converges to its specified point.

Every nonempty open set in the refinement has
[positive outer measure](measure-traces-null.md), while $S-S$ is
[meagre](measure-traces-differences.md) in the line. The
[difference map criterion](positive-open-images-meagre-product.md)
therefore makes the square meagre. Projection onto two coordinates
is open and continuous, so the inverse images of closed nowhere
dense sets are again closed nowhere dense. Pulling a countable
cover back from the square finishes the proof. $\blacksquare$
