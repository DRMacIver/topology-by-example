---
name: 'Closed sets of a semimetrizable space are $G_\delta$'
kind: implication
hypotheses: [semimetrizable]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.SatD.semi_gdeltaSpace
---
## Statement

In a [semimetrizable](../properties/semimetrizable.md) space every closed set is a countable intersection of open sets; that is, the space is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

Fix a symmetric distance $d$ whose balls $B(x,r)=\{y : d(x,y)<r\}$ are neighbourhoods forming a base at each point. Let $C$ be closed and put
$$O_n=\operatorname{int}\bigcup_{c\in C}B(c,1/n).$$
Each $O_n$ is open. Since $B(c,1/n)$ is a neighbourhood of $c$, we have $C\subseteq O_n$.

Conversely let $x\in\bigcap_n O_n$. For each $n$ some $c\in C$ has $x\in B(c,1/n)$, so $d(c,x)<1/n$ by symmetry and $c\in B(x,1/n)$. Thus every ball about $x$ meets $C$, so $x\in\overline C=C$. Hence $C=\bigcap_nO_n$. $\blacksquare$
