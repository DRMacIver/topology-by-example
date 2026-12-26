---
value: true
status: lean
lean: TopologyByExample.ServingRationals.kRothberger
lean_proof: TopologyByExample.ServingRationals.kRothberger required_pos_ch
---
## Proof

Given a sequence of $k$-covers, partition the rounds into infinite
blocks indexed by $i\in\mathbb N$. Start with $\mathcal R_0=\varnothing$.
At block $i$ suppose a countable family of branches $\mathcal R_i$ has
been chosen.

In this block choose one member of each cover so that the sequence $V^i$
of choices [serves](index.md) every finite subfamily of $\mathcal R_i$.
Indeed, for each such subfamily $\mathcal F$ and each finite $P\subseteq X$,
assign a round in the block to cover $P\cup\bigcup\mathcal F$. There are
only countably many tasks, and [each target is compact](results/compact-sets.md).
Use any member of the cover in an unassigned round.

Every sequence of open sets is available. A basic neighbourhood of a
point inside an open set supplies the cutoff and the finite deletions
required at that point. Thus there is a [countable test family](results/branch-system.md)
$\mathcal T_i$ for $V^i$. Put $\mathcal R_{i+1}=\mathcal R_i\cup\mathcal T_i$.

Let $K$ be compact and take a finite family $\mathcal F$ of branches and
a finite $P\subseteq X$ with [$K\subseteq P\cup\bigcup\mathcal F$](results/compact-sets.md).
Since $\mathcal F$ is finite, some $\mathcal R_i$ contains every member
of $\mathcal F$ that ever enters the increasing sequence of families.
In particular $\mathcal F\cap\mathcal T_i\subseteq\mathcal R_i$. The
choices in block $i$ serve every subfamily of this intersection, so
they serve $\mathcal F$. One of them contains $P\cup\bigcup\mathcal F$
and hence $K$. $\blacksquare$
