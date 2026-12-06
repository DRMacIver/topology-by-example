---
name: Connected linearly orderable Corson compact spaces are separable
kind: implication
hypotheses:
- corson-compact
- connected
- linearly-orderable
conclusion: separable
status: lean
lean: TopologyByExample.CompactHausdorff.corsonCompact_preconnected_linearlyOrderable_separable
---
## Statement

Every [connected](../properties/connected.md) [linearly orderable](../properties/linearly-orderable.md) [Corson compact](../properties/corson-compact.md) space is [separable](../properties/separable.md).

## Proof

If $X$ is empty it is trivially separable. Otherwise fix a linear order on $X$ generating its topology and an embedding $e : X \to \Sigma(\mathbb{R}^\Gamma)$ into a $\Sigma$-product of real lines. Since $X$ is compact and nonempty, it has a least element $\bot$ and a greatest element $\top$.

Construct an increasing sequence $S_0 \subseteq S_1 \subseteq \cdots$ of countable subsets of $X$ as follows. Put $S_0 = \{\bot, \top\}$. Given $S_n$, the set of coordinates $J_n = \bigcup_{x \in S_n} \operatorname{supp}(e(x)) \subseteq \Gamma$ is countable, so the projection $\pi_n : X \to \mathbb{R}^{J_n}$ defined by $\pi_n(x) = e(x)\restriction_{J_n}$ has a second-countable, hence hereditarily separable, image; choose a countable set $S_{n+1} \supseteq S_n$ such that $\pi_n(S_{n+1})$ is dense in $\pi_n(X)$. Let $D = \bigcup_{n=0}^\infty S_n$, $J = \bigcup_{n=0}^\infty J_n$, and $M = \overline{D} \subseteq X$. Then $D$ and $J$ are countable, and every coordinate $\gamma \notin J$ vanishes identically on $D$ and hence on $M$ by continuity.

Therefore the restriction of $\pi_J : X \to \mathbb{R}^J$ to $M$ is injective on the compact Hausdorff space $M$, hence an embedding. Moreover, $\pi_J(D)$ is dense in $\pi_J(X)$ because every basic open neighbourhood of $\pi_J(x)$ depends on finitely many coordinates, all lying in some $J_n$, and meets $\pi_n(S_{n+1})$. Since $\pi_J(M)$ is compact and contains $\pi_J(D)$, we obtain $\pi_J(M) = \pi_J(X)$. Composing $\pi_J$ with the inverse of $\pi_J\restriction_M$ gives a continuous retraction $r : X \to M$, so $M$ is connected. Because $M$ is a connected subset of the linearly ordered space $X$ containing both $\bot$ and $\top$, every point $x \in X \setminus M$ would separate $M$ into $\{y \in M : y < x\}$ and $\{y \in M : x < y\}$, a contradiction. Thus $\overline{D} = M = X$, and $X$ is separable. $\blacksquare$
