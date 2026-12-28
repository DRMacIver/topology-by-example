---
name: Countable tightness from tests on countable compact sets
kind: implication
hypotheses: [compact-sets-countable, k1-space]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.CompactSetsCountable.countablyTight
---
## Statement

Every [$k_1$-space](../properties/k1-space.md) whose
[compact subsets are countable](../properties/compact-sets-countable.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

Given $A\subseteq X$, put
$$
H=\bigcup\{\overline C:C\subseteq A,\ C\text{ countable}\}.
$$
Then $H$ contains the closure of each of its countable subsets $B$.
For each $b\in B$ choose a countable $C_b\subseteq A$ with
$b\in\overline{C_b}$. The countable union $C=\bigcup_{b\in B} C_b$
satisfies $\overline B\subseteq\overline C\subseteq H$.

For any compact $K$, the set $K\cap H$ is countable, so
$K\cap\overline{K\cap H}=K\cap H$. Thus $H$ meets every compact set
in a relatively closed subset. The $k_1$ property makes $H$ closed,
and therefore $H=\overline A$. $\blacksquare$
