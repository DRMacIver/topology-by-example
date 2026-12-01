---
name: Countable T₁ spaces are metacompact
kind: implication
hypotheses: [countable, t1]
conclusion: metacompact
status: lean
lean: TopologyByExample.metacompactSpace_of_countable_of_t1Space
---
## Statement

Every [countable](../properties/countable.md) [T₁](../properties/t1.md) space
is [metacompact](../properties/metacompact.md).

## Proof

Let $\mathcal U$ be an open cover of $X$ and assign distinct natural numbers
$f(x)$ to the points of $X$. For each $x$, choose a member $U_x$ containing
$x$ and put
$$
V_x=U_x\setminus\{y\in X:f(y)<f(x)\}.
$$
The points removed from $U_x$ form a finite set, which is closed because $X$
is T₁. Thus $V_x$ is open. Since $x\in V_x\subseteq U_x$, these sets form
an open refinement covering $X$. If $y\in V_x$, then $f(x)\le f(y)$.
Only finitely many $x$ satisfy this inequality, so the refinement is
point finite. $\blacksquare$
