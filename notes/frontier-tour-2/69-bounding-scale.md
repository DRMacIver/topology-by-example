# A K-analytic question decided by the bounding number

Can an uncountable K-analytic space have only countable compact
subsets? The [exact criterion](../../content/theorems/k-analytic-uncountable-countable-compact-sets-iff-bounding-number-aleph-one.md)
is $\mathfrak b=\aleph_1$, where $\mathfrak b$ is the least size
of a family in Baire space with no common eventual upper bound.

For necessity, choose $\aleph_1$ distinct points and one index of
the upper semicontinuous compact-valued cover for each. A common eventual bound would
put the chosen indices inside a countable union of compact boxes.
Each box has compact union of values, hence covers at most
countably many points. Thus the chosen indices are unbounded,
so $\mathfrak b=\aleph_1$.

For sufficiency, take an increasing unbounded $\mathfrak b$-scale in the
eventual order. Isolate its indices and add one point $p$ whose
neighbourhoods can omit exactly the sets of indices with closed
discrete scale image. A set containing $p$ is compact precisely
when its scale functions admit a pointwise bound. In that case
its indices form a bounded subset of the scale, countable when
$\mathfrak b=\aleph_1$.

This counts as one answer. The example and the obstruction use
[opposite assumptions](../../content/axioms/bounding-number-aleph-one.md).
The equivalence itself requires no extra axiom.

The [independence certificate](../../lean/TopologyByExample/Axioms/Independence/ScaleEscapeCertificate.lean)
uses the [sentence for the bounding number](../../lean/TopologyByExample/Axioms/Independence/CardinalCharacteristics.lean)
and its two countable transitive models. The equivalence shows why
that sentence represents the topological question in the ambient
universe. This avoids having to translate the topology separately
into first-order set theory.

200. [`compact-sets-countable k-analytic ~countable`](../../content/spaces/scale-with-escape-point/index.md) with [complementary exclusion](../../content/theorems/k-analytic-countable-compact-sets-imply-countable-above-aleph-one.md)

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
