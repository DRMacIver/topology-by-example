---
name: Open boxes
status: lean
lean: TopologyByExample.CorkscrewSequences.isOpen_box
order: 10
---
## Statement

Let $Z$ be any T₁ and regular space with two different points $a$ and $b$, and let [$S=S(Z;a,b)$](../index.md). Let $n\in\mathbb N$, and let $O_i\subseteq Z$ be open sets for $i\ge n$ with $b\notin O_i$ for $i>n$. Then $\operatorname{Box}_n(O)$ is open in $S$.

## Proof

Let $x\in\operatorname{Box}_n(O)$. Then $x_i\ne b$ for $i>n$, so $s(x)\le n$. Put $O_i=Z$ for $i<n$. Then $x\in\operatorname{Box}_{s(x)}(O)\subseteq\operatorname{Box}_n(O)$. $\blacksquare$
