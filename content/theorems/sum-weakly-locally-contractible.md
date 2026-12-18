---
name: A disjoint sum is weakly locally contractible iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: weakly-locally-contractible
status: lean
lean: TopologyByExample.SumExtendedTransfers.weakLocalContractible_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [weakly locally contractible](../properties/weakly-locally-contractible.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are weakly locally contractible.* Every point $x \in X$ has a contractible neighbourhood in $X$. Because the inclusion $X \hookrightarrow X \sqcup Y$ is an open embedding, its image is a homeomorphic, hence contractible, neighbourhood of $x$ in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles points of $Y$.

*If $X \sqcup Y$ is weakly locally contractible.* Let $x \in X$ and let $N$ be a contractible neighbourhood of $x$ in $X \sqcup Y$. Every contractible space is connected, so the clopen partition $X \sqcup Y$ forces $N \subseteq X$. Hence $N$ is a contractible neighbourhood of $x$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
