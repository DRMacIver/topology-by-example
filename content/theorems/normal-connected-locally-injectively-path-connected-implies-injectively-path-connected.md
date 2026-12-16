---
name: Normal connected locally injectively path connected spaces are injectively path connected
kind: implication
hypotheses: [normal, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_of_normal_preconnected_locally
---
## Statement

Every [normal](../properties/normal.md), [connected](../properties/connected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md) space is
[injectively path connected](../properties/injectively-path-connected.md).

## Proof

Write $x \sim y$ if $x = y$ or there exists an injective continuous path $\gamma : [0, 1] \to X$
from $x$ to $y$. Clearly $\sim$ is reflexive and symmetric, and if
$\overline{\{x\}} \cap \overline{\{y\}}$ contains a point $z$, then any open injectively path connected
neighbourhood $V$ of $z$ contains both $x$ and $y$, so $x \sim y$.

We first prove a splicing lemma: if $\alpha : [0, 1] \to X$ is an injective path from $x$ to $w$,
$\beta : [0, 1] \to X$ is an injective path from $w$ to $w'$, and neither
$\overline{\{x\}} \cap \overline{\{\beta(s)\}}$ nor
$\overline{\{\alpha(t)\}} \cap \overline{\{w'\}}$ is ever nonempty, then $x \sim w'$. By
normality and Urysohn's lemma, any two points with disjoint closures lie in open sets whose
closures are disjoint; hence
$$F = \{(t, s) \in [0, 1]^2 : \overline{\{\alpha(t)\}} \cap \overline{\{\beta(s)\}} \ne \emptyset\}$$
is closed in $[0, 1]^2$, and nonempty since $(1, 0) \in F$. Let $t_0$ be the least first
coordinate in $F$ (so $t_0 > 0$), let $s_0$ be the greatest $s$ with $(t_0, s) \in F$ (so
$s_0 < 1$), and choose $z \in \overline{\{\alpha(t_0)\}} \cap \overline{\{\beta(s_0)\}}$. Define
$\gamma : [0, 1] \to X$ by $\gamma(u) = \alpha(2u t_0)$ for $u < 1/2$, $\gamma(1/2) = z$, and
$\gamma(u) = \beta(s_0 + (2u - 1)(1 - s_0))$ for $u > 1/2$. Because every open neighbourhood of
$z$ contains both $\alpha(t_0)$ and $\beta(s_0)$, $\gamma$ is continuous at $1/2$ as well as on
$[0, 1/2)$ and $(1/2, 1]$. Minimality of $t_0$ and maximality of $s_0$ ensure that $\gamma$ is
injective, giving an injective path from $x$ to $w'$.

We next show that $\sim$ is transitive. Given $x \sim w$ and $w \sim w'$ with $x \ne w'$, we may
assume $\overline{\{x\}} \cap \overline{\{w'\}} = \emptyset$ and take injective paths $\alpha$ from
$x$ to $w$ and $\beta$ from $w$ to $w'$. By Urysohn's lemma, choose a continuous function
$f : X \to \mathbb{R}$ taking the value $0$ on $\overline{\{x\}}$ and $1$ on $\overline{\{w'\}}$.
Let $S_0 = \{s \in [0, 1] : \overline{\{x\}} \cap \overline{\{\beta(s)\}} \ne \emptyset\}$, which
is closed. If $S_0$ is nonempty, let $s_0 = \max S_0 < 1$, pick
$z_0 \in \overline{\{x\}} \cap \overline{\{\beta(s_0)\}}$, and take an open injectively path connected
neighbourhood $V_0 \subseteq f^{-1}((-\infty, 1/3))$ of $z_0$. Then $x, \beta(s_0) \in V_0$, so
some $s_2 \in (s_0, 1)$ satisfies $\beta(s_2) \in V_0$; joining $x$ to $\beta(s_2)$ by an injective path
$\eta$ inside $V_0$ and applying the splicing lemma to $\eta$ and $\beta|_{[s_2, 1]}$ yields
$x \sim w'$. If $S_0$ is empty, let
$T_1 = \{t \in [0, 1] : \overline{\{\alpha(t)\}} \cap \overline{\{w'\}} \ne \emptyset\}$: if
$T_1$ is empty the splicing lemma applies directly to $\alpha$ and $\beta$, while if $T_1$ is
nonempty the symmetric construction around $t_1 = \min T_1 > 0$ inside $f^{-1}((2/3, \infty))$
applies the splicing lemma to $\alpha|_{[0, t_2]}$ and an injective path from $\alpha(t_2)$ to $w'$.

Finally, fix $x \in X$ and put $C = \{z \in X : x \sim z\}$. By local injective path connectedness and
transitivity of $\sim$, both $C$ and $X \setminus C$ are open in $X$. Since $x \in C$ and $X$ is
connected, $C = X$, so $X$ is injectively path connected. $\blacksquare$
