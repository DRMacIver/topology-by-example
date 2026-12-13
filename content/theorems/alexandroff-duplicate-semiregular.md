---
name: Semiregularity passes to an Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~arg1.semiregular, result.semiregular]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.semiregularSpace_of_base
---
## Statement

If $X$ is [semiregular](../properties/semiregular.md), then its
[Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is semiregular.

## Proof

Each outer singleton $\{o(x)\}$ is clopen in $D(X)$ and hence regular open. For an inner
point $i(x)$ and an open neighbourhood $W$ of $i(x)$, choose an open neighbourhood $U$ of
$x$ in $X$ and a finite set $F \subseteq X$ with $B(U, F) \subseteq W$. By semiregularity
of $X$, pick a regular open set $V \subseteq U$ containing $x$. Then $B(V, F)$ is an open
neighbourhood of $i(x)$ contained in $W$, and we show that $B(V, F)$ is regular open in
$D(X)$.

Since $B(V, F)$ is open, $B(V, F) \subseteq \operatorname{int}(\overline{B(V, F)})$.
Conversely, let $q \in \operatorname{int}(\overline{B(V, F)})$. If $q = o(y)$, then
$\{o(y)\}$ is open and meets $B(V, F)$, so $q \in B(V, F)$. If $q = i(y)$, then
$O = i^{-1}(\operatorname{int}(\overline{B(V, F)}))$ is an open neighbourhood of $y$ in
$X$. Every $z \in O$ satisfies $i(z) \in \overline{B(V, F)}$, so by continuity of $p$,
$z = p(i(z)) \in \overline{p[B(V, F)]} \subseteq \overline{V}$. Hence $O \subseteq \overline{V}$,
so $y \in \operatorname{int}(\overline{V}) = V$ and $i(y) \in B(V, F)$. Thus regular open
sets form a base for $D(X)$. $\blacksquare$
