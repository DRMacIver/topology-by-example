---
name: 'A countable dense homogeneous Jones group'
order: 47
status: lean
lean: TopologyByExample.JonesAdditive.exists_cdh
axioms: [ch]
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Fitzpatrick and Zhou, Chapter 15, §3, pp. 254–255'
    note: 'The authors ask whether a connected graph of a discontinuous additive function can be countable dense homogeneous.'
---
## Statement

Assume [CH](../../../axioms/ch.md). There exists a Jones graph
which is a rational vector subspace of the plane and is
[countable dense homogeneous](../../../properties/countable-dense-homogeneous.md).

## Proof

*Growing the system.* Begin with the [law of additivity](linear-laws.md)
alone, solved by the zero function. Build an increasing chain of
solvable systems. At limits take unions. If the union had no solution,
a [finite obstruction](linear-laws.md) would use only laws present
together at an earlier stage, contradicting solvability there.

List all closed plane sets and all ordered pairs of countable dense
subsets of the plane in $\omega_1$ steps. Such lists exist by second
countability, $\mathfrak c^{\aleph_0}=\mathfrak c$ and CH. Add only
countably many laws at each step, so every proper stage is countable.

*Closed sets.* If the listed closed set has uncountable first
projection, choose a point of it at an input where
[any height is possible](free-heights.md). Prescribe this point,
keeping the system solvable.

*Dense sets.* For the listed pair $D,E$ choose a current solution
$f$. If some $(x,y)\in D\cup E$ lies outside its graph, prescribe
$(x,f(x))$. No later solution can contain both $D$ and $E$ in its
graph. Otherwise prescribe every point of $D\cup E$ and use
[matching with solvability](additive-matching.md) to add invariance
under a motion carrying $D$ onto $E$.

*The final graph.* Take any solution at the union of the whole
chain. It is additive, so its graph $X$ is closed under rational
linear combinations. The closed set requests make $X$ a Jones
graph. In particular it is [dense in the plane](dense.md), so every
pair of countable dense subsets of $X$ occurred on the list. Since
both subsets survived, they were matched by an ambient motion
preserving $X$. Restriction gives a self-homeomorphism of $X$ taking
one onto the other. $\blacksquare$
