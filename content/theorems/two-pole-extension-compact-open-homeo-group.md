---
name: A two-pole extension has a compact-open topological homeomorphism group iff the space does
kind: transfer
operator: two-pole-extension
rule: iff-all
property: compact-open-homeo-group
status: lean
lean: TopologyByExample.TwoPoleExtension.compactOpenHomeoGroup_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md)
if and only if $X$ does.

## Proof

Restricting to the [open subspace $X$](two-pole-extension-open-embedding.md) and to the
two poles gives a group isomorphism
$\operatorname{Homeo}(S(X)) \cong \operatorname{Homeo}(X) \times S_2$. Give
$\operatorname{Homeo}(S(X))$ and $\operatorname{Homeo}(X)$ the compact-open topology
and $S_2$ the discrete topology.

For compact $K \subseteq X$ and open $U \subseteq X$, the condition $h|_X(K) \subseteq U$
is equivalent to $h(K) \subseteq U$ in $S(X)$, so restriction to $X$ is continuous. For
each permutation $\sigma \in S_2$, the fibre over $\sigma$ is the finite intersection of
the subbasic open sets $\{h : h(p) \in X \cup \{\sigma(p)\}\}$ over both poles $p$, so
the pole-permutation map is continuous. Conversely, for fixed $\sigma \in S_2$, any
subbasic open set $\{g : g(K) \subseteq U\}$ either meets the poles in $U$ (so $X \subseteq U$,
making its preimage in $\operatorname{Homeo}(X)$ empty or all of $\operatorname{Homeo}(X)$)
or has $U \subseteq X$ (making its preimage empty if $K$ contains a pole, and
$\{f : f(K) \subseteq U\}$ otherwise). Thus the isomorphism is a homeomorphism onto
$\operatorname{Homeo}(X) \times S_2$, so composition and inversion are continuous on
$\operatorname{Homeo}(S(X))$ if and only if they are continuous on
$\operatorname{Homeo}(X)$. $\blacksquare$
