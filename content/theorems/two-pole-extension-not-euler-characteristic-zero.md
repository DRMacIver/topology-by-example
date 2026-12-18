---
name: A two-pole extension of a space with vanishing Euler characteristic does not have vanishing Euler characteristic
kind: transfer
operator: two-pole-extension
clauses:
  - [~arg1.euler-characteristic-zero, ~result.euler-characteristic-zero]
status: lean
lean: TopologyByExample.TwoPoleExtension.not_eulerCharacteristicZeroSpace
lean_proof: "fun h ↦ @TopologyByExample.TwoPoleExtension.not_eulerCharacteristicZeroSpace _ _ h"
---
## Statement

If $X$ has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
then its [two-pole extension](../operators/two-pole-extension.md) $S(X)$ does not have
vanishing Euler characteristic.

## Proof

If $X$ is empty, then $S(X)$ is the two-point discrete space, whose rational homology has
$\dim_{\mathbb{Q}} H_0(S(X); \mathbb{Q}) = 2$ and $H_n(S(X); \mathbb{Q}) = 0$ for all
$n \ge 1$, giving $\chi(S(X)) = 2 \ne 0$.

Otherwise $X$ is nonempty. Suppose that both $X$ and $S(X)$ have finite-dimensional
eventually vanishing rational homology. By
[path connectedness](two-pole-extension-path-connected.md),
$\dim_{\mathbb{Q}} H_0(S(X); \mathbb{Q}) = 1$. In the rational Mayer–Vietoris sequence
for the cover by two [contractible open extensions](open-extension-contractible.md)
meeting in [a copy of $X$](two-pole-extension-open-embedding.md),
$H_1(S(X); \mathbb{Q})$ is the kernel of the surjective augmentation
$H_0(X; \mathbb{Q}) \to \mathbb{Q}$, so
$\dim_{\mathbb{Q}} H_1(S(X); \mathbb{Q}) = \dim_{\mathbb{Q}} H_0(X; \mathbb{Q}) - 1$.
For all $n \ge 1$, the [homology shift](two-pole-extension-homology.md) gives
$\dim_{\mathbb{Q}} H_{n+1}(S(X); \mathbb{Q}) = \dim_{\mathbb{Q}} H_n(X; \mathbb{Q})$
with opposite sign in the alternating sum. Hence
$$
\chi(S(X)) = 1 - (\dim_{\mathbb{Q}} H_0(X; \mathbb{Q}) - 1) - \sum_{n \ge 1} (-1)^n \dim_{\mathbb{Q}} H_n(X; \mathbb{Q}) = 2 - \chi(X) = 2 \ne 0.
$$
Therefore $S(X)$ does not have vanishing Euler characteristic. $\blacksquare$
