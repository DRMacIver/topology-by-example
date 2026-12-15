---
name: 'Collectionwise normal semimetrizable spaces are paracompact'
kind: implication
hypotheses: [collectionwise-normal, semimetrizable]
conclusion: paracompact
status: lean
lean: TopologyByExample.SatD.semi_collectionwiseNormal_paracompact
---
## Statement

Every [collectionwise normal](../properties/collectionwise-normal.md) [semimetrizable](../properties/semimetrizable.md) space is [paracompact](../properties/paracompact.md).

## Proof

Let $X$ be such a space, with a symmetric distance $d$ whose balls $B(x,r)$ are neighbourhoods forming a base at each point. Collectionwise normal spaces are normal, and a semimetrizable space is $T_1$, so $X$ is regular. By Michael's theorem it is enough to show that every open cover has a $\sigma$-locally finite open refinement.

*Inner approximations.* For $W\subseteq X$ and $n\ge1$ put
$$W_n=X\setminus\operatorname{int}\bigcup_{c\notin W}B(c,1/n).$$
Then $W_n$ is closed, and $W_n\subseteq W$, since a point $c\notin W$ has $B(c,1/n)$ as a neighbourhood. The sets $W_n$ are increasing in $W$. If $W$ is open and $x\in W$, choose $n$ with $B(x,1/n)\subseteq W$. No $c\notin W$ has $x\in B(c,1/n)$, because by symmetry that would give $c\in B(x,1/n)\subseteq W$; hence $x\in W_n$. So $W=\bigcup_nW_n$ for open $W$.

*A $\sigma$-discrete closed refinement.* Let $(U_\alpha)_{\alpha<\kappa}$ be an open cover, indexed by a well-ordered set, and put $V_\alpha=\bigcup_{\beta<\alpha}U_\beta$ and
$$F_{n,\alpha}=(U_\alpha)_n\setminus V_\alpha .$$
Each $F_{n,\alpha}$ is closed. The sets cover $X$: for $x\in X$ take the least $\alpha$ with $x\in U_\alpha$, so that $x\notin V_\alpha$, and then $n$ with $x\in(U_\alpha)_n$. For fixed $n$ the family $(F_{n,\alpha})_\alpha$ is discrete. Given $x$, again let $\alpha$ be least with $x\in U_\alpha$. The set $N=U_\alpha\setminus(V_\alpha)_n$ is open and contains $x$, since $(V_\alpha)_n\subseteq V_\alpha\not\ni x$. If $\gamma<\alpha$ then $F_{n,\gamma}\subseteq(U_\gamma)_n\subseteq(V_\alpha)_n$, which misses $N$. If $\gamma>\alpha$ then $F_{n,\gamma}$ misses $V_\gamma\supseteq U_\alpha\supseteq N$. So $N$ meets only $F_{n,\alpha}$.

*Expansion.* Fix $n$. Let $F=\bigcup_\alpha F_{n,\alpha}$, which is closed because the family is locally finite. By collectionwise normality there are pairwise disjoint open sets $O_\alpha\supseteq F_{n,\alpha}$. By normality there is an open set $W$ with $F\subseteq W\subseteq\overline W\subseteq\bigcup_\alpha O_\alpha$. Put $G_{n,\alpha}=O_\alpha\cap W\cap U_\alpha$. These sets are open, lie in $U_\alpha$, and contain $F_{n,\alpha}$. The family $(G_{n,\alpha})_\alpha$ is locally finite: a point outside $\overline W$ has the neighbourhood $X\setminus\overline W$, which meets none of them, and a point of $\overline W$ lies in some $O_\beta$, an open set meeting no $G_{n,\alpha}$ with $\alpha\ne\beta$.

The sets $G_{n,\alpha}$ for all $n$ and $\alpha$ cover $X$ and refine $(U_\alpha)$, and for each $n$ they form a locally finite family. So $X$ is paracompact. $\blacksquare$
