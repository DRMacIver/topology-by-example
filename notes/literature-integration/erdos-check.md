# Complete Erdős space: staged exposition audit

This is a separate statement-and-proof review after the writing pass. The review began with the staged entry. The final integration checkpoint below
records promotion and the completed verification gates; no deployment is claimed.

## Definition and source

The space page defines the subset of real ℓ² with coordinates in zero together
with the positive integer reciprocals, with the inherited norm metric. This
matches `CompleteErdos.carrier` and the `CompleteErdos` subtype. It does not use
the product topology. The zero sequence is the nonempty witness.

The original paper defines a closure of strictly positive reciprocal sequences.
The positive-closure result matches `closure_positiveCarrier`, including the
ambient space in which closure is taken. The bibliography records the checked
1940 article and its page interval. Ordinary rational-coordinate Erdős space is
not identified with this space, and its π-Base cross-id is not reused.

## Direct facts

| Record | Declaration or instance | Audit |
| --- | --- | --- |
| complete metrizability | instance | Closed coordinate restrictions in complete ℓ²; the actual metric is complete. |
| separability | instance | Each finite stage is countable; norm convergence of truncations gives density. |
| total separation | instance | The coordinate map is continuous and injective; irrational coordinate cuts separate unequal points. This does not assert that the coordinate topology equals the full norm topology. |
| cardinality continuum | `cardinal_mk` | Nonempty perfect complete metric space gives the Cantor injection; second countability and T₀ give the upper bound. Both general arguments have linked theorem pages. |
| not zero-dimensional | `not_zeroDimensionalSpace` | The linked no-small-clopen result rules out the clopen basis at zero. |
| not σ-compact | `not_sigmaCompactSpace` | Compact sets have empty interior and are closed; completeness and nonemptiness supply the Baire contradiction. |

These six facts settle all 57 main properties. The standalone exact profile
check passed before staging. The signature differs from all 223 existing spaces
under CH and under its negation.

## Space results

| Result | Declaration | Audit |
| --- | --- | --- |
| positive-coordinate closure | `closure_positiveCarrier` | Zero coordinates are replaced by positive integer reciprocals with square-summable geometric error; the norm error tends to zero. |
| no isolated points | `not_isOpen_singleton` | The finite-support and positive-coordinate subsets are disjoint and dense; both density arguments were checked. |
| square homeomorphism | `squareHomeomorph` | Even/odd extraction and interleaving preserve coordinates, have proved inverse identities, and are continuous for the norm/product norm topologies. |
| no small clopen neighbourhood | `no_small_clopen` | The index is positive because coordinate value one is excluded by the unit-ball bound. The adjacent outside point is in the same space. Its gap is bounded by twice a coordinate of the common limit. |
| zero-dimensional spheres | `sphere_zeroDimensional` | The center is arbitrary, and the coordinate convergence criterion applies after subtracting it. The proof recovers the sphere's actual topology. |
| small inductive dimension one | `smallInductiveDimension_eq_one` | Frontiers lie in spheres; ball basis gives the upper bound. The negative zero-dimensional fact gives the lower bound. No equivalence with covering or large inductive dimension is claimed. |
| compact sets have empty interior | `interior_eq_empty_of_isCompact` | The inserted reciprocal has fixed positive amplitude below the ball radius. Distinct tail coordinates give a separated sequence contained in the compact set, a contradiction. |

## General theorem pages

- `tendsto_of_coordinates_and_norm`: arbitrary index type and filter; the statement
  explicitly requires both coordinate and norm convergence. Finite-head and
  tail estimates prove norm convergence without a compactness assumption.
- `exists_limit_of_monotone_bounded`: real ℓ², nonnegative coordinates,
  coordinatewise monotonicity and a uniform norm bound; the conclusion includes
  convergence, the bound on the limit and coordinatewise domination.
- `no_compact_separated_sequence`: a compact subset of an arbitrary metric
  space, a sequence with all terms in it, and one fixed positive separation
  constant. The prose exactly matches the contradiction conclusion.
- `Perfect.exists_nat_bool_injection`: nonempty perfect subset of a complete
  metric space; the nested binary construction gives a continuous injection
  with image in that subset. Closedness and completeness ensure branch limits.
- `cardinal_mk_le_continuum_of_secondCountable_t0`: second countability and T₀,
  not a stronger separation assumption; the basis encoding is injective.

All reader-facing prose is in original wording. References are front-matter
entries. Relative links were checked against the staged destinations; rendered
links still need checking after promotion. The generated-content validator has
only the expected Wip-module warning. The full real generated Lean content assertions compiled successfully in
the scratch integration tree. All 23 local source links across 19 staged pages
resolve. These source checks do not replace the rendered-site inspection.

## Final integration checkpoint

Complete Erdős space is integrated in the task worktree with all 57 main properties settled from six direct values, seven result pages and five supporting theorem pages. The source closure, square homeomorphism and small inductive dimension one are proved. Its signature differs from all 223 preceding spaces under CH and its negation. Ten Lean modules were promoted. The separate exposition audit passed. The clean warning-free Lean build (19,293 jobs), full lint, content validation, both generator checks, all 658 Python tests and strict site build passed. The site has 1,613 pages; all 561 local links across the new space and five theorem pages resolve, including 19 Lean proof links. The database has 224 spaces and 825 theorem records, with the same seven open cells and 72 pinned source differences. No merge, push or deployment was performed.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
