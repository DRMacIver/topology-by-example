---
name: Corson compact spaces are hereditarily meta-Lindelöf (Yakovlev’s theorem)
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.corsonCompact_hereditarilyMetaLindelof
concerns:
  properties: [corson-compact, compact, t2]
references:
  - source: encyclopedia-general-topology
    locator: Corson compacta
---
## Statement

Every [Corson compact](../properties/corson-compact.md) space is hereditarily meta-Lindelöf: every open cover of every subspace admits a point-countable open refinement.

## Proof

Embed $X$ as a compact subspace of $\Sigma(\mathbb{R}^\Gamma)$ for an index set $\Gamma$, and proceed by transfinite induction on the cardinality $\kappa = |\Gamma|$. When $\kappa \le \aleph_0$, $X$ is second countable and hence hereditarily Lindelöf. For uncountable $\kappa$, fix an open set $U \subseteq X$; it suffices to cover $U$ by a point-countable family of open subsets of $X$ whose closures lie in $U$. Using the countable-support structure of $\Sigma(\mathbb{R}^\Gamma)$ and a closing-off recursion along $\kappa$, build an increasing continuous chain $(A_\alpha)_{\alpha < \kappa}$ of subsets of $\Gamma$ of cardinality strictly less than $\kappa$ whose union is $\Gamma$, such that every coordinate retraction $r_\alpha(x) = x \cdot \mathbf{1}_{A_\alpha}$ maps $X$ into $X$, and moreover every open set $U$ is reflected by the retractions in the sense that whenever $x \in U$, there is a finite coordinate pattern witnessing $x \in U$ whose support is captured once $A_\alpha$ catches the witness coordinates.

At each stage $\alpha$, the open set $V_\alpha = U \cap r_\alpha^{-1}(U)$ has the property that every $x \in U$ belongs to $V_\alpha$ for some least stage $\alpha$, and on the compact set $K_\alpha = r_\alpha(X) \subseteq \Sigma(\mathbb{R}^{A_\alpha})$ the inductive hypothesis provides a point-countable open cover $\mathcal{W}_\alpha$ of $U \cap K_\alpha$ with closures contained in $U$. Pulling back $\mathcal{W}_\alpha$ along $r_\alpha$ and intersecting with the set of points whose least retraction stage into $U$ is $\alpha$ yields a point-countable family of open sets covering $U$ with closures inside $U$. Since every open cover of a subspace $Y \subseteq X$ can be extended to an open family covering $U = \bigcup \mathcal{U}$, refining each member yields a point-countable open refinement on $Y$. $\blacksquare$
