---
name: Homeomorphisms that do not shrink compact open sets form a topological group
kind: general
status: lean
lean: TopologyByExample.compactOpenHomeoGroup
concerns:
  properties: [compact-open-homeo-group, locally-compact, zero-dimensional]
---
## Statement

Let $X$ be a [locally compact](../properties/locally-compact.md) [zero-dimensional](../properties/zero-dimensional.md)
[Hausdorff](../properties/t2.md) space. Suppose that $h(C)=C$ for every homeomorphism $h$ of $X$ and every compact open set
$C\subseteq X$ with $h(C)\subseteq C$. Then $X$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Composition is continuous for every locally compact Hausdorff space. For if $g(f(C))\subseteq U$ with $C$ compact and $U$ open, then there is an
open set $V$ with compact closure such that $f(C)\subseteq V$ and $g(\overline V)\subseteq U$. If $f'(C)\subseteq V$ and $g'(\overline V)\subseteq U$, then
$g'(f'(C))\subseteq U$.

For inversion let $f$ be a homeomorphism with $f^{-1}(C)\subseteq U$, where $C$ is compact and $U$ is open. Every point of $f^{-1}(C)$ has a compact open neighbourhood contained
in $U$. Finitely many of them cover $f^{-1}(C)$. Their union $D$ is compact and open with
$$
f^{-1}(C)\subseteq D\subseteq U .
$$
The set of all homeomorphisms $g$ with $g(D)\subseteq f(D)$ is a neighbourhood of $f$. For such a $g$ the
homeomorphism $f^{-1}g$ maps $D$ into $D$. By hypothesis $f^{-1}g(D)=D$, so $g(D)=f(D)\supseteq C$. Hence
$g^{-1}(C)\subseteq D\subseteq U$. $\blacksquare$
