---
name: An asymmetric suspension has a compact-open topological homeomorphism group iff the space does
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: compact-open-homeo-group
status: lean
lean: TopologyByExample.DecoratedSuspension.compactOpenHomeoGroup_iff
---
## Statement

The [asymmetric suspension](../operators/asymmetric-suspension.md)
$S_{\mathrm{asym}}(X)$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md)
if and only if $X$ does.

## Proof

Every self-homeomorphism of $S_{\mathrm{asym}}(X)$ fixes the three adjoined points and
restricts to a self-homeomorphism of the open subspace $X$, giving a group isomorphism
$\operatorname{Homeo}(S_{\mathrm{asym}}(X)) \cong \operatorname{Homeo}(X)$. For compact
$K \subseteq X$ and open $U \subseteq X$, $h|_X(K) \subseteq U$ is equivalent to
$h(K) \subseteq U$ in $S_{\mathrm{asym}}(X)$, so restriction is continuous. Conversely,
for any compact $K$ and open $U$ in $S_{\mathrm{asym}}(X)$, if $U$ contains an adjoined
point then $X \subseteq U$ and the condition $g(K) \subseteq U$ depends only on the
adjoined points in $K$; otherwise $U \subseteq X$, so the condition is impossible if $K$
meets the adjoined points and reduces to $f(K) \subseteq U$ otherwise. Hence the
isomorphism is a homeomorphism for the compact-open topology, so composition and
inversion are continuous on $\operatorname{Homeo}(S_{\mathrm{asym}}(X))$ if and only
if they are continuous on $\operatorname{Homeo}(X)$. $\blacksquare$
