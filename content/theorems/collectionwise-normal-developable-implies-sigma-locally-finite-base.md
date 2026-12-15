---
name: 'Developable collectionwise normal spaces have a σ-locally finite base'
kind: implication
hypotheses: [collectionwise-normal, developable]
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.SatK.sigmaLocallyFiniteBase_of_developable
---
## Statement

Every [developable](../properties/developable.md)
[collectionwise normal](../properties/collectionwise-normal.md) space has a
[σ-locally finite base](../properties/sigma-locally-finite-base.md). In fact the base can be chosen
σ-discrete, and no separation axiom beyond collectionwise normality is assumed.

## Proof

Let $(\mathcal G_n)$ be a development of $X$: each $\mathcal G_n$ is an open cover, and for every point $x$
and open $O \ni x$ some $n$ has $\operatorname{St}(x, \mathcal G_n) \subseteq O$. We show that every open
cover $\{U_\alpha : \alpha < \kappa\}$, indexed by a well-ordered set, has a σ-discrete open refinement.

Fix $n$ and put
$$H_{n,\alpha} = \{x : \operatorname{St}(x, \mathcal G_n) \subseteq U_\alpha\} \setminus \bigcup_{\beta<\alpha} U_\beta .$$
A member $G$ of $\mathcal G_n$ meets at most one $H_{n,\alpha}$: if $x \in G \cap H_{n,\alpha}$ and
$y \in G \cap H_{n,\gamma}$ with $\alpha < \gamma$, then $y \in G \subseteq \operatorname{St}(x,\mathcal G_n)
\subseteq U_\alpha$, contradicting $y \notin U_\alpha$. Since $\mathcal G_n$ covers $X$, it follows that the
family of closures $\{\overline{H_{n,\alpha}}\}_\alpha$ is discrete. Moreover
$\overline{H_{n,\alpha}} \subseteq U_\alpha$: a point $z$ of the closure lies in some $G \in \mathcal G_n$,
which meets $H_{n,\alpha}$ in a point $x$, so $z \in G \subseteq \operatorname{St}(x, \mathcal G_n) \subseteq U_\alpha$.
Finally the sets $H_{n,\alpha}$, over all $n$ and $\alpha$, cover $X$: for $x \in X$ take $\alpha$ least with
$x \in U_\alpha$ and $n$ with $\operatorname{St}(x,\mathcal G_n) \subseteq U_\alpha$.

By collectionwise normality choose pairwise disjoint open sets $E_\alpha \supseteq \overline{H_{n,\alpha}}$,
and replace $E_\alpha$ by $E_\alpha \cap U_\alpha$. The union $F$ of the discrete family of closed sets
$\overline{H_{n,\alpha}}$ is closed. Disjoint closed sets of a collectionwise normal space can be
separated, so there is an open $W \supseteq F$ with $\overline W \subseteq \bigcup_\alpha E_\alpha$.
The sets $D_{n,\alpha} = E_\alpha \cap W$ form a discrete family: a point outside $\overline W$ has the
neighbourhood $X \setminus \overline W$, which meets none of them, and a point of $\overline W$ lies in some
$E_\beta$, a neighbourhood meeting only $D_{n,\beta}$. They are open, $D_{n,\alpha} \subseteq U_\alpha$,
and $H_{n,\alpha} \subseteq D_{n,\alpha}$. So $\{D_{n,\alpha}\}_{n,\alpha}$ is a σ-discrete open
refinement of the cover.

For the base, apply this to each cover $\mathcal G_k$ to obtain a σ-discrete open refinement
$\mathcal R_k$, and let $\mathcal B = \bigcup_k \mathcal R_k$, which is σ-discrete. If $x \in O$ with $O$
open, choose $k$ with $\operatorname{St}(x, \mathcal G_k) \subseteq O$ and $V \in \mathcal R_k$ containing $x$. Then
$V \subseteq G$ for some $G \in \mathcal G_k$, and $G \ni x$, so $V \subseteq \operatorname{St}(x,\mathcal G_k) \subseteq O$.
Thus $\mathcal B$ is a base. A discrete family is locally finite, so $\mathcal B$ is a σ-locally finite base.
$\blacksquare$
