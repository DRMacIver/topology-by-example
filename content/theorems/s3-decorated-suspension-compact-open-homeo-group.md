---
name: An $S_3$-decorated suspension has a compact-open topological homeomorphism group iff the space does
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: compact-open-homeo-group
status: lean
lean: TopologyByExample.DecoratedSuspension.compactOpenHomeoGroup_iff
---
## Statement

The [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$
has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md)
if and only if $X$ does.

## Proof

Restriction to the open subspace $X$ and the finite adjoined poset $P = \{p\} \sqcup V_3$
gives a group isomorphism
$\operatorname{Homeo}(S_{S_3}(X)) \cong \operatorname{Homeo}(X) \times \operatorname{Aut}(P)$
with $\operatorname{Aut}(P) \cong S_3$. Give $\operatorname{Homeo}(S_{S_3}(X))$ and
$\operatorname{Homeo}(X)$ the compact-open topology and $\operatorname{Aut}(P)$ the
discrete topology.

Restriction to $X$ is continuous because $X$ is an open subspace. For any
$\varphi \in \operatorname{Aut}(P)$, an order automorphism $\psi \in \operatorname{Aut}(P)$
satisfying $\varphi(a) \le \psi(a)$ for all $a \in P$ must equal $\varphi$ because $P$
is finite; hence the fibre over $\varphi$ is the finite intersection over $a \in P$ of the
subbasic open sets $\{h : h(a) \in X \cup \{b \in P : \varphi(a) \le b\}\}$, so the
projection to $\operatorname{Aut}(P)$ is continuous. Conversely, for fixed
$\varphi \in \operatorname{Aut}(P)$, any subbasic open set $\{g : g(K) \subseteq U\}$
either has $U$ meeting $P$ (hence $X \subseteq U$, so its preimage is empty or all of
$\operatorname{Homeo}(X)$) or has $U \subseteq X$ (giving empty preimage if $K$ meets $P$,
and $\{f : f(K) \subseteq U\}$ otherwise). Thus the isomorphism is a homeomorphism onto
$\operatorname{Homeo}(X) \times \operatorname{Aut}(P)$, so composition and inversion are
continuous on $\operatorname{Homeo}(S_{S_3}(X))$ if and only if they are continuous on
$\operatorname{Homeo}(X)$. $\blacksquare$
