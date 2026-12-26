---
name: Prespectral locally metrizable weakly locally contractible spaces with the homeomorphism fixed-point property are contractible
kind: implication
hypotheses:
  - compact-open-basis
  - locally-metrizable
  - weakly-locally-contractible
  - homeomorphism-fixed-point-property
conclusion: contractible
status: lean
lean: TopologyByExample.contractible_of_prespectral_locallyMetrizable_wlc_hfpp
---
## Statement

Every [prespectral](../properties/compact-open-basis.md), [locally metrizable](../properties/locally-metrizable.md), [weakly locally contractible](../properties/weakly-locally-contractible.md) space with the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) is [contractible](../properties/contractible.md).

## Proof

We first show that every continuous path $\gamma : I \to X$ is constant. Extend $\gamma$ continuously to $f : \mathbb{R} \to X$ by setting $f(t) = \gamma(0)$ for $t \le 0$ and $f(t) = \gamma(1)$ for $t \ge 1$. For any $r \in \mathbb{R}$, local metrizability gives a metrisable (hence Hausdorff) neighbourhood of $f(r)$, containing an open neighbourhood $U$ of $f(r)$. As an open subspace of a prespectral space, $U$ has a basis of compact open sets; because $U$ is Hausdorff, each compact open set is closed in $U$ and hence clopen in $U$. Thus $U$ is totally separated and therefore totally disconnected. By continuity of $f$, there exists $\varepsilon > 0$ such that $f((r - \varepsilon, r + \varepsilon)) \subseteq U$. Since $(r - \varepsilon, r + \varepsilon)$ is connected and $U$ is totally disconnected, $f$ is constant on $(r - \varepsilon, r + \varepsilon)$. Thus $f$ is locally constant on the connected space $\mathbb{R}$, hence constant, so $\gamma(0) = f(0) = f(1) = \gamma(1)$.

Next, $X$ is discrete. Given any $x \in X$, weak local contractibility provides a contractible (hence path-connected) neighbourhood $s$ of $x$. Every $y \in s$ is joined to $x$ by a path in $s$ and hence in $X$, forcing $y = x$. Therefore $s = \{x\}$, so $\{x\}$ is open.

Finally, applying the homeomorphism fixed-point property to the identity map shows that $X$ is nonempty. If $X$ contained two distinct points, swapping them and fixing all remaining points would define a fixed-point-free autohomeomorphism (as $X$ is discrete), a contradiction. Hence $X$ is a one-point space, and therefore contractible. $\blacksquare$
