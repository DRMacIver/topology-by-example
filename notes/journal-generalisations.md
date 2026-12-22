# From pattern matrices to prescribed tightness jumps

The starting point is the countable rectangle theorem in
[paper 27](../journal/00027-no-dense-zero-dim-subspace-cp/).
The theorem [`TbeOp0838.exists_patterns`](../lean/TopologyByExample/Theorems/Consolidated/TbeOp0838.lean)
gives an interval-valued colouring on the third successor of the continuum.
After extracting a common root from countable supports, one can prescribe the entire
cross-table on a pair of disjoint remainders, even after thinning to any subfamily
of the original cardinality. Use this last freedom to fix all countable tables
of local data before choosing the pair.

## Matching observations

[Paper 46](../journal/00046-shakhmatov-tightness-countably-compact-squares/)
uses this theorem for a single bit observation of a column of bit pairs.
[PatternGroups](../lean/TopologyByExample/Theorems/PatternGroups.lean) separates
the argument into the following steps.

1. `replace_column` works with arbitrary abelian groups V and W with |W| < |V|.
   Given an additive observation into W, change the column on its zero positions
   outside the root by adding the same nonzero letter there. Two constant changes
   have identical observations by pigeonhole. Their difference works, even if
   the changed set is infinite and the observation is discontinuous.
2. `match_points` takes countable V and W, a surjection onto the nonzero letters,
   and a countably supported observation and countable test set at each index.
   It finds an earlier observation agreeing with a later one on all the later tests.
   The root entries agree by thinning. The rectangle realises the replacement
   entries everywhere else on the earlier support.
3. `compact_piece` and `omegaBounded` use all additive bit observations on a
   common countable support. Their defining equations are closed. Taking the
   union of countably many supports keeps a countable family in a compact piece.
4. `small_dense_set` applies matching to tuples. For an n-bit alphabet, k < n
   gives a smaller output group. A long left-separated sequence would supply
   tests contradicting matching. At n, `power_large` uses the coordinate
   projections to separate every bounded set of rows from zero in one column.
5. [`PowerPadding.padded_tightness`](../lean/TopologyByExample/Theorems/PowerPadding.lean)
   gives the exact effect of multiplying by a Boolean cube of uncountable weight μ
   on every nonempty power of size at most μ. The resulting tightness is the
   maximum of μ and the original power's tightness.
   [`FinitePowerJumps.exists_group`](../lean/TopologyByExample/OpenProblems/Resolved/FinitePowerJumps.lean)
   takes μ to be the second successor of the continuum and prescribes the jump
   at any positive finite n. Its specialisation `cube_jump` proves TBE-OP-11254.

## Other choices of combinatorial input

These are separate constructions. Their hypotheses matter when selecting a tool.

| Paper | What to look for | Lean entry point |
| --- | --- | --- |
| 1 | Homogeneity with prescribed infinite cellularity | [exists_homogeneous_compact_cellularity](../lean/TopologyByExample/Spaces/TinyBundle014.lean) |
| 17 | A square obstruction in a Fréchet–Urysohn group | [square_uncountable_tightness](../lean/TopologyByExample/OpenProblems/Resolved/MultiCatLayer071.lean) |
| 24 | A matrix for spread versus hereditary Lindelöf degree | [exists_matrixColor](../lean/TopologyByExample/Theorems/Consolidated/TbeOp0442.lean) and [hit_of_matrix](../lean/TopologyByExample/OpenProblems/Resolved/TkachukCpOpenProblemsPart02.lean) |
| 32 | Connectedness via countable projections | [connected_dense_of_countable_projections](../lean/TopologyByExample/OpenProblems/Resolved/GeneralAndOrdered.lean) |
| 54 | A filter represented by ranked cuts | [exists_cuts](../lean/TopologyByExample/Theorems/Consolidated/GeneralLayer020.lean) and [topology_of_cuts](../lean/TopologyByExample/Theorems/SparseTwin004.lean) |
| 60 | Simultaneous splitting of finite tuples under cardinal arithmetic hypotheses | [exists_family_of_arithmetic](../lean/TopologyByExample/Cardinals/LargePowerBranchClassification.lean) |

## Circle maps and quotients

[CircleRank](../lean/TopologyByExample/OpenProblems/Resolved/CircleRank.lean)
extends paper 9's two-cycle argument to any finite family of distinguished triangles
in a complete graph. The tower stays fixed. The quotient of continuous circle maps
by those admitting a continuous real angle is countable for compact second-countable
Hausdorff spaces. Its integral rank on the generic tower with trivial initial stage is
therefore exactly countably infinite (`tower_rank`). The theorem `exists_curve`
includes homogeneity, indecomposability, metrizability and dimension one.

[CircleDescent](../lean/TopologyByExample/OpenProblems/Resolved/CircleDescent.lean)
extends paper 56. A partition of unity averages local angles, whose differences
are constant along connected fibres. The theorem `descend_of_fibre_angles` only
requires lifts on the fibres for the given map. When all fibre maps lift,
`CircleRank.pullbackEquiv` identifies the two modules of circle classes.
In particular `CircleRank.quotient_rank` gives countably infinite rank on every
Hausdorff quotient of the tower by tree-like fibres, without openness.
These statements use the concrete quotient of circle maps throughout. No comparison
with an abstract Čech cohomology functor is required or asserted.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
