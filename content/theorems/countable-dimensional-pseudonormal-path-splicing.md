---
name: Splicing injective paths in countable-dimensional pseudonormal spaces
kind: implication
hypotheses: [t0, countably-metacompact, countable-dimensional, connected, locally-injectively-path-connected, pseudonormal]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.DimensionPathSplicing.pseudonormal
---
## Statement

Let $X$ be a [connected](../properties/connected.md),
[countably metacompact](../properties/countably-metacompact.md),
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space
of [countable dimension](../properties/countable-dimensional.md).
If $X$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md),
then it is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Each singleton closure
[contains a closed point](t0-countably-metacompact-countable-dimensional-closed-point.md).
Thus if $\overline{\{x\}}$ misses a closed set $F$, pseudonormality
separates a closed point of $\overline{\{x\}}$ from $F$ by disjoint
open neighbourhoods. The first contains $x$ and its closure misses $F$.

When $\overline{\{x\}}$ and $\overline{\{y\}}$ are disjoint, apply this
observation first to $x$ and $\overline{\{y\}}$, then to $y$ and the
closure of the neighbourhood just obtained. The resulting neighbourhoods
have disjoint closures. Their product misses the relation
$$
R=\{(a,b):\overline{\{a\}}\cap\overline{\{b\}}\ne\varnothing\},
$$
so $R$ is closed. The [splicing argument for this relation](pseudonormal-t0-submetacompact-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
makes equality or joinability by an injective path transitive. Local
injective path connectedness makes the equivalence classes open, so
connectedness gives the conclusion. $\blacksquare$
