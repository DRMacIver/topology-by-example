---
name: Finite approximation inside a small compact set in the Scott topology
kind: general
concerns:
  properties: [scott, compact, cardinality-less-than-c]
status: lean
lean: TopologyByExample.SmallScott.finite_approximation
references:
  - {source: he-zhang-2026-scott, locator: "Lemma 4.1", note: "The subsequence lower bound."}
---
## Statement

Let $X$ have the [Scott topology](../properties/scott.md), and write
$\uparrow M$ for the upward closure of $M$ in the
[specialisation preorder](../glossary/specialisation-preorder.md).
If $M,K\subseteq X$ are compact,
[$|M|<\mathfrak{c}$](../properties/cardinality-less-than-c.md) and
$K\subseteq\operatorname{int}(\uparrow M)$, then $K\subseteq\uparrow T$
for some finite $T\subseteq M$.

## Proof

For each $y\in K$ let $F_y=\overline{\{y\}}$, the set of points below $y$.
Let $(y_n)$ be a sequence in $K$. The
[subsequence lower bound for Scott spaces](second-countable-locally-compact-scott-d-space-implies-sober.md)
uses only the Scott topology, the compactness of $K$ and an open set
containing $K$. It gives a point $d\in\operatorname{int}(\uparrow M)$ below
infinitely many terms. There is an $m\in M$ with $m\le d$, so $m$ belongs to infinitely
many of the $F_{y_n}$. The
[finite transversal theorem](small-compact-finite-transversal.md)
gives a finite $T\subseteq M$ meeting every $F_y$. Thus every $y\in K$
lies above a member of $T$. $\blacksquare$
