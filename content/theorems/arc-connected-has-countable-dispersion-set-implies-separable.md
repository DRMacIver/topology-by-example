---
name: Arc-connected spaces with a countable dispersion set are separable
kind: implication
hypotheses: [arc-connected, has-countable-dispersion-set]
conclusion: separable
status: lean
lean: TopologyByExample.separableSpace_of_arcConnectedSpace_of_hasCountableDispersionSet
---
## Statement

Every [arc-connected](../properties/arc-connected.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md) is
[separable](../properties/separable.md).

## Proof

If $X$ has at most one point, it is separable. Otherwise, let $D \subseteq X$ be
a countable dispersion set; we show that $D$ is dense in $X$. Let $U$ be a
nonempty open subset of $X$ and choose $x \in U$ and $y \in X$ with $y \ne x$.
By arc connectedness there is an injective path $p : I \to X$ from $x$ to $y$.
Because $p^{-1}(U)$ is an open neighbourhood of $0$ in $I$, there is $t \in (0, 1]$
with $p([0, t)) \subseteq U$. If $U \cap D = \emptyset$, then $p([0, t))$ is a
connected subset of $X \setminus D$ with at least two points (as $p$ is
injective), contradicting that $D$ is a dispersion set. Hence $U$ meets $D$.
$\blacksquare$
