---
name: Disjoint sums and the Fréchet–Urysohn property
kind: transfer
operator: sum
rule: iff-all
property: frechet-urysohn
status: lean
lean: TopologyByExample.CompactHausdorff.sum_frechetUrysohn_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md) if and only if both $X$ and $Y$ are Fréchet–Urysohn.

## Proof

Both summands sit as clopen subspaces of $X \sqcup Y$. Because the Fréchet–Urysohn property is local and hereditary, any closure point in $X \sqcup Y$ lies in one clopen summand and is approached by a sequence in that summand if and only if each summand is Fréchet–Urysohn. $\blacksquare$
