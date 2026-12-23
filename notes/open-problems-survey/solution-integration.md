# Integrating open-problem solutions into the main theory

Open-problem solutions are first written under `lean/TopologyByExample/OpenProblems/Solutions/`. The library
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
- `IsMengerSpace ↔ Menger` bridge (a private copy is in the TbeOp1771 wrapper); `IsScreenable`,
  `IsWeaklyThetaRefinable`, `openSetCount`, `topSpread` still live in statement modules.
- Content gaps: a Σ-product family record; a page for the dyadic ℓ² group; transfers for uniform cones
  (metacompactness, countable tightness), for the dense-point extension, and for finite-support extensions.
- Open leads: TBE-OP-6002 (Novák space; the answer seems to depend on the choice of the remainder), 2758, 1890,
  3874, 3499, 4152, 4392 (C_p(ω₁+1) hereditary covering properties), 2265, 5984, 4669.

## Pass 2 (2026-12-14 partial; completed 2026-12-23): merges after f9e10af9a through 85ad1bda4

**Watermark: 85ad1bda4** (the last merge on `main` scanned; post-`a5864ad71` pure-witness curated frontier files
and `Forcing/` / set-theory files were left in place for the theory pipeline and separate set-theory work).

Done (2026-12-14, partial):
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

Done (2026-12-23, completion):
- **Statement-only definitions moved to the library** (with `abbrev` aliases left at original statement sites):
  `CpSpace` (+ `instTopologicalSpaceCpSpace`) → `Theorems/CpDefinitions.lean`; `topSpread`, `topPiWeight`,
  `openSetCount` → `Theorems/CardinalInvariantDefinitions.lean` (same `OpenProblems` namespace); `IsScreenable`,
  `starPoint`, `IsMooreSpace`, `IsWeaklyThetaRefinable` (`∃` form), `IsCechComplete` (all 6 sites), `TwoWinsG1`,
  `AreMutuallySeparated`, `IsLocalSeparatingPoint` → `Theorems/GeneralTopologyDefinitions.lean`; universal
  `AreMEquivalent` and curried `IsMarkovFreeTopGroup` → `Theorems/TopologicalGroupDefinitions.lean` (non-defeq
  variants in `RecentProgress3Part2`, `SpmAndArxivSurveys`, and `Opit2Ch57To70` retained). Added
  `isMengerSpace_iff_menger` to `OpenProblems/CoveringBridges.lean` and reused it in `Solutions/TbeOp1771.lean`.
- **28 new library modules extracted** (all original `Copyright`, `Authors`, and AI disclosures preserved; all
  awarded `lean_declaration` entries kept verbatim in thin `OpenProblems/Solutions/` wrappers):
  - *CDH & Noetherian*: `Theorems/CdhSeparation`, `Theorems/CdhCofinite`, `Spaces/DyadicAffineAlexandrov`,
    `Spaces/BetaNatBranchSubspace`, `Spaces/SupercontinuumPointwiseInt`, `Spaces/UltrafilterCocountableSum`.
  - *Domain theory & non-Hausdorff*: `Theorems/OrderScottSobriety` (from `TbeOp0221/Scott`),
    `Theorems/ManyChainsSoberMultiplier`, `Theorems/ApproachSpaceExponentiability`, `Spaces/AdaptiveCoreCompact`,
    `Theorems/UltrafilterCoherence`, `Spaces/RigidDoubleUltrafilter`.
  - *Homotopy & continua*: `Theorems/ColumnRefinementProperties`, `Theorems/FixedPointProducts`,
    `Spaces/McCordSixPointSpace`, `Spaces/SphereWithSpecializingPoint`, `Spaces/SierpinskiTailAttachment`,
    `Theorems/SineCurveLocalSeparating`.
  - *`C_p` theory & free groups*: `Theorems/AverageExtensionTransfer`,
    `Theorems/CountableCompactnessLEquivalence`, `Theorems/CompactCpRFactorizable`, `Spaces/CodedFanSpace`,
    `Theorems/FreeTopologicalGroups` (from `FreeGroups/{FreeTopGroup,FreeAbelianTopGroup,FreeGroupsExistence}`),
    `Theorems/MEquivalenceCountableCompactness`, `Theorems/RaikovCompletionTools` (`FreeBoolean`-independent core),
    `Theorems/CoveringDimensionNormal` (from `TbeOp1242/InvLimitTools`), `Theorems/UniversalGroupDimension`,
    `Theorems/CozeroCoveringDimension`.
- **Content**: added `content/theorems/separable-cdh-implies-t1.md` and
  `content/theorems/second-countable-cdh-implies-metrizable.md`, plus `content/spaces/k-interval/` and
  `content/spaces/countable-ultrafilter-group/`.

### Left for a later pass

- `Solutions/ConnectedFilter/Cuts.lean` (depends on `Solutions/TbeOp0375/Independent.lean`);
  `Solutions/TbeOp3158.lean` / `Solutions/TbeOp3157/Expansion.lean` (depends on `HomogeneousED` / `TbeOp0635`);
  `Solutions/FreeBoolean/*` (~18 files; only the `FreeBoolean`-independent core of
  `RaikovCompletionRFactorizable.lean` was extracted).
- Post-`a5864ad71` non-Forcing candidates noted during scan (mined directly by the theory pipeline; extract in a
  future pass as needed): `TbeOpBatch53` (`CompactOpenHomeoGroup` disproofs, #871), `FreePGroup` (#794), van Mill's
  homogeneous Corson compactum (#766), `BetaCofinite` / `ContainsBetaNat` (#799), Katětov–Shirota (#790),
  countably compact minimal groups (#742), `HomeomorphismProfiles` (#784, #796, #808).
- Leads from Pass 2 survey: βℕ (a non-discrete space with a countable dense set of isolated points is not CDH) for
  TBE-OP-10208, 10702, 10787, 10462, 10886, 10887; the five-point semiregular space for 10498 and 9276; McCord's
  six-point space for 10246; a Sierpiński whisker on ℝ for 10680 and 10230. TBE-OP-9111 is not settled by the
  TbeOp11145 space (it is well-filtered).
- Leads from the 2026-12-23 theory pipeline run: 201 `add_solution` WIP leads (`homeomorphism-groups`: 165,
  `non-hausdorff-domain-theory`: 36) and 9 enriched-only named leads were left out of `content/certificates/`
  because `solution(tbe-op-XXXX)` recipes cause generated `Slices/*/WitnessShard*.lean` files to import
  `OpenProblems.Solutions.*`, which violates the main-library dependency boundary; folding them into `Slices/*`
  requires registering their extracted spaces in `content/spaces/` first.

This note was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it. Pass 2 completion was added by Antigravity (Google's AI model) working
under the direction of David R. MacIver.
