---
name: Countably tight dyadic compacta are metrizable
kind: implication
hypotheses:
- dyadic
- countable-tightness
conclusion: metrizable
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_countableTightness_metrizable
---
## Statement

Every [dyadic](../properties/dyadic.md) compactum with [countable tightness](../properties/countable-tightness.md) is [metrizable](../properties/metrizable.md).

## Proof

Suppose $X$ is a non-metrizable dyadic compactum, realized as the image of a continuous surjection $f : \{0, 1\}^I \to X$. If $f$ factored through a countable set of coordinates $J \subseteq I$, then $X$ would be a continuous Hausdorff image of the compact metrizable space $\{0, 1\}^J$ and hence metrizable. Otherwise, transfinite recursion of length $\omega_1$ produces pairs of basic clopen cylinders whose images under $f$ are disjoint and whose coordinate supports extend beyond all previously collected coordinates. Applying the $\Delta$-system lemma to these finite supports and passing to an uncountable subfamily agreeing on the finite root yields a topological embedding of the Cantor cube $\{0, 1\}^{\omega_1}$ into $X$.

However, $\{0, 1\}^{\omega_1}$ does not have countable tightness: the constantly-$1$ function lies in the closure of the set $A$ of functions with finite support, yet any countable subset $C \subseteq A$ has countable union of supports and therefore misses some coordinate $\alpha < \omega_1$, so the open neighbourhood $\{g : g(\alpha) = 1\}$ of $\mathbf{1}$ is disjoint from $C$. Since countable tightness is hereditary, $X$ cannot have countable tightness. $\blacksquare$
