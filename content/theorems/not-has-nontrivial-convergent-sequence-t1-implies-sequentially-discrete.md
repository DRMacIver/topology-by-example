---
name: T₁ spaces with no nontrivial convergent sequence are sequentially discrete
kind: implication
hypotheses:
- t1
- ~has-nontrivial-convergent-sequence
conclusion: sequentially-discrete
status: lean
lean: TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
---
## Statement

Every [T₁](../properties/t1.md) space with [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) is [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

If a sequence $(x_n)$ converges to $x$ without being eventually equal to $x$, then because finite subsets of $X \setminus \{x\}$ are closed in a $T_1$ space, any finite set of previously chosen values can be avoided by moving far enough along the tail, recursively extracting an injective subsequence converging to $x$. $\blacksquare$
