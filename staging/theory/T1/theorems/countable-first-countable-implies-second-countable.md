---
name: Countable first countable spaces are second countable
kind: implication
hypotheses: [countable, first-countable]
conclusion: second-countable
status: lean
lean: instance
cross_ids:
  pi-base: [T000212]
---
## Statement

Every [countable](../properties/countable.md)
[first countable](../properties/first-countable.md) space is
[second countable](../properties/second-countable.md).

## Proof

Let $X$ be countable and first countable, and for each $x \in X$ choose a countable
base $\mathcal{B}_x$ of open neighbourhoods at $x$. The family
$\mathcal{B} = \bigcup_{x \in X} \mathcal{B}_x$ is a countable union of countable
families, so it is countable. It is a base: if $U$ is open and $x \in U$, some
$B \in \mathcal{B}_x \subseteq \mathcal{B}$ satisfies $x \in B \subseteq U$.
$\blacksquare$
