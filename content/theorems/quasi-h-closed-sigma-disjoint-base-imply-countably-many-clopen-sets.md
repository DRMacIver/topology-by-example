---
name: A quasi-H-closed space with a σ-disjoint base has countably many clopen sets
kind: implication
hypotheses: [sigma-disjoint-base, quasi-h-closed]
conclusion: countably-many-clopen-sets
status: lean
lean: TopologyByExample.HasSigmaDisjointBase.countablyManyClopens
---
## Statement

A [quasi-H-closed](../properties/quasi-h-closed.md) space with a
[σ-disjoint base](../properties/sigma-disjoint-base.md) has at most
[countably many clopen sets](../properties/countably-many-clopen-sets.md).

## Proof

Write the base as $\bigcup_{i\in\mathbb N}\mathcal B_i$, where
the members of each $\mathcal B_i$ are pairwise disjoint.
Fix a finite set $K$ of indices and an
open set $U$. Consider the traces $A\cap U$ of clopen sets $A$
for which there is a finite family
$\mathcal F\subseteq\bigcup_{i\in K}\mathcal B_i$ satisfying
both of the following conditions.

* The closures of the members of $\mathcal F$ cover $U$.
* Each member of $\mathcal F$ lies in $A$ or in $X\setminus A$.

We show by induction on $|K|$ that there are only countably many
such traces. If $K$ is empty, a trace is possible only for
$U=\varnothing$. Otherwise, if any traces are possible, fix one
witnessing family $\mathcal F_0$.

Take $V\in\mathcal F_0$ and choose $i\in K$ with
$V\in\mathcal B_i$. For any trace under consideration, its
restriction to $U\cap V$ is either empty or full if $V$ belongs
to its witnessing family $\mathcal F$. If $V$ does not belong
to $\mathcal F$, we may discard the entire layer $\mathcal B_i$
when covering $U\cap V$ by closures. Indeed, every other member
of $\mathcal B_i$ is disjoint from the open set $V$, so its
closure misses $V$. Induction with $K\setminus\{i\}$ now gives
only countably many possible restrictions.

There are finitely many $V$ to consider, and the sets $U\cap V$
have dense union in $U$. Since the traces are clopen in $U$,
agreement on these sets implies agreement on all of $U$. This
proves the induction step.

Finally, given any clopen $A$, cover $X$ by basic sets lying
in $A$ or its complement. Quasi-H-closedness supplies a finite
subfamily whose closures cover $X$. Thus $A$ occurs among the
traces for $U=X$ and some finite $K$. There are only countably
many choices of $K$. $\blacksquare$
