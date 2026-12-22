---
name: Lindelöf P-spaces have groupable ω-subcovers
kind: implication
hypotheses: [lindelof, p-space]
conclusion: omega-choose-groupable
status: lean
lean: TopologyByExample.PSpace.omegaChooseGroupable
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md) has
[groupable ω-subcovers](../properties/omega-choose-groupable.md).

## Proof

Let $\mathcal U$ be an ω-cover of the space $X$. As $X$ is
[ω-Rothberger](lindelof-p-space-implies-omega-rothberger.md), $\mathcal U$ has a countable subfamily $\mathcal V$ that is
an ω-cover.

For each point $x$ let $O_x$ be the intersection of all members of $\mathcal V$ containing $x$. It is an open neighbourhood
of $x$, because $\mathcal V$ is countable and $X$ is a P-space. As $X$ is Lindelöf, there are points $p_0,p_1,\dots$ such
that the sets $O_{p_i}$ cover $X$.

Choose distinct members $V_0,V_1,\dots$ of $\mathcal V$ with $p_i\in V_n$ for all $i<n$. This is possible, since every
finite subset of $X$ is contained in infinitely many members of $\mathcal V$. Let $x\in X$. Then $x\in O_{p_i}$ for some
$i$. For $n>i$ the set $V_n$ contains $p_i$, so $O_{p_i}\subseteq V_n$ and $x\in V_n$. Thus every point belongs to all but
finitely many of the sets $V_n$, and
[$\mathcal U$ has a groupable ω-subcover](gamma-subcovers-imply-omega-choose-groupable.md). $\blacksquare$
