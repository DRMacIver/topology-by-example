# Reusable theory and its first applications

The initial audit used the catalogue at `5fac2c6ac`. All targets below are expected
mathematics until the corresponding Lean proofs and claims pass verification.
Counts are direct tests of the proposed exclusions against current ZFC projections
from `enumerate_candidates` with each study's ambient properties. None matched a
recorded unconditional witness. They measure profiles in the individual studies.

1. **Pointwise convergence.** The coordinator owns the transfers, selection
   theorems and examples. Use the existing binary operator and the homeomorphism to
   the subtype of continuous functions. For a metrizable target the sets on which a
   function approximates a point in the closure to within a fixed precision cover
   every finite set in one member. An ω-Lindelöf domain lets us select countably
   many functions for each precision. Conversely use complete regularity on a finite
   set inside an open cover member, joining distinct values by a path in the target.
   A countable tightness witness at a constant function selects an ω-subcover.
   The square argument in `MengerMore.lindelof_square` extends to finite powers.
   Of 1,068 unconditional Tychonoff domains, 618 have known ω-Lindelöfness and
   280 have its negation. These are opportunities for evaluating constructions.
   Compare the two ordinal domains on either side of the endpoint ω₁, the
   Sorgenfrey line, the interval, the rationals, the discrete natural numbers and
   the second iterate on the closed ordinal interval.
2. **Homogeneity.** Finite stabilisers and clopen components predict 22 exclusions
   among Polish spaces and three in the homeomorphism-group study.
3. **Group geometry.** Arcs and Hilbert cubes predict 10 and 24 compact group
   exclusions with four in common. Locally compact versions cover 60 including
   those 30. Start with evaluation on the discrete dual of a compact abelian group.
4. **Manifolds.** Transport a maximal cell chart in a homogeneous compact connected
   CW complex. Noncontractibility, nonvanishing top mod-two homology and the
   orientation character give nested targets of one, five and ten exclusions.
5. **Free groups.** Separate reduced words by unitriangular matrices and recover
   the generator topology using continuous real functions.
6. **Finite graphs.** Factor approximations through a stage by averaging in a
   Euclidean neighbourhood and retracting. Subdivision should connect the result
   to the existing marked-walk obstructions.
7. **Hilbert cube.** Develop controlled relative extensions and matching of dense
   families of copies for van Mill's construction. The CDH and rigidity steps
   require separate proofs.
8. **Cohen names.** Generalise countable support, renaming and common-root
   arguments to certify the two-column hypothesis used for nine compact Hausdorff
   profiles in the monograph.

Each self-contained chunk gets a separate pull request after verification and
independent review. The agent consolidating pull requests handles merging.

## Where to use the results

The figures here measure the changes at integration time, relative to the
initial audit. A candidate is a possible combination of properties in a
particular study. The same example can occur in several studies.

* **Pointwise convergence.** Start with the [operator](../../content/operators/pointwise-function-space.md)
  for the countability transfers, finite powers, [selection and compact
  scattered criteria](https://github.com/DRMacIver/topology-by-example/pull/1124). Compare [restriction at the ordinal endpoint](../../content/spaces/cp-omega-one/results/restriction.md)
  and the [second iterate](../../content/spaces/cp-cp-omega-one-plus-one/index.md).
  On the original 1,068 domains, the rules recovered all 4,275 previously
  missing predictions. There were 898 for countable tightness, 377 for
  Fréchet–Urysohn, 1,045 for countable network, 1,063 for first
  countability and 892 for failure of second category.
* **CDH spaces.** In a separable T₁ CDH space without isolated points, use the
  [finite stabiliser](../../content/theorems/cdh-finite-stabiliser-connected-sets.md)
  to move a point within a connected subset of the complement of a finite set
  while fixing that finite set. In a homogeneous space, [clopen components](../../content/theorems/homogeneous-open-bihomogeneous-components.md)
  allow swaps if each component is bihomogeneous. Including deductions through
  auxiliary properties, these results removed 32 Polish, 3 homeomorphism-group and 68 Lipham candidates.
* **Group geometry.** [Compact abelian biduality](../../content/theorems/compact-abelian-bidual.md)
  leads to [arcs](../../content/theorems/compact-group-arc.md) and
  [Hilbert cubes](../../content/theorems/compact-group-hilbert-cube.md).
  The compact case removed 30 Polish candidates and the [locally compact
  extension](https://github.com/DRMacIver/topology-by-example/pull/1128) removed another 30. For locally compact Hausdorff groups the arc
  theorem requires a nontrivial connected component. The cube theorem
  assumes first countability and infinite covering dimension.
* **Manifolds.** For a connected closed manifold of dimension at least two use [mod-two top homology](../../content/theorems/compact-manifold-mod-two-top-homology.md)
  without an orientation, and [field coefficients](../../content/theorems/compact-manifold-trivial-first-homology-top-homology.md)
  when integral first homology vanishes. This removed ten homogeneous
  compact connected CW candidates. For dimension one use `Fundamental.curve_top`.
* **Free groups.** For a Tychonoff generator space, [step functions separate words](../../content/theorems/step-functions-separate-words.md)
  in the proof of [Markov's theorem](../../content/theorems/markov-free-topological-group.md).
  Both the ordinary and the [abelian](../../content/theorems/markov-free-abelian-topological-group.md)
  versions give closed generator embeddings.
* **Graphs.** [Finite graph approximation](../../content/theorems/inverse-limit-finite-graph-approximation.md)
  works at every sufficiently late stage. The [star-cover argument](../../content/theorems/marked-graph-star-cover.md)
  and finite enumeration give a [four-od obstruction](../../content/theorems/marked-four-od-triod-collision.md).
  TBE-OP-3324 still needs bonding maps, transfer of the obstruction through
  their successive expansions, and an analysis of proper subcontinua.
* **Hilbert cube.** [Relative unknotting](../../content/theorems/hilbert-cube-relative-unknotting.md)
  gives the controlled extensions needed to match the removed sets in
  [van Mill’s construction](https://github.com/DRMacIver/topology-by-example/pull/1131). The dense connected rigid open subset yields the
  refutations of TBE-OP-1345, TBE-OP-1331 and TBE-OP-3036.
* **Cohen names.** [Independent rows](../../content/theorems/cohen-independent-submatrix.md)
  and the cardinal arithmetic in the extension yield the [two-column principle with coding](../../content/axioms/cohen-two-columns.md)
  in Model 2. The [conditional embedding theorem](../../content/theorems/cohen-large-separable-compactum-contains-beta-nat.md)
  now gives nine more certified opposing exclusions among conditional
  witnesses. Among the 136 candidates without certified witnesses, three
  more now have exclusions in ordinary forcing models.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
