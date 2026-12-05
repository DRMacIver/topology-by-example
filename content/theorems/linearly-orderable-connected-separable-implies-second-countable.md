---
name: Connected separable linearly orderable spaces are second countable
kind: implication
hypotheses: [connected, separable, linearly-orderable]
conclusion: second-countable
axioms: []
status: lean
lean: TopologyByExample.secondCountableTopology_of_linearlyOrderable_of_preconnected_of_separable
references:
  - source: engelking
    locator: "3.12.4"
---
## Statement

Every [connected](../properties/connected.md) [separable](../properties/separable.md)
[linearly orderable](../properties/linearly-orderable.md) space is
[second countable](../properties/second-countable.md).

## Proof

Let $<$ be a linear order inducing the topology of $X$. Because $X$ is connected, $<$ is
densely ordered: if $a < b$ had no point strictly between them, then
$(-\infty, a] = (-\infty, b)$ would be a nontrivial clopen subset of $X$.

Let $D \subseteq X$ be a countable dense subset, and consider the countable family of
open sets
$$
\mathcal{B} = \{(d_1, d_2) : d_1, d_2 \in D\} \cup \{(-\infty, d) : d \in D\}
  \cup \{(d, \infty) : d \in D\} \cup \{X\}.
$$
Given an open set $U$ and $x \in U$, if $x$ is neither minimum nor maximum there exist
$a < x < b$ with $(a, b) \subseteq U$. Dense ordering makes $(a, x)$ and $(x, b)$
nonempty open sets, so density of $D$ provides $d_1 \in D \cap (a, x)$ and
$d_2 \in D \cap (x, b)$, giving $x \in (d_1, d_2) \subseteq U$. If $x$ is a minimum or
maximum (or both), the corresponding ray or $X$ itself from $\mathcal{B}$ plays the
same role. Thus $\mathcal{B}$ is a countable base for $X$. $\blacksquare$
