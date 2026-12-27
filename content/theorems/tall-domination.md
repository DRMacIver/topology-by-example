---
name: 'Pointwise domination and normality witnesses'
kind: general
concerns:
  properties: [normal, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.FiniteTests.strong_of_domination
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Tall, Tall’s Questions, ch. 3, §D, p. 27, Questions D3 and D7'
    note: 'The conditional implication uses the additional Q-set hypothesis. It gives no joint consistency assertion.'
---
## Statement

Suppose an uncountable $T\subseteq 2^{\mathbb N}$ is a
*$Q$-set*, meaning that every subset of $T$ is relatively
$G_\delta$. Suppose that for some cardinal $\lambda$ there is
a family of fewer than $\lambda$ functions $\omega_1\to\mathbb N$
dominating all such functions pointwise. Then a normal $T_1$ space
contains a closed discrete set of size $\aleph_1$ admitting fewer
than $\lambda$ [basic functions witnessing all cuts](tall-test-matrices.md),
with no uncountable separated subset.

## Proof

Choose distinct $x_\alpha\in T$ for $\alpha<\omega_1$.
For each function $d$ in the dominating family take the
countable-valued test
$$
p_d(\alpha)=x_\alpha\restriction d(\alpha).
$$
Given a cut $A\subseteq\omega_1$, both
$\{x_\alpha:\alpha\in A\}$ and its complement in $T$ are
relatively $G_\delta$. A [branch partitioner](psi-branch-partitioners.md)
therefore gives a set of finite strings such that all sufficiently
long prefixes of $x_\alpha$ belong to this set exactly when
$\alpha\in A$. For each $\alpha$ choose a threshold length.
One $d$ dominates these thresholds simultaneously, so its test
reads $A$. Apply the [countable alphabet criterion](tall-small-alphabets.md). $\blacksquare$
