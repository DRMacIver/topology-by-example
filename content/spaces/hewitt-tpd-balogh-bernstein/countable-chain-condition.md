---
value: false
status: lean
lean: TopologyByExample.Balogh.HewittBernstein.not_ccc
---
The space $B$ [does not satisfy the countable chain condition](../balogh-bernstein-space/countable-chain-condition.md). So there is an uncountable family of pairwise disjoint nonempty open subsets of $B$. We extend these sets to pairwise disjoint open subsets of $X$.

The corkscrew $T$ is regular and Hausdorff, as shown in the proof that [Hewitt's condensed Bernstein TPD corkscrew is regular](../hewitt-bernstein-tpd/regular.md). So its ends $a^-$ and $a^+$ have disjoint open neighbourhoods $A^-$ and $A^+$. For an open set $V\subseteq B$ let $V^*$ be the smallest subset of $X$ that contains $\iota(V)$ and satisfies the following condition for each $i\in I$ and each of the two signs: if $c_i(a^\pm)\in V^*$, then $c_i(t)\in V^*$ for all ordinary points $t\in A^\pm$. Then $\iota^{-1}(V^*)=V$, and $c_i^{-1}(V^*)$ is the union of those of the sets $A^-$ and $A^+$ whose end is mapped into $V^*$. So $V^*$ is open.

Let $V$ and $W$ be disjoint open subsets of $B$. Suppose that $V^*$ and $W^*$ have a common point. Every point of $V^*$ is reached from a point of $\iota(V)$ in finitely many steps. Choose a common point $x$ for which the number of steps in $V^*$ is least. It is not in $\iota(B)$, since $V\cap W=\emptyset$. So $x=c_i(t)$ for a unique index $i$ and a unique ordinary point $t$. As $A^-\cap A^+=\emptyset$, there is only one end $e$ whose neighbourhood contains $t$. Hence $c_i(e)$ lies in $V^*$ and in $W^*$, and it is reached in $V^*$ in fewer steps than $x$. This contradicts the choice of $x$. So $V^*\cap W^*=\emptyset$. $\blacksquare$
