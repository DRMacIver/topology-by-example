---
name: A disjoint sum is paracompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: paracompact
status: lean
lean: TopologyByExample.paracompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [paracompact](../properties/paracompact.md) if and only if $X$ and $Y$ are both paracompact.

## Proof

*If $X$ and $Y$ are paracompact.* Let $\mathcal{U}$ be an open cover of $X \sqcup Y$. The sets $U \cap X$, $U \in \mathcal{U}$, form an open cover of $X$; let $\mathcal{V}_X$ be a locally finite family of open subsets of $X$ that covers $X$ and refines it. Choose $\mathcal{V}_Y$ in the same way for $Y$. The family $\mathcal{V} = \mathcal{V}_X \cup \mathcal{V}_Y$ consists of open subsets of $X \sqcup Y$ and covers it, and each of its members lies in a set $U \cap X$ or $U \cap Y$, hence in a member of $\mathcal{U}$. It is locally finite: a point $x \in X$ has an open neighbourhood $N$ in $X$ that meets only finitely many members of $\mathcal{V}_X$; the set $N$ is open in $X \sqcup Y$ and meets no member of $\mathcal{V}_Y$. The same holds for points of $Y$.

*If $X \sqcup Y$ is paracompact.* Let $\mathcal{U}$ be an open cover of $X$. Since $X$ is open in $X \sqcup Y$, the family $\mathcal{U} \cup \{Y\}$ is an open cover of $X \sqcup Y$; let $\mathcal{V}$ be a locally finite open refinement of it that covers $X \sqcup Y$. Let $\mathcal{W}$ be the family of the nonempty sets $V \cap X$ with $V \in \mathcal{V}$. Its members are open in $X$ and cover $X$. Each comes from a set $V$ that meets $X$, so $V$ does not lie in $Y$ and therefore lies in a member of $\mathcal{U}$; so $\mathcal{W}$ refines $\mathcal{U}$. It is locally finite: a point $x \in X$ has a neighbourhood $N$ in $X \sqcup Y$ that meets only finitely many members of $\mathcal{V}$, and $N \cap X$ is a neighbourhood of $x$ in $X$ that meets only the traces of those members. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
