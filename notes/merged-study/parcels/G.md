# Parcel G (rational sequence topology) and the start of H: Lean status

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the merged study is published (`content/slices/countability-and-compactness.md`); every parcel is integrated. Where it differs from the repository, the repository is right.

Working note, not reader-facing. Written by an AI agent (Claude), 2026-11-29.

Files (both build with `lake build TopologyByExample.Spaces.RationalSequence` /
`...RationalSequenceCompactification`, no warnings, `#lint` clean, standard axioms only). Neither is
yet imported by `lean/TopologyByExample.lean`: add both when the content records land.

- `lean/TopologyByExample/Spaces/RationalSequence.lean` (parcel G)
- `lean/TopologyByExample/Spaces/RationalSequenceCompactification.lean` (parcel H, Lean part)

## Definition chosen

`RationalSequence : Type := ℝ`, `toReal : RationalSequence ≃ ℝ := Equiv.refl ℝ`.
Explicit sequences: `approx x k = ⌊x * 2 ^ k⌋ / 2 ^ k` for irrational `x`, and `approx x k = x`
(constant) for rational `x`. `seq x k := toReal.symm (approx (toReal x) k)`. The topology is
`TopologicalSpace.mkOfNhds` with `𝓝 x = pure x ⊔ map (seq x) atTop` for **every** `x`; taking the
constant sequence at rationals makes the rationals isolated without a case split in the definition.
Basic neighbourhood `basicNhd x n = insert x (seq x '' Ici n)` (`= {x}` for rational `x`).

For the page: "each irrational `x` gets the sequence of its dyadic approximations from below,
`⌊2^k x⌋/2^k`; each rational is isolated". (The sequence need not be injective; nothing needs it.)

## Declarations, `TopologyByExample.RationalSequence.*` (G)

Sequences:
- `approx`, `approx_of_irrational`, `approx_of_not_irrational`: the definition.
- `not_irrational_approx`: every term is rational.
- `tendsto_approx`: `approx x → x` in the usual topology.
- `seq`, `toReal_seq`, `not_irrational_seq`, `seq_of_not_irrational`, `seq_seq`.

Topology:
- `nhdsFilter`, `mem_nhdsFilter`; the instance `TopologicalSpace RationalSequence`.
- `nhds_eq`: `𝓝 x = pure x ⊔ map (seq x) atTop`.
- `mem_nhds_iff'`: `s ∈ 𝓝 x ↔ x ∈ s ∧ ∀ᶠ k, seq x k ∈ s`.
- `isOpen_iff`: `IsOpen s ↔ ∀ x ∈ s, ∀ᶠ k, seq x k ∈ s`.
- `nhds_of_not_irrational`, `isOpen_singleton_of_not_irrational`: rationals are isolated.
- `tendsto_seq`: `seq x → x` in the space.
- `basicNhd`, `mem_basicNhd_self`, `seq_mem_basicNhd`, `basicNhd_of_not_irrational`.
- `hasBasis_nhds`: the `basicNhd x n` (n : ℕ) form a neighbourhood basis at `x`.
- `basicNhd_mem_nhds`, `isOpen_basicNhd`, `isCompact_basicNhd`, `isClopen_basicNhd`: each basic
  neighbourhood is open, compact, clopen. (Result: zero-dimensional, a clopen basis.)

Values and facts:
- `continuous_toReal`: the topology is finer than the usual one. (Result.)
- `instT2Space`: Hausdorff. (**Value `t2`**, directly.)
- `instFirstCountableTopology`. (**Value `first-countable`**, directly.)
- `exists_not_irrational_mem_of_isOpen`, `dense_range_ratCast`: the rationals are dense.
- `instSeparableSpace`. (**Value `separable`**, directly.)
- `instLocallyCompactSpace`: locally compact (instance search gives `WeaklyLocallyCompactSpace`).
  (**Value `weakly-locally-compact`**, directly; also a result: locally compact.)
- `instTotallySeparatedSpace`: totally separated, hence totally disconnected. (Result.)
- `irrationals`, `mem_irrationals`; `basicNhd_inter_irrationals_subset`.
- `isOpen_compl_irrationals`, `isClosed_irrationals`, `isDiscrete_irrationals` (+ the
  `DiscreteTopology irrationals` instance), `isDiscrete_compl_irrationals`,
  `countable_compl_irrationals`, `cardinal_irrationals` (`#irrationals = 𝔠`),
  `not_countable_irrationals`. (Result: uncountable closed discrete subspace.)
- `not_countableExtent : ¬∀ s : Set RationalSequence, ¬s.Countable → ∃ x, AccPt x (𝓟 s)` — exactly
  the `lean` form of `content/properties/countable-extent.md`. (**Fact `countable-extent` false**.)
- `not_lindelofSpace`, `not_compactSpace`: also proved directly (cheap), though derivable.
- `not_normalSpace`: Jones's lemma via `IsClosed.not_normal_of_continuum_le_mk`. (Result.)

For H (compact sets):
- `finite_inter_irrationals_of_isCompact`: a compact set contains finitely many irrationals.
- `exists_finite_subset_biUnion_basicNhd_of_isCompact`: a compact `K` lies in
  `⋃ x ∈ A, basicNhd x 0` for a finite `A` (rational `x` contribute singletons, so this is
  "finitely many basic neighbourhoods plus a finite set").
- `tendsto_cocompact_of_finite`: if `{k | u k ∈ basicNhd x 0}` is finite for every `x`, then
  `Tendsto u atTop (cocompact _)`.
- `tendsto_of_forall_mem_basicNhd`: a sequence in `basicNhd x 0` taking each value finitely often
  converges to `x`.

Left to derivation (as in the plan): ¬Lindelöf, ¬compact (also proved directly), ¬σ-compact,
¬countably compact, ¬sequentially compact, ¬second countable, ¬metrizable.

## Declarations (H), same namespace

- `instSeqCompactSpaceOnePoint : SeqCompactSpace (OnePoint RationalSequence)`.
  (**Value `sequentially-compact`** of the compactification.)
- `not_firstCountableTopology_onePoint : ¬FirstCountableTopology (OnePoint RationalSequence)`.
  (**Value `first-countable` false** of the compactification.)

Compactness, T2 and separability of `OnePoint` come from parcel C / Mathlib instances.
