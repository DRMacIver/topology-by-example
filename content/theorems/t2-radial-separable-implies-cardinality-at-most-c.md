---
name: Hausdorff radial separable spaces have cardinality at most continuum
kind: implication
hypotheses: [t2, radial, separable]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.t2_radial_separable_cardAtMostContinuum
---
## Statement

Every [Hausdorff](../properties/t2.md) [radial](../properties/radial.md) [separable](../properties/separable.md) space has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

Fix a countable dense set $D \subseteq X$. For any $x \in X \setminus D$, radiality yields a well-ordered net $f : I \to D$ converging to $x$. If $I$ had uncountable cofinality, countability of $D$ would force some fibre $f^{-1}(\{d\})$ to be cofinal in $I$, making $f$ converge to $d$ and hence $x = d \in D$ by the Hausdorff property. Therefore $I$ has countable cofinality, so every point of $X$ is the limit of a sequence in $D$. Uniqueness of sequential limits gives an injection $X \hookrightarrow D^{\mathbb{N}}$, whence $|X| \le \aleph_0^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
