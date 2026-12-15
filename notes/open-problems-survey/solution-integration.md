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

This note was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
