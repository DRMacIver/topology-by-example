---
name: A disjoint sum is dyadic iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: dyadic
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.dyadicSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [dyadic](../properties/dyadic.md) if and only if $X$ and $Y$ are both dyadic.

## Proof

Compactness and the Hausdorff property hold in $X \sqcup Y$ if and only if they hold in both $X$
and $Y$. If $f_X : \{0, 1\}^I \to X$ and $f_Y : \{0, 1\}^J \to Y$ are continuous surjections,
adjoining a single selector coordinate gives a continuous surjection
$\{0, 1\}^{1 + I + J} \to X \sqcup Y$ (and if one summand is empty the sum is homeomorphic to the
other). Conversely, given a continuous surjection $f : \{0, 1\}^I \to X \sqcup Y$ with $X$
nonempty, fixing $x_0 \in X$ and sending the clopen preimage $f^{-1}(Y)$ to $x_0$ yields a
continuous surjection $\{0, 1\}^I \to X$, and symmetrically for $Y$. $\blacksquare$
