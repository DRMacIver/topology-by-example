---
name: Nonabelian homeomorphism groups and point stabilizers in disconnected spaces
kind: implication
hypotheses: [~connected, ~homeomorphism-fixed-point-property, ~abelian-homeomorphism-group]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.of_nonabelian
---
## Statement

Suppose $X$ is [disconnected](../properties/connected.md) and admits a
[fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md).
If its [homeomorphism group is nonabelian](../properties/abelian-homeomorphism-group.md),
then $X$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Suppose $x$ has trivial stabilizer. Take a nonempty clopen set $U$ missing
$x$ and a fixed-point-free homeomorphism $f$. If the orbit of $x$ misses
$U$, then $f[U]\subseteq U$. Indeed, if $A=U\setminus f^{-1}[U]$ were
nonempty, swapping the disjoint clopen sets $A$ and $f[A]$ by $f$ and
$f^{-1}$ and fixing all remaining points would give a nonidentity
homeomorphism fixing $x$. But $U$ meets each orbit
[at most once](trivial-stabilizer-clopen-orbit-intersection.md), so
$f[U]\subseteq U$ would force $f$ to fix every point of $U$.

Thus some homeomorphism carries $x$ into $U$. By the
[clopen partition lemma](trivial-stabilizer-crossing-clopen.md), the group
has order two and hence is abelian, a contradiction. $\blacksquare$
