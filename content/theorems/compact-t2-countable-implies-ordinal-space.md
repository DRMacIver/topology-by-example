---
name: Countable compact Hausdorff spaces are ordinal spaces
kind: implication
hypotheses: [compact, t2, countable]
conclusion: ordinal-space
status: lean
lean: TopologyByExample.CountableCompactHausdorff.ordinalTopologySpace_of_compact_t2_countable
---
## Statement

Every [countable](../properties/countable.md) [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space is an [ordinal space](../properties/ordinal-space.md).

## Proof

By the Mazurkiewicz–Sierpiński theorem, every countable compact Hausdorff space $X$ is scattered (otherwise it would have cardinality at least $\mathfrak{c}$), so its transfinite Cantor–Bendixson sequence $X^{(\alpha)}$ terminates at the empty set for some countable ordinal $\alpha$. Proceed by transfinite induction on $\alpha$. Because $X$ is compact, $\alpha$ cannot be a limit ordinal unless $X^{(\beta)} = \emptyset$ for some $\beta < \alpha$. For a successor $\alpha = \gamma + 1$, the top derived set $X^{(\gamma)}$ is closed and discrete, hence finite, of size $n$. Inducting on $n$: if $n > 1$, zero-dimensionality of $X$ splits $X$ into two disjoint nonempty clopen pieces each having strictly fewer points in $X^{(\gamma)}$, and the lexicographic sum of compatible well-orders on the two compact pieces induces the sum topology. If $X^{(\gamma)} = \{p\}$, first countability and zero-dimensionality yield a decreasing clopen neighbourhood basis $V_0 = X \supseteq V_1 \supseteq \cdots$ at $p$; each clopen shell $V_k \setminus V_{k+1}$ misses $X^{(\gamma)}$ and is therefore an ordinal space by the outer induction hypothesis, and ordering the shells lexicographically over $\mathbb{N}$ with $p$ at the top yields a compatible well-order topology on $X$. $\blacksquare$
