---
name: A disjoint sum is $k_2$-Hausdorff iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: k2-hausdorff
status: lean
lean: TopologyByExample.SatX2.kTwoHausdorff_sum_iff
---
## Statement

$X \sqcup Y$ is [$k_2$-Hausdorff](../properties/k2-hausdorff.md) if and only if $X$ and $Y$ are both $k_2$-Hausdorff.

## Proof

*If $X$ and $Y$ are $k_2$-Hausdorff.* Let $K$ be a compact Hausdorff space and $f, g : K \to X \sqcup Y$ continuous, and let $Z = \{k : f(k) = g(k)\}$. The sets of points of $K$ that $f$, respectively $g$, send into $X$ are clopen, as are the sets sent into $Y$. Hence $K$ is the disjoint union of four clopen sets according to which summand contains $f(k)$ and which contains $g(k)$. If the two summands differ at $k$ then $f(k) \ne g(k)$, so $Z$ is the union of $Z \cap K_X$ and $Z \cap K_Y$, where $K_X$ is the closed set of points sent by both maps into $X$ and $K_Y$ the closed set of points sent by both into $Y$. A closed subset of $K$ is compact Hausdorff, and on $K_X$ the maps $f$ and $g$ take values in $X$ and are continuous there. Their coincidence set is closed in $K_X$ because $X$ is $k_2$-Hausdorff, hence closed in $K$. The same holds on $K_Y$. So $Z$ is closed.

*If $X \sqcup Y$ is $k_2$-Hausdorff.* Let $f, g : K \to X$ be continuous with $K$ compact Hausdorff. Composing with the inclusion of $X$ into $X \sqcup Y$, which is injective, does not change the coincidence set, which is therefore closed. The same argument applies to $Y$. $\blacksquare$
