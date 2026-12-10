/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3534.Basis
public import TopologyByExample.Spaces.OmegaOne

/-!
# Indicator functions on the space of ultrafilters on `ω₁`

Notation for the counterexample to submetacompactness of `C_p(βω₁)`. Here `βω₁` is the space
`Ultrafilter OmegaOne` of ultrafilters on the set of countable ordinals with its Stone topology,
a compact Hausdorff space (the same type as `TopologyByExample.StoneCechOmegaOne.Space`).

* `chi A`: the indicator function of the clopen set `{p | A ∈ p}`, an element of `C_p(βω₁)`;
* `tail`: the ultrafilters containing no initial segment `Iio α` (the uniform ultrafilters);
* `rank p`: for `p ∉ tail`, the least `β` with `Iio β ∈ p`, so that `Iio β ∈ p ↔ rank p ≤ β`;
* `vanish`: the closed set of functions vanishing on `tail`;
* `neOneBelow b`: the open set of functions different from `1` at some principal ultrafilter
  `pure i` with `i < b`.

The sets `neOneBelow b` together with the complement of `vanish` cover `C_p(βω₁)`
(`sUnion_cover`). These are standard facts, written up here by the agents.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

/-- The space `βω₁` of ultrafilters on the countable ordinals. -/
abbrev BetaOmegaOne : Type := Ultrafilter OmegaOne

/-- The indicator function of the clopen set `{p | A ∈ p}` of `βω₁`, as an element of
`C_p(βω₁)`. -/
noncomputable def chi (A : Set OmegaOne) : CpSpace BetaOmegaOne := by
  classical
  exact ⟨fun p ↦ if A ∈ p then 1 else 0, continuous_const.if (fun p hp ↦ by
    rw [IsClopen.frontier_eq ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩] at hp
    exact hp.elim) continuous_const⟩

/-- The value of `chi A` at `p` is `1` if `A ∈ p` and `0` otherwise. -/
theorem chi_apply (A : Set OmegaOne) (p : BetaOmegaOne) [Decidable (A ∈ p)] :
    (chi A).val p = if A ∈ p then 1 else 0 := by
  simp only [chi]; congr

/-- The uniform ultrafilters: those containing no initial segment `Iio α`. -/
def tail : Set BetaOmegaOne := {p | ∀ α, Iio α ∉ p}

/-- For an ultrafilter outside `tail`, the least `β` with `Iio β ∈ p`. -/
noncomputable def rank (p : BetaOmegaOne) : OmegaOne := by
  classical
  exact if h : ∃ β, Iio β ∈ p then wellFounded_lt.min {β | Iio β ∈ p} h
    else Classical.arbitrary _

/-- Outside `tail`, an initial segment `Iio β` belongs to `p` exactly when `rank p ≤ β`. -/
theorem mem_iff_rank_le {p : BetaOmegaOne} (hp : p ∉ tail) {β : OmegaOne} :
    Iio β ∈ p ↔ rank p ≤ β := by
  have h : ∃ β, Iio β ∈ p := by simpa [tail] using hp
  simp only [rank, h, ↓reduceDIte]
  exact ⟨fun hβ ↦ not_lt.1 (wellFounded_lt.not_lt_min {β | Iio β ∈ p} (x := β) hβ),
    fun hle ↦ mem_of_superset (wellFounded_lt.min_mem {β | Iio β ∈ p} h) (Iio_subset_Iio hle)⟩

/-- The functions vanishing on `tail`. -/
def vanish : Set (CpSpace BetaOmegaOne) := {g | ∀ p ∈ tail, g.val p = 0}

/-- The functions different from `1` at some `pure i` with `i < b`. -/
def neOneBelow (b : OmegaOne) : Set (CpSpace BetaOmegaOne) :=
  {g | ∃ i < b, g.val (pure i) ≠ 1}

/-- The functions vanishing on `tail` form a closed set. -/
theorem isClosed_vanish : IsClosed vanish := by
  simp only [vanish, ofPred_forall]
  exact isClosed_biInter fun p _ ↦ isClosed_eq (TbeOp3534.continuous_eval p) continuous_const

/-- Each `neOneBelow b` is open. -/
theorem isOpen_neOneBelow (b : OmegaOne) : IsOpen (neOneBelow b) := by
  have : neOneBelow b = ⋃ i ∈ Iio b, {g | g.val (pure i) ≠ 1} := by
    ext g; simp [neOneBelow]
  rw [this]
  exact isOpen_biUnion fun i _ ↦ isOpen_ne_fun (TbeOp3534.continuous_eval _) continuous_const

/-- The indicator of a bounded set vanishes on `tail`. -/
theorem chi_mem_vanish {A : Set OmegaOne} {c : OmegaOne} (hA : A ⊆ Iio c) : chi A ∈ vanish := by
  classical
  intro p hp
  have : A ∉ p := fun h ↦ hp c (mem_of_superset h hA)
  rw [chi_apply]; simp [this]

/-- The value of `chi A` at the principal ultrafilter `pure i`. -/
theorem chi_apply_pure (A : Set OmegaOne) (i : OmegaOne) [Decidable (i ∈ A)] :
    (chi A).val (pure i) = if i ∈ A then 1 else 0 := by
  classical
  rw [chi_apply]; simp only [Ultrafilter.mem_pure]

/-- The indicator of `Iio α` is different from `1` at some `pure i`, `i < ℓ`, iff `α < ℓ`. -/
theorem chi_Iio_mem_neOneBelow_iff {α ℓ : OmegaOne} : chi (Iio α) ∈ neOneBelow ℓ ↔ α < ℓ := by
  classical
  simp only [neOneBelow]
  constructor
  · rintro ⟨i, hi, hne⟩
    rw [chi_apply_pure] at hne
    exact (not_lt.1 fun h ↦ hne (by simp [h])).trans_lt hi
  · exact fun h ↦ ⟨α, h, by rw [chi_apply_pure]; simp⟩

/-- An ultrafilter containing every final segment, hence in `tail`. -/
theorem tail_nonempty : tail.Nonempty := by
  refine ⟨Ultrafilter.of atTop, fun α hα ↦ ?_⟩
  have h2 : Ici α ∈ Ultrafilter.of (atTop : Filter OmegaOne) :=
    Ultrafilter.of_le _ (Ici_mem_atTop α)
  simpa [Iio_inter_Ici] using inter_mem hα h2

/-- The sets `neOneBelow b` and the complement of `vanish` cover `C_p(βω₁)`. -/
theorem sUnion_cover : ⋃₀ (range neOneBelow ∪ {vanishᶜ}) = univ := by
  refine eq_univ_of_forall fun g ↦ ?_
  by_cases hg : g ∈ vanish
  · by_contra hcov
    have h1 : ∀ i, g.val (pure i) = 1 := fun i ↦ by
      obtain ⟨b, hb⟩ := exists_gt i
      by_contra hne
      exact hcov ⟨neOneBelow b, Or.inl ⟨b, rfl⟩, i, hb, hne⟩
    have : g.val = fun _ ↦ 1 := denseRange_pure.equalizer g.property continuous_const (funext h1)
    obtain ⟨p, hp⟩ := tail_nonempty
    have := hg p hp
    simp_all
  · exact ⟨vanishᶜ, Or.inr rfl, hg⟩

end TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne
