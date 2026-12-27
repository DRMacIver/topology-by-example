---
name: 'A countable dense homogeneous graph with only increasing symmetries'
order: 36
status: lean
lean: TopologyByExample.JonesGraph.exists_increasing
axioms: [ch]
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, Question 6.4, p. 868'
    note: 'The question asks for a connected separable metrizable CDH space failing strong two-homogeneity.'
---
## Statement

Assume [CH](../../../axioms/ch.md). There exists a countable dense
homogeneous Jones graph on which every self-homeomorphism preserves
the horizontal order.

## Proof

Construct a growing countable group $G$ of [skew maps](orbits.md)
and a growing countable partial graph $S$ preserved by $G$ with the
stabilizer condition outside its domain. Start with the identity
group and the empty graph. At countable limits take unions. Any map
and point considered together occur together at some earlier stage,
so all conditions persist.

List the reals, closed plane sets, ordered pairs of countable dense
subsets of the plane and closed relations on the plane in $\omega_1$
steps. The lists exist by CH, second countability and
$\mathfrak c^{\aleph_0}=\mathfrak c$.

*Totality and intersections.* Supply a value at the listed real if
needed, [adjoining its orbit](orbits.md). If the listed closed plane
set has uncountable first projection, choose a point of it over an
unassigned coordinate and again adjoin its orbit.

*Excluding reversals.* Consider the listed closed relation $R$.
Use it if for every countable set of skew maps and every countable
$B\subseteq\mathbb R$ some $(p,q)\in R$ has both first coordinates
outside $B$, with $\pi(q)$ distinct from the images of $\pi(p)$
under all the given horizontal maps. Apply this to the current group
and domain. Adjoin the orbit of $p$, then the orbit of the point
one unit above $q$. The second coordinate choice remains free since
the two horizontal orbits are disjoint.

*Dense sets.* For the listed pair $D,E$, if some point of their union
is outside $S$, keep it out permanently by assigning another point
on its vertical if it is still unassigned. Otherwise apply the
[group extension](extension.md) to match $D$ onto $E$.

*The final union.* We have a total graph $X$ with the required closed
set intersections. It is [dense in the plane](dense.md), so all pairs
of countable dense subsets of $X$ appeared on our list. They could
not have been excluded, hence were matched by maps preserving $X$.

Every self-homeomorphism of $X$ [preserves or reverses order](order.md).
For a reversing homeomorphism $e$, the closure of its graph satisfies
the condition on $R$ above. Indeed each increasing horizontal map
agrees with the decreasing map induced by $e$ at most once, and each
of the two first-coordinate maps on the graph of $e$ is injective.
Thus only countably many points need be avoided. The exclusion step
then contradicts the [closure obstruction](closure.md). $\blacksquare$
