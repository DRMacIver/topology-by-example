---
name: 'Cofinite row ideals as increasing unions of Fréchet ideals when $\mathfrak b=\mathfrak d$'
kind: general
status: lean
lean: TopologyByExample.Alpha.RowGraphs.chain_iff
---
## Statement

Assume the [bounding and dominating numbers](bounding-dominating-splitting-numbers.md)
satisfy $\mathfrak b=\mathfrak d$. For a family
$B\subseteq\mathcal P(\mathbb N)$ the following are equivalent.

1. $B=\bigcup_{\xi<\mathfrak b}K_\xi$ for an increasing sequence
   of [Fréchet ideals](transversal-single-ideal.md), with repetitions
   and the full ideal allowed.
2. $B$ is the [family of bounded restrictions](alpha-row-restrictions.md)
   $\mathcal B(F)$ of some $F\subseteq\mathbb N^{\mathbb N}$.

## Proof

Choose a [dominating scale](transversal-fast-scale.md)
$(d_\xi)_{\xi<\mathfrak b}$ increasing under eventual domination.

*From the chain to bounds.* For each $E\in B$ choose $\eta(E)$
with $E\in K_{\eta(E)}$ and assign $g_E=d_{\eta(E)}$.
For any function $f$ choose $\xi$ with $f\le^*d_\xi$. Then
$$
 \{n\in E\mid g_E(n)<f(n)\}\in K_\xi
 \qquad(E\in B).
$$
Indeed, if $\eta(E)\le\xi$, already $E\in K_\xi$. Otherwise the
displayed set is finite. Since $K_\xi=K_\xi^{\perp\perp}$, the
double orthogonal of this family of sets lies in $K_\xi\subseteq B$.
The [assignment criterion](alpha-row-assignment.md) gives 2.

*From bounds to the chain.* For $B=\mathcal B(F)$ put
$$
 K_\xi=\bigl\{\{n\mid d_\xi(n)<f(n)\}\mid f\in F\bigr\}^\perp.
$$
Every orthogonal is a Fréchet ideal. Indeed,
$\mathcal A\subseteq\mathcal A^{\perp\perp}$ for all families,
so taking orthogonals gives
$\mathcal A^{\perp\perp\perp}\subseteq\mathcal A^\perp$, and the
reverse inclusion holds by the same general inclusion.
Membership in $K_\xi$ means $d_\xi$ bounds $F$ eventually on the
given set. The ideals increase with $\xi$ and exhaust $B$ because
the scale eventually dominates every possible bound. $\blacksquare$

The chain itself can be described by [uniform tests on its tails](alpha-row-tail-tests.md).
