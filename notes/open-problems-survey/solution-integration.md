# Integrating open-problem solutions into the main theory

Open-problem solutions are first written under `lean/TopologyByExample/OpenProblems/`: in `Solutions/` when passes
1 and 2 began, and now in the bundled modules of `Resolved/`. The library
never imports them (`docs/agents/lean.md`, "Keeping solution builds incremental"), so reusable mathematics proved
there is invisible to the rest of the project until it is moved. This note records the integration passes: each
pass takes the solutions merged since the previous watermark, moves their spaces and general theorems into
`Spaces/` and `Theorems/` (with `content/spaces` and `content/theorems` records where they fit), leaves each
solution a thin wrapper around library results, and then looks for generalisations that settle further problems.

## Conventions

- Keep every declaration named by `data/open-problems/solutions/*.yaml` in its solution module, with its full name.
  Moved helpers may keep an `OpenProblems.Solutions.*` namespace when other files already name them (as with
  `Spaces/Wallace/*`); new library declarations get mathematical names.
- Definitions that live only in a statement module block extraction. Move the definition into the library and
  leave `abbrev Old := New` in the statement module. Where the statement's definition is equivalent to an
  existing library notion but not definitionally equal, prove the equivalence in
  `OpenProblems/DefinitionBridges.lean` or `OpenProblems/CoveringBridges.lean` and convert in the wrapper.
- Keep the original authors, copyright and AI disclosure on extracted code.

## Pass 1 (2026-12-14): merges from 2026-12-13 to f9e10af9a

**Watermark: f9e10af9a** (the last first-parent merge on `main` covered).

Extracted, among others: Ellentuck and van Douwen's Ω countable metacompactness; the homeomorphism-group
obstructions of #652–#658; the Erdős, Duncan and dyadic ℓ² compact-open results; a single countable-support
Σ-product (three earlier definitions); the incidence-realisation theory of #659; the tail-topology group; the
marked-word space and the countable subsets of ω₁; the Bing cone, comb cylinder, club fan and stationary staircase;
the #660 witness spaces (content records for about fifty of them); the compact abelian determined-group theory;
the Hajnal free-set and Shelah open-set-count theory; the CH Hurewicz square; C_p(ω₁+1); Rudin's tree; Tsaban's
CH space; the pseudo-arc's non-pseudo-contractibility; and the Ψ-space Fréchet-group obstruction. Statement
definitions moved to the library: `Theorems/{GeneralTopologyDefinitions,TopologicalGroupDefinitions,CpDefinitions,
CardinalInvariantDefinitions,Orthocompactness}.lean`, `Theorems/CompactAbelian/Determined.lean`.

