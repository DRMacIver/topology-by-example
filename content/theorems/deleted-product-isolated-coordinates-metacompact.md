---
name: Deleted products of spaces with at most one nonisolated point are metacompact
kind: general
status: lean
lean: TopologyByExample.metacompactSpace_deleted_prod_of_isolated
concerns:
  properties: [metacompact]
---
## Statement

Let $X$ and $Y$ be topological spaces, let $p \in X$ and $q \in Y$, and suppose that every point of $X \setminus \{p\}$ is isolated in $X$ and every point of $Y \setminus \{q\}$ is isolated in $Y$. Then $Z = (X \times Y) \setminus \{(p, q)\}$ is [metacompact](../properties/metacompact.md).

## Proof

Let $\mathcal{U}$ be an open cover of $Z$. For each $z = (x, y) \in Z$, pick $U_z \in \mathcal{U}$ containing $z$, and define $K_z \subseteq Z$ by:
- $K_z = X \times \{y\}$ if $x = p$ (in which case $y \ne q$, so $X \times \{y\} \subseteq Z$),
- $K_z = \{x\} \times Y$ if $x \ne p$ and $y = q$ (so $\{x\} \times Y \subseteq Z$),
- $K_z = \{z\}$ if $x \ne p$ and $y \ne q$.

Each $K_z$ is open in $Z$: in the first case $\{y\}$ is open in $Y$, in the second $\{x\}$ is open in $X$, and in the third both $\{x\}$ and $\{y\}$ are open. Put $V_z = U_z \cap K_z$. Then each $V_z$ is open in $Z$ with $z \in V_z \subseteq U_z$, so $\{V_z : z \in Z\}$ is an open refinement of $\mathcal{U}$.

Now let $w = (x, y) \in Z$. By the definition of $K_z$, we can have $w \in K_z$ only when $z = (p, y)$ (if $y \ne q$), $z = (x, q)$ (if $x \ne p$), or $z = (x, y)$. Thus $w$ belongs to at most three sets $V_z$, so the refinement is point-finite and $Z$ is metacompact. $\blacksquare$
