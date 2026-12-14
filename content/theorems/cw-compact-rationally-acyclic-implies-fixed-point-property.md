---
name: Rationally acyclic compact CW-complexes have the fixed-point property
kind: implication
hypotheses:
- cw-complex
- compact
- rationally-acyclic
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_rationallyAcyclic_fixedPointProperty
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md)
[compact](../properties/compact.md) [CW-complex](../properties/cw-complex.md)
has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Give the space $X$ a compatible metric and let $d$ bound its covering dimension.
If a continuous map $f:X\to X$ has no fixed point, compactness gives
$\varepsilon>0$ with $d_X(x,f(x))\ge\varepsilon$ for every $x$.

*Realising tuples.* Use augmented rational chains on ordered tuples of points,
with repetitions allowed and boundary given by alternating deletion. Through
degree $d+1$ send these to augmented singular chains by a chain map $a$ taking
each vertex to itself. We can arrange that for some $\delta>0$, whenever all
vertices lie in $B(y,\delta)$ the resulting chain lies in $B(y,\varepsilon)$.

Indeed, construct the map by filling the already realised boundary of each
tuple. Rational acyclicity supplies a filling. For control, compactness and
local contractibility give $\eta>0$ such that every $B(y,\eta)$ contracts
inside $B(y,\varepsilon/2)$. Thus every augmented cycle in the smaller ball
bounds in the larger one. Inductively require the preceding degrees to have
control with target radius $\min(\eta,\varepsilon)$. Shrink their input radius
to at most $\varepsilon/4$. If a ball of this radius contains the vertices,
choose one such centre and fill locally. Any other eligible centre is within
$\varepsilon/2$ of the chosen one, as both balls contain the first vertex.

*Returning to tuples.* Choose a finite open cover of multiplicity at most
$d+1$ refining the balls of radius $\delta$. Order its indices and assign
each index the centre of a containing ball. Label each point by an index
whose open set contains a ball of uniform radius $r>0$ about it, using a
Lebesgue number. Use tuples of indices in the preceding construction, sending
each vertex to its assigned centre.

Map singular chains back to tuples by labelling points and recursively coning
the labelled boundary of each simplex at the least label on its image.
Discard terms with a repeated vertex. This is a chain map since the cone
identity holds on increasing tuples with all entries at least the cone vertex,
including when the first entry equals that vertex. The resulting tuples are
strictly increasing and every label occurs on the simplex.

Compose $a$, the map induced by $f$, sufficiently many barycentric subdivisions
and this labelling map. Only finitely many basis tuples occur through degree
$d+1$, so one subdivision count makes every resulting simplex have diameter
less than $r$. At any point $y$ on such a simplex all the open sets indexed
by its labels contain $y$. Hence the composite is zero in degree $d+1$.

*Trace.* Extend the composite by zero above that degree. The augmented tuple
complex is contractible by prepending a fixed vertex. Thus the alternating
sum of traces is zero, by cancellation of the two terms of the chain homotopy
using cyclicity of trace. The augmentation contributes a trace of one, so
some nonempty tuple has nonzero diagonal coefficient. Choose a subdivided
simplex contributing to this coefficient and a point $y$ on it. All the
centres of the original tuple lie in $B(y,\delta)$, yet $y=f(x)$ for a
point $x$ of its realisation. Hence $d_X(x,y)<\varepsilon$, a contradiction.
$\blacksquare$
