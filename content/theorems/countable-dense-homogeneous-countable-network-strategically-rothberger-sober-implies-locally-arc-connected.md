---
name: Sober strategically Rothberger countable dense homogeneous spaces with a countable network are locally arc-connected
kind: implication
hypotheses:
  - countable-dense-homogeneous
  - countable-network
  - sober
  - strategically-rothberger
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.locallyArcConnected_of_cdh_countableNetwork_strategicallyRothberger_sober
lean_proof: "@TopologyByExample.locallyArcConnected_of_cdh_countableNetwork_strategicallyRothberger_sober _ _ inferInstance inferInstance inferInstance h4"
---
## Statement

Every [countable dense homogeneous](../properties/countable-dense-homogeneous.md), [sober](../properties/sober.md), [strategically Rothberger](../properties/strategically-rothberger.md) space with a [countable network](../properties/countable-network.md) is [locally arc-connected](../properties/locally-arc-connected.md).

## Proof

Because $X$ has a countable network, it is [hereditarily separable](countable-network-implies-hereditarily-separable.md) and [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md). In particular, $X$ is separable, and because [separable countable dense homogeneous spaces are T₁](separable-cdh-implies-t1.md), $X$ is T₁.

If $X$ is countable, then countable dense homogeneity forces $X$ to be discrete: if some singleton $\{x\}$ were not open, then $X \setminus \{x\}$ would be countable and dense, so an autohomeomorphism mapping $X$ onto $X \setminus \{x\}$ would contradict surjectivity. Every discrete space is locally arc-connected.

Suppose for a contradiction that $X$ is not locally arc-connected; then $X$ is uncountable. We first show that every homeomorphism-invariant subset $A \subseteq X$ is clopen. If $A$ is nonempty and had empty interior, then $X \setminus A$ would be dense; by hereditary separability, choose a countable dense subset $D \subseteq X \setminus A$ and a point $a \in A$. Then $D \cup \{a\}$ is countable and dense, so countable dense homogeneity supplies an autohomeomorphism mapping $D$ onto $D \cup \{a\}$, contradicting the invariance of $A$. Thus every nonempty invariant set has nonempty interior. Applying this to the invariant set $A \setminus \operatorname{int}(A)$ shows that $A$ is open, and applying the same argument to $X \setminus A$ shows that $A$ is closed.

In particular, every homeomorphism orbit of $X$ is clopen. A countable dense subset of $X$ meets every nonempty orbit, so there are only countably many orbits. Since $X$ is uncountable, some orbit $O = O(x_0)$ is uncountable. Then $O$ is nonempty, closed in $X$, homogeneous, and inherits a countable network (hence hereditary separability and hereditary Lindelöfness). It also inherits countable dense homogeneity (fix a countable dense subset $E \subseteq X \setminus O$ and extend countable dense subsets of $O$ by $E$) and the strategic Rothberger property. For the latter, lift an open
cover of $O$ to one of $X$ by replacing each member $U$ with
$U\cup(X\setminus O)$. These are open since $O$ is clopen. Intersect
the strategy's reply with $O$ to recover an actual member of the given
cover. The replies cover $O$ because the lifted replies cover $X$.

Moreover, $O$ has no isolated points: by homogeneity, one isolated point would make $O$ discrete, hence countable since $O$ is separable.

For $x \in O$, define the contact set $\operatorname{contacts}(x) = \{y \in O : \text{for every open } U \subseteq O,\; x \in U \implies y \in \overline{U}\}$. Equivalently, $y \in \operatorname{contacts}(x)$ if and only if no disjoint open subsets of $O$ separate $x$ and $y$; this relation is symmetric and invariant under every autohomeomorphism of $O$.

