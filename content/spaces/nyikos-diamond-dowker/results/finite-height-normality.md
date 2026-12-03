---
name: Normality of finite-height subspaces
status: lean
lean: TopologyByExample.NyikosDowker.height_normal_and_countable_envelopes
references:
- {source: nyikos-1999-dowker, locator: "pp. 266, 270–271"}
---
## Statement

For every $k \in \mathbb{N}$, the finite-height subspace $H_k$ is normal, and
every countable relatively closed subset of $H_k$ is contained in a countable
clopen subset of $H_k$.

## Proof

*Countable clopen envelopes in $H_k$.* Let $F \subseteq H_k$ be countable and
relatively closed in $H_k$. By the delayed enumeration $(A_\lambda)$, there is a
nonzero countable limit ordinal $\lambda$ such that $A_\lambda = F$ and
$F \subseteq \beta_\lambda \times \{0, \dots, k - 1\} \subseteq X_\lambda \cap H_k$.
If $F$ is closed in $X_\lambda$, then $Z_\lambda \cap H_k$ is a countable clopen
subset of $H_k$ containing $F$; otherwise, since $F$ is relatively closed in
$X_\lambda \cap H_k$, the set $W_{\lambda, k}$ is a countable clopen subset of
$H_k$ containing $F$. By the avoidance condition at all later successor stages,
the clopen trace in $H_k$ is preserved in $X$.

*Normality of $H_k$.* Let $A$ and $B$ be disjoint relatively closed subsets of
$H_k$. If both $A$ and $B$ were uncountable, each would meet some horizontal
line of height below $k$ in an uncountable set, say $\omega_1 \times \{i\}$ and
$\omega_1 \times \{j\}$ with $i, j < k$. By the
[upper-right rectangle closure property](ladder-closure.md), the closures
$\overline{A}$ and $\overline{B}$ in $X$ would contain upper-right rectangles
$R(\lambda_1, i)$ and $R(\lambda_2, j)$ respectively. Since $A$ and $B$ are
relatively closed in $H_k$, we have $\overline{A} \cap H_k = A$ and
$\overline{B} \cap H_k = B$. Setting $\lambda = \max(\lambda_1, \lambda_2)$ and
$m = \max(i, j) < k$, the point $(\lambda, m)$ lies in
$R(\lambda_1, i) \cap R(\lambda_2, j) \cap H_k \subseteq A \cap B$,
contradicting disjointness.

Thus at least one of $A$ and $B$ is countable. Enclosing the countable member in
a countable clopen subset of $H_k$ and separating the sets inside that locally
compact, countable, Hausdorff (hence normal) clopen subspace proves normality of
$H_k$, exactly as in the [whole-space argument](countable-envelopes.md). $\blacksquare$
