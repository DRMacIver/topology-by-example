---
value: false
status: lean
lean: TopologyByExample.CorkscrewSequences.not_baireSpace_corkscrewSeqs
---
[The T₀ quotient of a space is a Baire space if and only if the space is](../../theorems/kolmogorov-quotient-baire.md). So we show that $S$ is not a Baire space.

For $k\in\mathbb N$ let $T_k$ be the set of all $x\in S$ with $x_i=a$ for all $i\ge k$. It is [a box with closed sides $\{a\}\not\ni b$](results/closed-boxes.md), so it is closed.

The set $T_k$ has empty interior: let $W\subseteq S$ be open and let $x\in T_k\cap W$. There are open sets $O_i$ with $x\in\operatorname{Box}_{s(x)}(O)\subseteq W$. Let $i\ge k$ and $i\ge s(x)$. Then $x_i=a\in O_i$. Every neighbourhood of the end $a$ contains whole copies of the level space, so $a$ is not isolated in $Z$, and there is a point $z\in O_i$ with $z\ne a$. Replacing $x_i$ by $z$ gives an element of $W$ that is not in $T_k$.

So the nonempty space $S=\bigcup_kT_k$ is a countable union of closed sets with empty interior. $\blacksquare$
