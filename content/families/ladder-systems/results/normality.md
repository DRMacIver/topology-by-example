---
name: 'Normality and screens'
order: 16
status: lean
lean: TopologyByExample.LadderSystems.Data.normal_iff
---
## Statement

The space is normal if and only if every $B\subseteq I$ can
be screened from $I\setminus B$.

## Proof

*Sufficiency.* Given disjoint closed sets $F,H$, take
$B=\{i:p_i\in F\}$. Choose a cutoff screening $B$.
Let $U$ be the union of the chosen neighbourhoods for $i\in B$,
and $V$ the union for $i\notin B$. Then $U$ and $V$ are
disjoint open sets. The sets
$$
(F\cup U)\setminus H,\qquad(H\cup V)\setminus F
$$
are disjoint neighbourhoods of $F,H$ respectively. They are open
because the only points added to $U$ and $V$ are isolated and
the sets removed are closed.

*Necessity.* The two complementary sets of tips are
[closed](closed-tips.md). Take disjoint open neighbourhoods
of them and choose a basic neighbourhood of each tip in the
corresponding open set. $\blacksquare$
