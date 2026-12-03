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

Let $X$ be a countable T₁ space, let $\mathcal{U}$ be an open cover of $X$, and choose an injection $f : X \to \mathbb{N}$. For each $x \in X$, pick $U_x \in \mathcal{U}$ with $x \in U_x$ and put
$$V_x = U_x \setminus \{y \in X : f(y) < f(x)\}.$$
Because $f$ is injective, the set $\{y \in X : f(y) < f(x)\}$ is finite; since $X$ is T₁, every finite set is closed, so $V_x$ is open. We have $x \in V_x \subseteq U_x$ for every $x \in X$, so $\{V_x : x \in X\}$ is an open refinement covering $X$. If $y \in V_x$, then $f(x) \le f(y)$; since $f$ is injective, only finitely many $x \in X$ satisfy $f(x) \le f(y)$. Thus the refinement is point-finite, and $X$ is metacompact. $\blacksquare$
