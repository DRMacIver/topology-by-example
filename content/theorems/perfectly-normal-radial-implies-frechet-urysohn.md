---
name: "Perfectly normal, Radial implies Fr\u00e9chet\u2013Urysohn"
kind: implication
hypotheses: [perfectly-normal, radial]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md) [radial](../properties/radial.md) space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $X$ be perfectly normal and radial, let $A \subseteq X$, and let $x \in \overline{A}$. A
[perfectly normal space is R₀](perfectly-normal-implies-r0.md). So if some $a \in A$ lies in
$\overline{\{x\}}$, then $x \in \overline{\{a\}}$, every open set containing $x$ contains $a$,
and the constant sequence with value $a$ converges to $x$.

Suppose now that $A$ misses $\overline{\{x\}}$. Write
$\overline{\{x\}} = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ open, and let
$(x_\alpha)_{\alpha < \kappa}$ be a transfinite sequence of points of $A$ converging to $x$.
For each $n$ choose $\beta_n < \kappa$ such that $x_\alpha \in U_n$ whenever
$\beta_n \le \alpha < \kappa$. No $\alpha < \kappa$ satisfies $\alpha \ge \beta_n$ for every $n$,
since then $x_\alpha$ would lie in $A \cap \bigcap_n U_n = A \cap \overline{\{x\}} = \emptyset$.
So for every $\alpha < \kappa$ there is an $n$ with $\beta_n > \alpha$.

Put $\gamma_n = \max(\beta_0, \dots, \beta_n)$. We show that the sequence
$(x_{\gamma_n})_{n \in \mathbb{N}}$ converges to $x$. Let $G$ be an open set containing $x$, and
choose $\beta < \kappa$ such that $x_\alpha \in G$ whenever $\beta \le \alpha < \kappa$. There is
an $m$ with $\beta_m > \beta$, and then $\gamma_n \ge \beta_m > \beta$ and $x_{\gamma_n} \in G$ for
every $n \ge m$. $\blacksquare$
