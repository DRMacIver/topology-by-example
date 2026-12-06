---
name: Compact Hausdorff hereditarily paracompact scattered spaces are Eberlein compact
kind: implication
hypotheses: [compact, t2, hereditarily-paracompact, scattered]
conclusion: eberlein-compact
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_scattered_eberlein
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [hereditarily paracompact](../properties/hereditarily-paracompact.md) [scattered](../properties/scattered.md) space is [Eberlein compact](../properties/eberlein-compact.md).

## Proof

Let $E$ be the open set of points admitting a clopen neighbourhood that is Eberlein compact. If $F = X \setminus E$ were nonempty, scatteredness would give an isolated point $x \in F$, and zero-dimensionality would yield a clopen neighbourhood $K$ of $x$ with $K \cap F = \{x\}$. Decomposing the locally compact paracompact zero-dimensional space $K \setminus \{x\}$ into pairwise disjoint clopen $\sigma$-compact subspaces and disjointifying compact clopen covers inside each piece expresses $K \setminus \{x\}$ as a disjoint union of clopen Eberlein compact subsets $L_\beta$. Gluing their $c_0$-embeddings together with indicator coordinates for the $L_\beta$ and sending $x$ to $0$ embeds $K$ into a $c_0$-space, contradicting $x \notin E$. Thus $E = X$, and compactness finishes by taking a finite disjoint clopen refinement. $\blacksquare$
