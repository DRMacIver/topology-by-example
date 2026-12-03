---
name: Closed images of spaces with point-finite neighbourhood assignments
kind: general
status: lean
lean: TopologyByExample.metacompactSpace_of_closed_image_of_pointFinite_neighbourhoods
concerns:
  properties: [metacompact]
---
## Statement

Suppose each $x \in X$ is assigned an open neighbourhood $A_x \subseteq X$ such that each point of $X$ belongs to $A_x$ for only finitely many $x \in X$. If $q : X \to Y$ is a closed surjection, then $Y$ is [metacompact](../properties/metacompact.md).

## Proof

For each $y \in Y$, put $O_y = \bigcup_{x \in q^{-1}(\{y\})} A_x$. Then $O_y$ is open in $X$ and contains the entire fibre $q^{-1}(\{y\})$. Since $q$ is a closed map, the set
$$B_y = Y \setminus q(X \setminus O_y)$$
is open in $Y$; moreover $y \in B_y$ because $q^{-1}(\{y\}) \subseteq O_y$.

To see that every $z \in Y$ belongs to $B_y$ for only finitely many $y \in Y$, choose $w \in q^{-1}(\{z\})$ using surjectivity of $q$. Whenever $z \in B_y$, we have $q(w) = z \notin q(X \setminus O_y)$, so $w \in O_y$, and therefore $w \in A_x$ for some $x \in X$ with $q(x) = y$. Because $w \in A_x$ holds for only finitely many $x \in X$, only finitely many values $y = q(x)$ can occur.

Now let $\mathcal{U}$ be any open cover of $Y$. For each $y \in Y$, pick $U_y \in \mathcal{U}$ containing $y$ and set $W_y = B_y \cap U_y$. Then $\{W_y : y \in Y\}$ is an open cover of $Y$ refining $\mathcal{U}$, and since each $z \in Y$ belongs to $B_y$ for only finitely many indices $y$, this refinement is point finite. $\blacksquare$