New resolutions found by the theory engine and by generalising the extracted results: 27 curated frontier
refutations, 56 curated frontier witnesses, TBE-OP-5961, 5963, 5971, 5973 (conditional coordinate swaps on
Erdős-type spaces), 6006, 6007, 6008 (compact-open groups of the RSW space and Rudin's spaces), 0798, 0978, 1816,
3053 (Tsaban's space under CH) and 2275, 2761, 3194, 3203 (C_p(ω₁+1)). TBE-OP-0297's record was repointed at a
proof of its own statement.

### Left for a later pass

- Older monograph solutions with their own helper trees: TbeOp0316 (dimension tools), TbeOp0336, TbeOp0677,
  TbeOp0281, `Solutions/TbeOp0051/*`, TbeOp0568, TbeOp0140; the remaining `Solutions/ScottBool/*`,
  `Solutions/TbeOp3216/*` and TbeOp0752's matrix machinery.
- `IsMengerSpace ↔ Menger` bridge (done in pass 2); `IsScreenable`,
  `IsWeaklyThetaRefinable`, `openSetCount`, `topSpread` still live in statement modules.
- Content gaps: a Σ-product family record; a page for the dyadic ℓ² group; transfers for uniform cones
  (metacompactness, countable tightness), for the dense-point extension, and for finite-support extensions.
- Open leads: TBE-OP-6002 (Novák space; the answer seems to depend on the choice of the remainder), 2758, 1890,
  3874, 3499, 4152, 4392 (C_p(ω₁+1) hereditary covering properties), 2265, 5984, 4669.

## Pass 2 (2026-12-14, completed 2026-12-23): merges after f9e10af9a, up to 85ad1bda4

**Watermark: 85ad1bda4**, the last merge on `main` that the pass surveyed. Solutions merged after it have not been
looked at. The survey of the range is the one made for #1741: it left the pure-witness curated frontier files after
a5864ad71 and the forcing and set-theory files in place.

The first part was done on 2026-12-14. The second was first written in #1741 on the `Solutions/` files of
85ad1bda4. By the time it was brought to `main` those files had been bundled into `Resolved/`, and part of the
material had reached the library independently, so it was redone selectively: what follows describes what is on
`main`, not what #1741 did.

### Done on 2026-12-14

- The coset-topology Boolean group of #684 (`Spaces/CosetTopologyGroup/*`, from `Solutions/TbeOp6221/*`), the
  cone-dihedral space's homeomorphism-group properties (`Spaces/ConeDihedral/Properties`), the lexicographic-plane
  group of TbeOp11087 (`Spaces/LexicographicPlaneGroup`), the contact-graph centre instances
  (`Spaces/ContactLimits`).
- The Gruenhage–Moore ω-Toronto space (`Spaces/OmegaTorontoSpace`), the homogeneous filter isomorphic to its
  Fubini square (`Theorems/Filters/IdempotentHomogeneousFilter`), the neutral point-picking game
  (`Theorems/GameNeutral`).
- Upper-set topologies on well-orders (`Theorems/WellOrderUpperSets`), `Spaces/OmegaOneTopNoetherian` and
  `Spaces/RigidWellOrderForest` (from RigidBlocks and WellOrderTails).
- Content: 35 theorem records for library results the batches added, four space records (branch space, Hausdorff
  branch space, fence fan, dyadic ℓ² group), and records for the cone-dihedral space, the lexicographic plane and
  the ω-Toronto space. Three unknown cells of the dcpo/core-compact problem are now derived and were removed.

### Done on 2026-12-23

Seven library modules, stated without any catalogue definition. The solutions in `Resolved/` apply them, and every
awarded declaration keeps its name, statement and file.

| Library module | Result | From (`Resolved/`) |
|---|---|---|
| `Theorems/CdhMetrizable` | second-countable countable dense homogeneous spaces are metrizable | `MultiCatLayer051` |
| `Theorems/StoneCechDimension` | `X` normal, dim `X` ≤ n ⇒ dim β`X` ≤ n; closures in β`X` of closed sets with empty finite intersection | `MultiCatLayer069` |
| `Theorems/LineCircleSubgroups` | a Hausdorff group containing ℝ and the circle contains a closed square, so neither it nor its Stone–Čech compactification has dim ≤ 1; locally compact subgroups are closed | `TopologicalGroups`, `MultiCatLayer067`, `MultiCatLayer069` |
| `Theorems/FixedPointProducts` | fixed points and homogeneity of (path connected) × (totally path disconnected); fixed points of Sierpiński powers and their products with T₁ spaces | `MultiCatLayer013` |
| `Theorems/FreeGroupCountableCompactness` | countable compactness is determined by the free topological group | `ArhangelskiiTkachenkoGroups2Part02` |
| `Theorems/BoundedFunctionRFactorizable` | groups of bounded functions with the pointwise topology are ℝ-factorizable | `ArhangelskiiTkachenkoGroups2` |
| `Theorems/RaikovCompleteAbelian` | complete abelian groups are Raĭkov complete | `MultiCatLayer031` |

`isMengerSpace_iff_menger` is in `OpenProblems/DefinitionBridges.lean`, beside the Hurewicz bridge. Private or
duplicate copies were replaced by existing library results: countable dense homogeneity of the cofinite topology
(`CofiniteTopology.countableDenseHomogeneousSpace`), asphericity and torsion in products
(`not_asphericalSpace_prod_left`, `not_torsionFreeFundamentalGroupSpace_prod_left`).

### Not moved, and why

- **Already in the library** when the port was made: separable CDH ⇒ T₁ (`Theorems/CdhSeparation`), the cofinite CDH
  theorem, column refinements (`Theorems/Consolidated/GeneralLayer025`), the free topological groups
  (`Theorems/Consolidated/FreeGroups`, `Theorems/MarkovFree`), `Spaces/UltrafilterCoherence`, and the swelling lemma
  of the covering-dimension tools (`Theorems/CoveringDimCountableSum`, `Theorems/CWComplexExclusions`).
- **Used by one problem family only**, so that moving them would only relocate code: the coded fan, adaptive
  core-compact, rigid double ultrafilter, dyadic affine Alexandrov, βℕ-branch, supercontinuum pointwise-interior,
  ultrafilter–cocountable sum, McCord six-point, specializing-point sphere and Sierpiński-tail spaces; approach-space
  exponentiability; the sine-curve local separating points. A space should move when it gets a content record.
- **Statement-only definitions** (`CpSpace`, `topSpread`, `topPiWeight`, `openSetCount`, `IsScreenable`, `starPoint`,
  `IsMooreSpace`, `IsWeaklyThetaRefinable`, `TwoWinsG1`, `IsCechComplete`, `AreMutuallySeparated`,
  `IsLocalSeparatingPoint`, `AreMEquivalent`, `IsMarkovFreeTopGroup`). No library module needs them, and most are in
  `OpenProblems/Definitions.lean`, on which about 950 modules depend. Move one when a library theorem has to
  mention it.

### Left for a later pass

- The average-extension criterion for `C_p`-spaces (`Resolved/MultiCatLayer027`, `AverageTransfer.Data`) and its use
  for countable compactness (`Resolved/MultiCatLayer029`, `Averages`): general enough for the library, but it should
  be restated for the library's `LEquivalent` first.
- The sobriety criteria for Scott topologies (`TbeOp0221` in `Resolved/QagtPartQ3Part02`) and the sober multiplier
  built on them (`Resolved/QagtPartQ3Part03`). They are short consequences of Mathlib's `Topology.IsScott`, stated for
  the catalogue's `scottTop` and `IsSoberSpace`.
- The `ConnectedFilter` cuts, TbeOp3157/3158 and the free Boolean group files.
- Candidates merged between a5864ad71 and 85ad1bda4: the compact-open homeomorphism-group refutations (#871),
  `FreePGroup` (#794), van Mill's homogeneous Corson compactum (#766), `BetaCofinite` and `ContainsBetaNat` (#799),
  Katětov–Shirota (#790), countably compact minimal groups (#742), `HomeomorphismProfiles` (#784, #796, #808). This
  list is taken from #1741; whether these have reached the library since was not checked.
- Leads: βℕ (a non-discrete space with a countable dense set of isolated points is not CDH) for TBE-OP-10208, 10702,
  10787, 10462, 10886, 10887; the five-point semiregular space for 10498 and 9276; McCord's six-point space for
  10246; a Sierpiński whisker on ℝ for 10680 and 10230. TBE-OP-9111 is not settled by the TbeOp11145 space (it is
  well-filtered). Whether these problems are still open was not rechecked.

This note was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it. The completion of pass 2 was first written by Antigravity (Google's AI
model) in #1741, and was redone for the current library and recorded here by Claude Opus 5.6 (Anthropic's AI model),
both working under the direction of David R. MacIver.
