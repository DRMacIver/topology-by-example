---
name: Path-connected spaces with dispersion points that are not hyperconnected are ultraconnected
kind: implication
hypotheses: [path-connected, has-dispersion-point, ~hyperconnected]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.ultraconnectedSpace_of_path_dispersion_not_preirreducible
---
## Statement

Every [path-connected](../properties/path-connected.md) space with a
[dispersion point](../properties/has-dispersion-point.md) that is not
[hyperconnected](../properties/hyperconnected.md) is
[ultraconnected](../properties/ultraconnected.md).

## Proof

Let $p$ be a dispersion point of $X$. By the
[neighbourhood dichotomy at a dispersion point](path-connected-dispersion-point-dichotomy.md),
either $\overline{\{p\}} = X$ or $p \in \overline{\{x\}}$ for every $x \in X$.

If $\overline{\{p\}} = X$, then every nonempty open subset of $X$ contains $p$. Hence any two
nonempty open subsets of $X$ meet at $p$, so $X$ is hyperconnected, contradicting the
hypothesis.

Therefore $p \in \overline{\{x\}}$ for every $x \in X$. Given any two nonempty closed subsets
$A, B \subseteq X$, choosing $a \in A$ and $b \in B$ gives $p \in \overline{\{a\}} \subseteq A$
and $p \in \overline{\{b\}} \subseteq B$, so $p \in A \cap B$. Hence $X$ is ultraconnected.
$\blacksquare$
