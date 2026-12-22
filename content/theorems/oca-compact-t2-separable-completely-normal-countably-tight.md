---
name: Under $\mathsf{OCA}$, separable completely normal compact Hausdorff spaces are
  countably tight
kind: implication
hypotheses:
- compact
- t2
- separable
- completely-normal
conclusion: countable-tightness
status: lean
axioms:
- oca
lean: TopologyByExample.CompactHausdorff.oca_compact_t2_separable_completelyNormal_countablyTight
references:
- source: nyikos-soukup-velickovic-1995
  locator: Theorem 0.10 and Theorem 1.1, pp. 12–13
  note: equivalence with non-existence of completely normal gamma-N spaces and refutation
    under OCA
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [separable](../properties/separable.md) [completely normal](../properties/completely-normal.md) space is [countably tight](../properties/countable-tightness.md).

## Proof

Suppose for contradiction that a compact Hausdorff separable completely normal space $X$ fails countable tightness. By Arhangel’skiĭ’s free-sequence theorem, $X$ contains an $\omega_1$-free sequence $(x_\alpha)_{\alpha < \omega_1}$. Shifting past the countable dense set and collapsing each compact difference layer $F_\alpha \setminus \bigcup_{\beta < \alpha} F_\beta$ of the initial-segment closures $F_\alpha = \overline{\{x_\beta : \beta < \alpha\}}$ via a closed continuous surjection (which preserves complete normality) yields a compact Hausdorff separable completely normal space $Y$ containing a closed copy $e : \omega_1 + 1 \hookrightarrow Y$ disjoint from a countable dense sequence $(d_n)_{n \in \mathbb{N}}$.

Passing to the club of nonzero limit ordinals $\ell(\alpha) = \omega \cdot (1 + \alpha)$, complete normality produces at each nonzero limit $\lambda$ an infinite set $B \subseteq \mathbb{N}$ whose $d$-image converges exclusively to $e(\lambda)$ while avoiding any prescribed closed set missing $e(\lambda)$. A transfinite recursion along $\omega_1$—using these convergent sequences at successor stages and trimming stray accumulation points via complete normality at limit stages—constructs an increasing $\omega_1$-tower $A = (A_\alpha)_{\alpha < \omega_1}$ on $\mathbb{N}$ such that the map $\varphi : \gamma(A) \to Y$ sending $n \mapsto d_n$ and $\alpha \mapsto e(\ell(\alpha))$ is continuous and embeds $\omega_1$. Complete normality of $Y$ pulls back along $\varphi$ to show that $\gamma(A)$ is completely normal, contradicting the theorem that no $\gamma\mathbb{N}$-space is completely normal under $\mathsf{OCA}$. $\blacksquare$
