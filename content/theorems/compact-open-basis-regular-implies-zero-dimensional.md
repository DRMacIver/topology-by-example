---
name: Every regular space with a basis of compact open sets is zero-dimensional
kind: implication
hypotheses: [compact-open-basis, regular]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.SampleTrivialResolutions.zeroDimensional_of_prespectral_regular
---
## Statement

Every [regular](../properties/regular.md) space that [has a basis of compact open sets](../properties/compact-open-basis.md) is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Let $K$ be a compact open subset of a regular space $X$. For any $y \notin K$ and any $x \in K$, regularity separates $x$ from the closed set $K^c$ by disjoint open sets $U_x \ni x$ and $V_x \supseteq K^c$ (in particular $y \in V_x$). Covering $K$ by finitely many $U_{x_1}, \dots, U_{x_n}$, the finite intersection $\bigcap_{i=1}^n V_{x_i}$ is an open neighbourhood of $y$ disjoint from $K$. Hence $K$ is closed and therefore clopen, so the basis of compact open sets is a basis of clopen sets. $\blacksquare$