We construct a countable subset $C_0 \subseteq O$ such that $O = \bigcup_{x \in C_0} \operatorname{contacts}(x)$. For any function $R$ choosing one member $R(\mathcal{U}) \in \mathcal{U}$ from each open cover $\mathcal{U}$ of $O$, there exists a pivot $p \in O$ such that every open neighbourhood of $p$ contains $R(\mathcal{U})$ for some open cover $\mathcal{U}$ (otherwise each $x \in O$ has an open neighbourhood $V_x$ containing no $R(\mathcal{U})$, and applying $R$ to $\{V_x : x \in O\}$ gives a contradiction). Because $O \setminus \operatorname{contacts}(p)$ is covered by the open sets $O \setminus \overline{U}$ as $U$ ranges over open neighbourhoods of $p$, hereditary Lindelöfness supplies countably many open neighbourhoods $(V_k)_{k \in \mathbb{N}}$ of $p$ with $\bigcap_k V_k \subseteq \operatorname{contacts}(p)$, and choosing open covers $\mathcal{U}_k$ with $R(\mathcal{U}_k) \subseteq V_k$ ensures that every $y \notin \operatorname{contacts}(p)$ misses some $R(\mathcal{U}_k)$. Iterating this step along the winning strategy in the Rothberger game builds a countable tree indexed by finite sequences of natural numbers whose pivot sets $\operatorname{contacts}(p_\ell)$ cover $O$ (if some $y \in O$ lay outside all of them, following the missed covers would produce a legal play where the strategy fails to cover $y$).

Next, $\operatorname{int}(\operatorname{contacts}(z))$ is nonempty for every $z \in O$. Fix a countable dense subset $D_0 \subseteq O$ and set $D_1 = C_0 \cup D_0$. For any countable dense subset $E \subseteq O$, countable dense homogeneity gives an autohomeomorphism $h$ of $O$ with $h(D_1) = E$; choosing $x \in C_0$ with $h^{-1}(z) \in \operatorname{contacts}(x)$ gives $h(x) \in E \cap \operatorname{contacts}(z)$. If $\operatorname{int}(\operatorname{contacts}(z))$ were empty, then $O \setminus \operatorname{contacts}(z)$ would be dense, and hereditary separability would supply a countable dense subset $E \subseteq O \setminus \operatorname{contacts}(z)$, a contradiction.

Fix $y = x_0 \in O$ and define $S(y) = \{x \in O : x \ne y \text{ and } y \in \operatorname{int}(\operatorname{contacts}(x))\}$. Because $O$ has no isolated points and $\operatorname{int}(\operatorname{contacts}(y))$ is a nonempty open set, it contains some $x \ne y$.
Then $y\in S(x)$. A homeomorphism carrying $x$ to any $v\in O$ sends
$y$ into $S(v)$, so all these sets are nonempty. We claim that $V = \operatorname{int}(S(y))$ is nonempty. If not, then $O \setminus S(y)$ is dense; pick a countable dense subset $E_0 \subseteq O \setminus S(y)$ and put $E_1 = E_0 \cup \{y\}$, which is disjoint from $S(y)$. Choose one point $p(v) \in S(v)$ for each $v \in O$ and close $E_1$ under $p$ in $\omega$ steps to obtain a countable dense subset $E_2 \supseteq E_1$. By countable dense homogeneity, take an autohomeomorphism $e$ of $O$ with $e(E_1) = E_2$. Then $p(e(y)) \in E_2 = e(E_1)$, so $e^{-1}(p(e(y))) \in E_1 \cap S(y)$, a contradiction.

Take two nonempty relatively open subsets $W_1,W_2$ of $V$, with
$x_i\in W_i$. Both sets are open in $O$ since $V$ is open. By the
definition of $S(y)$ the open set
$$
G=\operatorname{int}(\operatorname{contacts}(x_1))\cap
  \operatorname{int}(\operatorname{contacts}(x_2))
$$
contains $y$. Since $y\in\operatorname{contacts}(x_1)\subseteq\overline{W_1}$,
choose $w\in G\cap W_1$. Then
$w\in\operatorname{contacts}(x_2)\subseteq\overline{W_2}$.
Thus $W_1$ meets $W_2$, proving that $V$ is irreducible.

Viewing $V$ inside $X$ (where it is open since $O$ is open), its closure $\overline{V}$ is closed and irreducible. By sobriety of $X$, $\overline{V} = \overline{\{z\}}$ for some $z \in X$; by T₁, $\overline{V} = \{z\}$, so the nonempty open set $V \subseteq O$ is a singleton, contradicting that $O$ has no isolated points. $\blacksquare$
