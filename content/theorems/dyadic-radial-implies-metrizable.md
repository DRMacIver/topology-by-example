---
name: Radial dyadic compacta are metrizable
kind: implication
hypotheses:
- dyadic
- radial
conclusion: metrizable
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_radial_metrizable
---
## Statement

Every [radial](../properties/radial.md) [dyadic](../properties/dyadic.md) compactum is [metrizable](../properties/metrizable.md).

## Proof

Every non-metrizable dyadic compactum contains a topological copy of the Cantor cube $\{0, 1\}^{\omega_1}$. Let $A \subseteq \{0, 1\}^{\omega_1}$ be the subset of functions with finite support; then $\mathbf{1} \in \overline{A}$. Suppose $(x_\xi)_{\xi < \kappa}$ were a well-ordered transfinite sequence in $A$ converging to $\mathbf{1}$. Since every countable subset of $A$ has countable union of supports and cannot approach $\mathbf{1}$, the cofinality of $\kappa$ must be uncountable. For each $n < \omega$, convergence in coordinate $n$ provides an index $\xi_n < \kappa$ such that $x_\xi(n) = 1$ for all $\xi \ge \xi_n$. Because $\kappa$ has uncountable cofinality, $\xi_* = \sup_{n < \omega} \xi_n < \kappa$, forcing $x_{\xi_*}(n) = 1$ for all $n < \omega$, contradicting that $x_{\xi_*}$ has finite support. Thus $\{0, 1\}^{\omega_1}$ is not radial; since radiality is hereditary, $X$ cannot be radial. $\blacksquare$
