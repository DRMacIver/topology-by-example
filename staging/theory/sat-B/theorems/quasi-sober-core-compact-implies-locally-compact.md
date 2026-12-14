---
name: Quasi-sober core-compact spaces are locally compact
kind: implication
hypotheses: [quasi-sober, core-compact]
conclusion: locally-compact
status: lean
lean: TopologyByExample.SatB.locallyCompact_of_quasiSober_coreCompact
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) [core-compact](../properties/core-compact.md) space is
[locally compact](../properties/locally-compact.md).

## Proof

Let $X$ be quasi-sober and core-compact, and let $q : X \to X_0$ be the map onto its Kolmogorov quotient, the
space obtained by identifying topologically indistinguishable points. The map $q$ is continuous, surjective and
open, and every open set $U$ of $X$ is saturated: $q^{-1}(q(U)) = U$, because indistinguishable points lie in
the same open sets. Consequently $W \mapsto q^{-1}(W)$ is an isomorphism between the lattices of open sets of
$X_0$ and of $X$.

The space $X_0$ is core-compact. Indeed, take an open $U_0 \subseteq X_0$ and a point $q(x) \in U_0$. Core-compactness
of $X$ gives an open $V \ni x$ with $V \ll q^{-1}(U_0)$. Then $q(V)$ is open and contains $q(x)$. If $\mathcal U$ is
an open cover of $U_0$, then $\{q^{-1}(W) : W \in \mathcal U\}$ covers $q^{-1}(U_0)$, so finitely many of its members
cover $V$, and the corresponding finitely many members of $\mathcal U$ cover $q(V)$. Hence $q(V) \ll U_0$.

The space $X_0$ is quasi-sober. Let $S$ be a nonempty irreducible closed subset of $X_0$. The set $q^{-1}(S)$ is
closed, and it is irreducible: if open sets $u, v$ of $X$ meet it, then the open sets $q(u), q(v)$ meet $S$, so
they meet each other inside $S$, and saturation of $u$ and $v$ shows that $u \cap v$ meets $q^{-1}(S)$. Let $x$ be
a generic point of $q^{-1}(S)$. Then $q(x) \in S$, so $\overline{\{q(x)\}} \subseteq S$. Conversely, if $y = q(z) \in S$
then $z \in q^{-1}(S) = \overline{\{x\}}$, so by continuity $y \in \overline{\{q(x)\}}$. Thus $q(x)$ is a generic point
of $S$.

Since $X_0$ is quasi-sober and $T_0$, it is [sober](../properties/sober.md). A sober core-compact space is locally
compact, so $X_0$ is locally compact.

Finally, $X$ is locally compact. Let $x \in X$ and let $n$ be a neighbourhood of $x$, with interior $U$. Then
$q(U)$ is a neighbourhood of $q(x)$, so it contains a compact neighbourhood $s$ of $q(x)$. The set $q^{-1}(s)$ is
a neighbourhood of $x$ contained in $q^{-1}(q(U)) = U \subseteq n$. It is compact: an open cover $\{U_i\}$ of
$q^{-1}(s)$ yields the open cover $\{q(U_i)\}$ of $s$, which has a finite subcover, and saturation of each $U_i$
gives the corresponding finite subcover of $q^{-1}(s)$. $\blacksquare$
