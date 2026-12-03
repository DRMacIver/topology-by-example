---
name: Path-connected spaces with dispersion points and no local path connectedness are ultraconnected
kind: implication
hypotheses: [path-connected, has-dispersion-point, ~locally-path-connected]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.ultraconnectedSpace_of_path_dispersion_not_locallyPathConnected
---
## Statement

A [path-connected](../properties/path-connected.md) space that is not
[locally path connected](../properties/locally-path-connected.md) but has a
[dispersion point](../properties/has-dispersion-point.md) is
[ultraconnected](../properties/ultraconnected.md).

## Proof

Let $p$ be a dispersion point of $X$. By the
[neighbourhood dichotomy at a dispersion point](path-connected-dispersion-point-dichotomy.md),
either $\overline{\{p\}} = X$ or $p \in \overline{\{x\}}$ for every $x \in X$.
If $\overline{\{p\}} = X$, then $X$ has a dense singleton and is therefore
[locally path connected](dense-point-locally-path-connected.md), contradicting
the hypothesis. Hence $p \in \overline{\{x\}}$ for every $x \in X$. Given any
two nonempty closed subsets $A, B \subseteq X$, choosing $a \in A$ and $b \in B$
yields $p \in \overline{\{a\}} \subseteq A$ and
$p \in \overline{\{b\}} \subseteq B$, so $p \in A \cap B$. Therefore $X$ is
ultraconnected. $\blacksquare$
