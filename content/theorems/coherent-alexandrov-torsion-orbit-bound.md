---
name: A cardinal bound for coherent semiregular Alexandrov spaces with finitely many orbits
kind: implication
hypotheses: [t0, alexandrov, semiregular, coherent, torsion-homeomorphism-group, finitely-many-orbits, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CoherentOrbits.at_most_continuum
---
## Statement

Let $X$ be a [$T_0$](../properties/t0.md) [Alexandrov](../properties/alexandrov.md)
space that is [semiregular](../properties/semiregular.md) and
[coherent](../properties/coherent.md). Suppose its homeomorphism group
is [torsion](../properties/torsion-homeomorphism-group.md) with
[finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ has [density at most the continuum](../properties/density-at-most-c.md),
then it has [at most continuum many points](../properties/cardinality-at-most-c.md).

## Proof

Order the points by $x\le y$ if every open neighbourhood of $x$ contains
$y$. The principal upper set $U_x$ is the least open neighbourhood of
$x$ by the Alexandrov property. If $x<y$ then $x$ and $y$ are in different
orbits. Otherwise iterating a homeomorphism taking $x$ to $y$ gives a
strictly increasing chain returning to $x$.

Let the rank of $x$ be the number of orbits meeting $U_x$. It strictly
decreases at every strict step upwards, since the orbit of $x$ is lost.
Hence every point strictly above $x$ lies above an immediate successor
of $x$. Indeed choose a point of greatest rank between them, allowing
the upper endpoint and excluding $x$.

We show that each nonmaximal $x$ is the greatest lower bound of a
nonempty countable set of its immediate successors.

*Finitely many immediate successors.* Take them all. If $y$ is a lower
bound, then $U_y$ contains every point strictly above $x$. It follows
that $U_x\subseteq\overline{U_y}$, as every neighbourhood of $x$
meets $U_y$. By semiregularity $U_y$ is regular open, since a basic
regular open neighbourhood of $y$ within $U_y$ must equal $U_y$.
Thus $x\in U_y$.

*Infinitely many immediate successors.* Take any countably infinite
set $B$ of them and let $y$ be a lower bound. If $y\not\le x$, then
$U_x\cap U_y$ consists of strict successors of $x$. Both principal
open sets are compact, since any cover has a member containing the
least point, and they are saturated. By coherence their intersection
is compact. Cover it by the principal open sets of its points. Each
contains at most one member of $B$, since these are immediate successors
of $x$. This contradicts compactness. Hence again $y\le x$.

The maximal points are isolated, so they belong to any dense set.
Starting with these, induction on the finite rank bounds each successive
level by $\mathfrak c$. At each step a nonmaximal point is determined
by a sequence from the earlier levels, allowing repetitions, and
$\mathfrak c^{\aleph_0}=\mathfrak c$. There are only finitely many levels. $\blacksquare$
