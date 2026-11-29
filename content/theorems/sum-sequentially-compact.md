---
name: A disjoint sum is sequentially compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: sequentially-compact
status: lean
lean: TopologyByExample.seqCompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [sequentially compact](../properties/sequentially-compact.md) if
and only if $X$ and $Y$ are both sequentially compact.

## Proof

*If $X$ and $Y$ are sequentially compact.* Let $(z_n)$ be a sequence in
$X \sqcup Y$. Infinitely many terms lie in one of the summands. Exchanging the
roles of $X$ and $Y$ if necessary, we may assume that infinitely many terms lie
in $X$. These terms form a subsequence in
$X$, which has a subsequence converging in $X$, and hence in $X \sqcup Y$, since
the inclusion of $X$ is continuous.

*If $X \sqcup Y$ is sequentially compact.* Let $(x_n)$ be a sequence in $X$. Some
subsequence converges in $X \sqcup Y$ to a point $z$. The open set $Y$ contains no
term of the sequence, so $z \in X$. Since $X$ carries the subspace topology of
$X \sqcup Y$, the subsequence converges to $z$ in $X$. Exchanging the roles of
$X$ and $Y$ gives the same for $Y$. $\blacksquare$
