---
name: A countable network gives a countable base in a $C$-space
kind: implication
hypotheses: [c-space, countable-network]
conclusion: second-countable
status: lean
lean: TopologyByExample.CSpace.secondCountable_of_countableNetwork
---
## Statement

Every [$C$-space](../properties/c-space.md) with a
[countable network](../properties/countable-network.md) is
[second countable](../properties/second-countable.md).

## Proof

Let $\mathcal N$ be a countable network. For each $N\in\mathcal N$ let
$B_N$ be the interior of its [saturation](../glossary/specialisation-preorder.md),
the intersection of all open sets containing $N$.

Given $x$ in an open set $U$, choose $y\in U$ with
$x\in\operatorname{int}(\uparrow y)$ by the $C$-space condition.
Choose $N\in\mathcal N$ with $y\in N\subseteq U$. The saturation of
$N$ contains $\uparrow y$ and lies in $U$, so $x\in B_N\subseteq U$.
Thus the sets $B_N$ form a countable base. $\blacksquare$
