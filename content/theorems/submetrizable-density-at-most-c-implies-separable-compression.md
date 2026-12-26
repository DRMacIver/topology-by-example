---
name: Submetrizable spaces of density at most continuum have a separable metrizable compression
kind: implication
hypotheses: [submetrizable, density-at-most-c]
conclusion: separable-compression
status: lean
lean: TopologyByExample.SeparableCompression.of_submetrizable_of_density
---
## Statement

Every [submetrizable](../properties/submetrizable.md) space of
[density at most $\mathfrak c$](../properties/density-at-most-c.md)
has a [separable metrizable compression](../properties/separable-compression.md).

## Proof

Choose a coarser metric topology on $X$. A dense subset $D$ of size
at most $\mathfrak c$ remains dense in this topology. Give the points
of $D$ distinct real labels.

For each positive integer $n$ the balls of radius $1/n$ centred in
$D$ cover $X$. By paracompactness of metric spaces there is a locally
finite open cover $(V_{n,d})_{d\in D}$ with $V_{n,d}\subseteq B(d,1/n)$.
Indeed, group the members of a locally finite open refinement according
to the ball to which each is assigned and take the union of each group.

For every $n$ and every rational open interval $I$ take the union of
the $V_{n,d}$ whose labels lie in $I$. These countably many open sets
separate points. Given $x\ne y$, take $n$ with $2/n<d(x,y)$ and choose
a member of the $n$th cover containing $x$. It misses $y$. Only finitely
many members contain $y$, so some rational open interval contains the
chosen label and none of theirs.

For each of these unions with nonempty complement take the distance
to its complement. The functions are continuous in the metric topology,
hence also in the original topology, and together give an injection
into a countable product of real lines. Pulling back the subspace topology
of the image gives a coarser separable metrizable topology. $\blacksquare$
