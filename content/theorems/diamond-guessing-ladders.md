---
name: Diamond gives a whole-ladder guessing system
kind: general
status: lean
lean: TopologyByExample.OrdinalCombinatorics.Diamond.guessing_ladders
references:
- {source: nyikos-1999-dowker, locator: "Section 1.2, p. 266"}
---
## Statement

Assume [diamond](../axioms/diamond.md). For every nonzero countable limit ordinal $\lambda < \omega_1$, there is a strictly increasing sequence $L_\lambda : \mathbb{N} \to \lambda$ cofinal in $\lambda$, such that every uncountable subset of $\omega_1$ contains the range of $L_\lambda$ for some $\lambda$.

## Proof

Fix a $\diamondsuit$-sequence $(D_\alpha)_{\alpha < \omega_1}$. Every cofinal subset $C$ of a nonzero countable limit ordinal $\lambda$ contains the range of a strictly increasing sequence cofinal in $\lambda$: enumerate $\lambda$ as $(\alpha_n)_{n \in \mathbb{N}}$ and choose inductively $\gamma_n \in C$ with $\gamma_n > \alpha_n$ and (for $n > 0$) $\gamma_n > \gamma_{n-1}$, which is possible because $\lambda$ is a limit ordinal and $C$ is cofinal in $\lambda$.

For each nonzero countable limit ordinal $\lambda < \omega_1$, if $D_\lambda$ is cofinal in $\lambda$, choose a strictly increasing cofinal sequence $L_\lambda : \mathbb{N} \to \lambda$ with values in $D_\lambda$; otherwise choose any strictly increasing sequence $L_\lambda : \mathbb{N} \to \lambda$ cofinal in $\lambda$.

Now let $S \subseteq \omega_1$ be uncountable, and let $E \subseteq \omega_1$ be the set of nonzero countable limit ordinals $\lambda < \omega_1$ in which $S \cap \lambda$ is cofinal. The set $E$ is closed in $\omega_1$ (a supremum of elements of $E$ is a nonzero limit ordinal in which $S$ is cofinal) and unbounded in $\omega_1$ (for any $\alpha < \omega_1$, since $S$ is unbounded in $\omega_1$, pick inductively $\alpha < s_0 < s_1 < \cdots$ in $S$; then $\sup_{n \in \mathbb{N}} s_n \in E$ lies above $\alpha$). Hence $E$ is club in $\omega_1$. By $\diamondsuit$, there is $\lambda \in E$ with $D_\lambda = S \cap \lambda$. Then $D_\lambda$ is cofinal in $\lambda$, so by construction the range of $L_\lambda$ is contained in $D_\lambda \subseteq S$. $\blacksquare$
