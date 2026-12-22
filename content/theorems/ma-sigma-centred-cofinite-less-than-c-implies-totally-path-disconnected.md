---
name: 'Under $\mathsf{MA}(\sigma\text{-centred})$, cofinite spaces with fewer than $\mathfrak c$ points have only constant paths'
kind: implication
hypotheses: [has-cofinite-topology, cardinality-less-than-c]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.HasCofiniteTopology.totallyPathDisconnected
axioms: [martins-axiom-sigma-centred]
---
## Statement

Assume [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md). Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
and [fewer than $\mathfrak c$ points](../properties/cardinality-less-than-c.md) is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Let $X$ be such a space and suppose that $f : [0, 1] \to X$ is continuous and not constant. The sets
$F_x = f^{-1}(x)$, $x \in X$, are closed and partition $[0, 1]$. Put

$$B = [0, 1] \setminus \bigcup_{x \in X} \operatorname{int} F_x,$$

a closed set. We use the following remark. Let $J \subseteq [0, 1]$ be open and connected and let $y \in X$ be such that
$J$ meets $F_y$ but $J \cap F_y \cap B = \emptyset$. Then $J \cap F_y = J \cap \operatorname{int} F_y$ is open and closed in
$J$ and nonempty, so $J \subseteq F_y$.

*The set $B$ is nonempty.* Otherwise the remark with $J = [0, 1]$ and $y = f(0)$ gives $F_y = [0, 1]$, and $f$ is constant.

*Each $B \cap F_x$ has empty interior in $B$.* Suppose that $b \in B$ and that $J$ is a connected open
neighbourhood of $b$ in $[0, 1]$ with $J \cap B \subseteq F_x$. If $J \subseteq F_x$, then $b \in \operatorname{int} F_x$, which is
false. So there is $t \in J$ with $y = f(t) \neq x$. Then $J \cap F_y \cap B \subseteq F_y \cap F_x = \emptyset$, and the remark gives
$J \subseteq F_y$. But $b \in J \cap B \subseteq F_x$, a contradiction.

So the nonempty compact metrizable space $B$ is the union of fewer than $\mathfrak c$ closed sets with empty interior.
This contradicts [the category theorem under Martin’s axiom](ma-sigma-centred-compact-second-countable-category.md). $\blacksquare$
