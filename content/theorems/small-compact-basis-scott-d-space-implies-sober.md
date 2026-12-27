---
name: Sobriety from small compact generators of neighbourhoods
kind: general
concerns:
  properties: [scott, d-space, compact, cardinality-less-than-c, sober]
status: lean
lean: TopologyByExample.SmallScott.soberSpace_of_basis
references:
  - {source: he-2026-locally-compact-dcpo, locator: "Lemma 5.1 and Theorem 5.2, pp. 15–16", note: "The corresponding criterion for countable generating sets, and the dense directed subset argument."}
---
## Statement

Let $X$ be a [$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md), and write $\uparrow M$ for
the upward closure of $M$ in the
[specialisation order](../glossary/specialisation-preorder.md).
If for every open neighbourhood $U$ of each $x\in X$ there is a compact
$M\subseteq U$ with [$|M|<\mathfrak{c}$](../properties/cardinality-less-than-c.md)
and $x\in\operatorname{int}(\uparrow M)$, then $X$ is
[sober](../properties/sober.md).

## Proof

*Finite generators.* Given $x,U,M$ as in the hypothesis, apply it again
inside $\operatorname{int}(\uparrow M)$ to obtain a compact $N$ there
with $x\in\operatorname{int}(\uparrow N)$. Every open set is upward
closed, so $\uparrow N\subseteq\operatorname{int}(\uparrow M)$.
Also $\uparrow N$ is compact, since any open sets covering $N$ cover
$\uparrow N$. By
[finite approximation](small-compact-scott-finite-approximation.md)
there is a finite $T\subseteq M$ with $\uparrow N\subseteq\uparrow T$.
Thus $T\subseteq U$ and $x\in\operatorname{int}(\uparrow T)$.

*Sobriety.* The
[maximal upper set argument](countable-core-compact-scott-d-space-implies-sober.md)
now applies. Its use of countability and core-compactness is precisely
to obtain such a finite $T$ for each $x$ and $U$. It gives a dense
directed subset $D$ of each nonempty
[irreducible closed set](../glossary/irreducible-closed-set.md) $A$.
In a $d$-space the supremum $s$ of $D$ belongs to $\overline{D}=A$.
Since $D\subseteq\overline{\{s\}}$, we have $\overline{\{s\}}=A$.
This generic point is unique because a $d$-space is T₀. $\blacksquare$
