---
name: Pseudoradial spaces with a σ-locally finite network have countable tightness
kind: implication
hypotheses: [pseudoradial, sigma-locally-finite-network]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.NetworkRadial.countablyTight
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

Given $A\subseteq X$, let $B$ be the union of the closures of all countable
subsets of $A$. We show that $B$ is radially closed.

Suppose a transfinite sequence in $B$ converges to $x$. By the
[network lemma for linearly ordered nets](sigma-locally-finite-network-linearly-ordered-limit.md),
some countable subset $D$ of its range satisfies $x\in\overline D$.
For each $d\in D$ choose a countable $C_d\subseteq A$ with
$d\in\overline{C_d}$. Then $C=\bigcup_{d\in D}C_d$ is countable and
$\overline C$ contains $D$, so $x\in\overline C\subseteq B$.

By pseudoradiality $B$ is closed. It contains $A$, so every point of
$\overline A$ lies in the closure of a countable subset of $A$. $\blacksquare$
