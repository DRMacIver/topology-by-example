---
name: "Completely regular, Pseudocompact implies Baire"
kind: implication
hypotheses: [completely-regular, pseudocompact]
conclusion: baire
status: lean
lean: TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegular
---
## Statement

Every [completely regular](../properties/completely-regular.md) [pseudocompact](../properties/pseudocompact.md) space is a [Baire space](../properties/baire.md).

## Proof

Let $X$ be such a space.

*Claim. If $V_0\supseteq V_1\supseteq\cdots$ are nonempty open sets, then $\bigcap_n\overline{V_n}\ne\emptyset$.* Suppose that the intersection is empty. Then each point $x$ has a neighbourhood $X\setminus\overline{V_n}$, for some $n$, that meets only the sets $V_k$ with $k<n$. Choose $x_n\in V_n$. Since $X$ is completely regular, there is a continuous function $f_n:X\to[0,n]$ with $f_n(x_n)=n$ that vanishes outside $V_n$. Each point has a neighbourhood on which almost all $f_n$ vanish. So $f=\sum_nf_n$ is a continuous function on $X$. It is not bounded, since $f(x_n)\ge n$, a contradiction.

Let $D_0,D_1,\dots$ be dense open sets and let $U$ be a nonempty open set. Since [completely regular spaces are regular](completely-regular-implies-regular.md), we can choose nonempty open sets $V_n$ with $\overline{V_0}\subseteq U$ and $\overline{V_{n+1}}\subseteq V_n\cap D_n$. By the claim there is a point $x\in\bigcap_n\overline{V_n}$. It belongs to $U$ and to all sets $D_n$. $\blacksquare$
