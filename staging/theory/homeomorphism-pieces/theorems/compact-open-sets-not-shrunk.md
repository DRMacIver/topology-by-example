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
space. Suppose that $h(C)=C$ for every homeomorphism $h$ of $X$ and every compact open set
$C\subseteq X$ with $h(C)\subseteq C$. Then $X$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Composition is continuous for every locally compact space. For let $g(f(C))\subseteq U$ with $C$ compact and $U$ open. Every point of the compact set $f(C)$ has a compact neighbourhood contained in the open set $g^{-1}(U)$, and the interiors of finitely many of these cover $f(C)$. Let $L$ be the union of these finitely many compact sets, and let $V$ be its interior.
Then $f(C)\subseteq V$ and $g(L)\subseteq U$. If $f'(C)\subseteq V$ and $g'(L)\subseteq U$, then $g'(f'(C))\subseteq U$.

For inversion let $f$ be a homeomorphism with $f^{-1}(C)\subseteq U$, where $C$ is compact and $U$ is open. Every point of $f^{-1}(C)$ has a compact neighbourhood contained
in $U$, and this contains an open and closed neighbourhood of the point, which is compact. Finitely many of them cover $f^{-1}(C)$. Their union $D$ is compact and open with
$$
f^{-1}(C)\subseteq D\subseteq U .
$$
The set of all homeomorphisms $g$ with $g(D)\subseteq f(D)$ is a neighbourhood of $f$. For such a $g$ the
homeomorphism $f^{-1}g$ maps $D$ into $D$. By hypothesis $f^{-1}g(D)=D$, so $g(D)=f(D)\supseteq C$. Hence
$g^{-1}(C)\subseteq D\subseteq U$. $\blacksquare$
