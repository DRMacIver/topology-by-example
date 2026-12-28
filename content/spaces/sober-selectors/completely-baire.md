---
value: true
status: lean
lean: TopologyByExample.SoberSelectors.completelyBaire
---
Let $\mathcal F$ be a nonempty irreducible closed subset of $Y$.
Then $A=\bigcup\mathcal F$ is irreducible in $X$. Indeed, for open
$U,V$ meeting $A$, the sets $U^*,V^*$ both meet $\mathcal F$.
Their intersection meets $\mathcal F$, so $U\cap V$ meets $A$.
Thus $Q=\overline A$ is a point of $Y$. An open set $U^*$ contains
$Q$ exactly when it meets $\mathcal F$. In particular
$Q\in\mathcal F$ and $\overline{\{Q\}}=\mathcal F$.

Let $H$ be any nonempty closed subspace of $Y$. By
[Noetherianity](noetherian.md), $H$ is a finite union of nonempty
irreducible closed sets. Otherwise a minimal closed set failing this
would split into two proper closed subsets, each admitting such a
decomposition. Discard redundant terms in the finite union. Each
remaining term has nonempty interior in $H$, since the complement
in $H$ of the union of the other terms lies in it.

Given a nonempty relatively open set $W$ in $H$, take a term
$\mathcal F$ meeting $W$. Every dense open set in $H$ meets
$\mathcal F$ as well. Thus $W$ and all the dense open sets in $H$
contain the point $Q$ of $\mathcal F$ constructed above.
$\blacksquare$
