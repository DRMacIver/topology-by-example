---
name: Point stabilizers in disconnected spaces admitting a fixed-point-free homeomorphism
kind: implication
hypotheses: [~connected, ~homeomorphism-fixed-point-property, ~finite-homeomorphism-group]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.of_not_hfpp
---
## Statement

Suppose $X$ is [disconnected](../properties/connected.md) and admits
a [fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md).
If its [homeomorphism group is infinite](../properties/finite-homeomorphism-group.md),
then $X$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Suppose $x$ has trivial stabilizer and take a nonempty clopen set $U$
missing $x$. Since the group is infinite,
[no homeomorphism carries $x$ into $U$](trivial-stabilizer-crossing-clopen.md).

Take any homeomorphism $g$ of $X$. If $A=U\setminus g^{-1}[U]$ were
nonempty, swapping $A$ and $g[A]$ by $g$ and $g^{-1}$ and fixing
the remaining points would give a nonidentity homeomorphism. It would
fix $x$, since $x,g^{-1}(x)\notin U$. Thus $g[U]\subseteq U$.
By the [clopen set lemma](trivial-stabilizer-clopen-orbit-intersection.md),
$g$ fixes $U$ pointwise. This contradicts the existence of a
fixed-point-free homeomorphism. $\blacksquare$
