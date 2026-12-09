---
name: Every discrete space is linearly orderable
kind: implication
hypotheses: [discrete]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.discrete_linearlyOrderable
---
## Statement

Every [discrete](../properties/discrete.md) space is [linearly orderable](../properties/linearly-orderable.md).

## Proof

Let $X$ be a discrete space. If $X$ is finite, any linear order on $X$ induces the discrete topology. If $X$ is infinite, fix a well-ordering of $X$ and equip $X \times \mathbb{Z}$ with the lexicographic order. Every singleton $\{(a, k)\}$ in $X \times \mathbb{Z}$ equals the open interval $((a, k - 1), (a, k + 1))$, so the order topology on $X \times \mathbb{Z}$ is discrete. Since $X$ is infinite, $|X \times \mathbb{Z}| = |X|$; transporting the lexicographic order along a bijection $X \to X \times \mathbb{Z}$ yields a linear order on $X$ whose order topology is discrete. $\blacksquare$
