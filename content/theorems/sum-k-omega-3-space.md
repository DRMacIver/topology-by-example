---
name: A disjoint sum is a k_ω3-space iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: k-omega-3-space
status: lean
lean: TopologyByExample.SumExtendedTransfers.kOmega3_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is a [$k_{\omega 3}$-space](../properties/k-omega-3-space.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are $k_{\omega 3}$-spaces.* Let $(K_n)$ and $(L_n)$ be increasing sequences of compact Hausdorff subsets determining the topologies of $X$ and $Y$. Because $K_n$ and $L_n$ lie in disjoint clopen summands, each $K_n \cup L_n$ is compact Hausdorff in $X \sqcup Y$, and the sequence $(K_n \cup L_n)$ covers $X \sqcup Y$ and determines its closed sets.

*If $X \sqcup Y$ is a $k_{\omega 3}$-space.* Given a witnessing sequence $(K_n)$ of compact Hausdorff subsets of $X \sqcup Y$, each trace $K_n \cap X$ is compact Hausdorff in $X$. As for $k_{\omega 1}$-spaces, the increasing sequence $(K_n \cap X)$ covers $X$ and determines its closed sets. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
