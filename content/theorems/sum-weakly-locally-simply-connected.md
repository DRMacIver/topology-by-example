---
name: A disjoint sum is weakly locally simply connected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: weakly-locally-simply-connected
status: lean
lean: TopologyByExample.SumExtendedTransfers.weakLocalSimple_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are weakly locally simply connected.* Every point $x \in X$ has a simply connected neighbourhood in $X$. Because $X \hookrightarrow X \sqcup Y$ is an open embedding, its image is a simply connected neighbourhood of $x$ in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles points of $Y$.

*If $X \sqcup Y$ is weakly locally simply connected.* Let $x \in X$ and let $N$ be a simply connected neighbourhood of $x$ in $X \sqcup Y$. Since every simply connected space is path-connected and hence connected, $N$ lies in the clopen summand $X$, giving a simply connected neighbourhood of $x$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
