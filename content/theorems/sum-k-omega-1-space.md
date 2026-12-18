---
name: A disjoint sum is a k_ω1-space iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: k-omega-1-space
status: lean
lean: TopologyByExample.SumExtendedTransfers.kOmega1_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is a [$k_{\omega 1}$-space](../properties/k-omega-1-space.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are $k_{\omega 1}$-spaces.* Let $(K_n)$ and $(L_n)$ be increasing compact sequences determining the topologies of $X$ and $Y$. Then $(K_n \cup L_n)$ is an increasing compact cover of $X \sqcup Y$. If $A \subseteq X \sqcup Y$ meets each $K_n \cup L_n$ in a closed subset of $K_n \cup L_n$, then $A \cap K_n$ is closed in $K_n$ and $A \cap L_n$ is closed in $L_n$ for every $n$, so $A \cap X$ is closed in $X$ and $A \cap Y$ is closed in $Y$, hence $A$ is closed in $X \sqcup Y$.

*If $X \sqcup Y$ is a $k_{\omega 1}$-space.* Given a witnessing sequence $(K_n)$ for $X \sqcup Y$, the traces $(K_n \cap X)$ form an increasing compact cover of $X$. If $A \subseteq X$ meets each $K_n \cap X$ in a closed subset of $K_n \cap X$, then because $K_n \cap X$ is closed in $K_n$, the set $A \cap K_n = A \cap (K_n \cap X)$ is closed in $K_n$ for all $n$. Hence $A$ is closed in $X \sqcup Y$ and therefore in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
