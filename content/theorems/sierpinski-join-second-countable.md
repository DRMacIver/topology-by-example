---
name: A Sierpiński join is second countable iff both summands are
kind: transfer
operator: sierpinski-join
rule: iff-all
property: second-countable
status: lean
lean: TopologyByExample.SierpinskiJoin.secondCountableTopology_iff
---
## Statement

$X \triangleleft Y$ is [second countable](../properties/second-countable.md) if and only if both $X$ and $Y$ are second countable.

## Proof

*If $X$ and $Y$ are second countable.* Let $\mathcal{B}_X$ and $\mathcal{B}_Y$ be countable bases for $X$ and $Y$. Then $\{U \cup Y : U \in \mathcal{B}_X\} \cup \mathcal{B}_Y$ is a countable base for $X \triangleleft Y$.

*If $X \triangleleft Y$ is second countable.* Both $X$ and $Y$ are subspaces of $X \triangleleft Y$, and [second countability is hereditary](../theorems/subspace-second-countable.md). $\blacksquare$
