---
name: A Sierpiński join is first countable iff both summands are
kind: transfer
operator: sierpinski-join
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.SierpinskiJoin.firstCountableTopology_iff
---
## Statement

$X \triangleleft Y$ is [first countable](../properties/first-countable.md) if and only if both $X$ and $Y$ are first countable.

## Proof

*If $X$ and $Y$ are first countable.* At $y \in Y$, a countable neighbourhood base of $y$ in the open subspace $Y$ is a countable neighbourhood base of $y$ in $X \triangleleft Y$. At $x \in X$, if $\mathcal{B}_x$ is a countable neighbourhood base of $x$ in $X$, the sets $U \cup Y$ for $U \in \mathcal{B}_x$ form a countable neighbourhood base of $x$ in $X \triangleleft Y$.

*If $X \triangleleft Y$ is first countable.* Both $X$ and $Y$ are subspaces of $X \triangleleft Y$, and [first countability is hereditary](../theorems/subspace-first-countable.md). $\blacksquare$
