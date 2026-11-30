---
name: A closed extension is sequentially compact iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: sequentially-compact
status: lean
lean: TopologyByExample.ClosedExtension.seqCompactSpace_iff
---
## Statement

$X^+$ is [sequentially compact](../properties/sequentially-compact.md) if and only
if $X$ is sequentially compact.

## Proof

By the theorem that [a space is a closed subspace of its closed extension](closed-extension-closed-subspace.md), $X$ carries the subspace topology of $X^+$, so
a sequence in $X$ converges to a point $x \in X$ in $X$ exactly when it converges
to $x$ in $X^+$.

*If $X$ is sequentially compact.* Let $(z_k)$ be a sequence in $X^+$. If
$z_k = p$ for infinitely many $k$, those terms form a constant subsequence, which
converges to $p$. Otherwise all but finitely many terms lie in $X$; they form a
sequence in $X$, which has a subsequence converging in $X$, and hence in $X^+$.

*If $X^+$ is sequentially compact.* Let $(x_k)$ be a sequence in $X$. Some
subsequence converges in $X^+$ to a point $z$. The point $z$ is not $p$, since
$\{p\}$ is an open neighbourhood of $p$ containing no term of the sequence. So
$z \in X$, and the subsequence converges to $z$ in $X$. $\blacksquare$
