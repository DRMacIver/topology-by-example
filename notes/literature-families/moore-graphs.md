# Moore spaces from finite matrices

LaBerge and Landver’s *Reflection and weakly collectionwise Hausdorff
spaces*, Theorems 1–3, uses a matrix construction to encode separation
questions. We allow arbitrary finite matrices for ordered pairs of distinct
vertices. A point in a matrix is an isolated edge. At a vertex, a basic
neighbourhood consists of the vertex and the incident edges whose
corresponding label is at least a chosen threshold.

## Reflection and metrizability

Two such neighbourhoods intersect exactly when some edge attains the
two thresholds. Thresholds giving disjoint neighbourhoods therefore
solve a simultaneous system of finite constraints. The same description
works in subspaces, where a threshold need account only for edges and
endpoints still present. These thresholds give a metric by separating
the stars and treating the leftover edges as isolated points.

Conversely, decreasing local bases around a closed discrete set in a
first countable Hausdorff space give a finite intersection matrix at
each pair of points. Two further bipartite matrices code the conditions
for a strong development and the containment of convergent sequences
in prescribed neighbourhoods. These reductions identify TBE-OP-0131
and TBE-OP-2947 with the reflection principle TBE-OP-0098. The
existence assertion TBE-OP-2552 is equivalent to its negation.

## Examples

* On $\omega_2$, use the discrepancy between the lengths of two
  ordinal walks. One edge at the discrepancy bound suffices. Coherence
  gives simultaneous thresholds on each bounded subspace, whereas
  every set of size $\aleph_2$ has pairs with arbitrarily large
  discrepancies. This gives negative consistency results for both
  TBE-OP-0098 and the weak separation question TBE-OP-3682. The square
  hypothesis here omits closedness. The stronger principle in the
  constructible universe suffices.
* On two copies of $\omega_1$, the bipartite graph from coherent
  finite-to-one functions is separated within each of three colours.
  The two vertex classes together cannot be separated. This gives
  TBE-OP-3411 in ZFC.
* Under Martin’s axiom at $\aleph_1$, take the graph obtained from
  a branch space on a $Q$-set of that size. This gives a perfectly
  normal Moore space with a point-countable base that fails
  collectionwise Hausdorffness. It refutes TBE-OP-0365 and supplies
  the conclusion of TBE-OP-0758 under that hypothesis. In ZFC the
  reduction for TBE-OP-0758 applies when the given normal Moore
  space fails collectionwise Hausdorffness. The full ZFC implication
  has since been proved, in `OpenProblems/Resolved/TbeOp0758.lean`.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
