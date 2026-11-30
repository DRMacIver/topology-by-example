---
name: A disjoint sum is limit point compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: limit-point-compact
status: lean
lean: TopologyByExample.limitPointCompact_sum_iff
---
## Statement

$X \sqcup Y$ is [limit point compact](../properties/limit-point-compact.md) if and only if $X$ and $Y$ are both limit point compact.

## Proof

Since $X$ is open in $X \sqcup Y$, for a point $x \in X$ the neighbourhoods of $x$ in $X$ are exactly the neighbourhoods of $x$ in $X \sqcup Y$ that lie in $X$, and every neighbourhood of $x$ in $X \sqcup Y$ contains one of them. The same holds for $Y$.

*If $X$ and $Y$ are limit point compact.* Let $S \subseteq X \sqcup Y$ be infinite. One of $S \cap X$ and $S \cap Y$ is infinite, say $S \cap X$; the other case is the same with $Y$ in place of $X$. The set $S \cap X$ has an accumulation point $x$ in $X$. Every neighbourhood of $x$ in $X \sqcup Y$ contains a neighbourhood of $x$ in $X$, which contains a point of $S \cap X$ other than $x$. So $x$ is an accumulation point of $S$.

*If $X \sqcup Y$ is limit point compact.* Let $S \subseteq X$ be infinite. It has an accumulation point $z$ in $X \sqcup Y$. The point $z$ lies in $X$, since $Y$ is a neighbourhood of each of its points that contains no point of $S$. Every neighbourhood of $z$ in $X$ is a neighbourhood of $z$ in $X \sqcup Y$, so it contains a point of $S$ other than $z$. So $z$ is an accumulation point of $S$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
