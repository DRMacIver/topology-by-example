---
name: Completely regular Hausdorff F-spaces have no nontrivial convergent sequence
kind: implication
hypotheses:
- f-space
- completely-regular
- t2
conclusion: ~has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
---
## Statement

No [completely regular](../properties/completely-regular.md) [Hausdorff](../properties/t2.md) [F-space](../properties/f-space.md) [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Suppose $(x_n)$ is an injective sequence converging to $x$ with $x_n \ne x$ for all $n$. Using Hausdorffness and regularity inductively, separate the terms $x_n$ by pairwise disjoint open sets $U_n \ni x_n$. By complete regularity choose continuous $g_n : X \to [0, 1]$ with $g_n(x_n) = 1$ and $g_n = 0$ outside $U_n$. Then $F_1 = \sum_k 2^{-2k} g_{2k}$ and $F_2 = \sum_k 2^{-(2k+1)} g_{2k+1}$ are continuous functions with disjoint cozero sets, yet $x$ lies in the closure of both cozero sets, contradicting the F-space property. $\blacksquare$
