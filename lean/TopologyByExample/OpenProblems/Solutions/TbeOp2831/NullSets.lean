/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.NumberTheory.Transcendental.Liouville.Measure
public import Mathlib.NumberTheory.Transcendental.Liouville.Residual
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.LebesgueBridge
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces

/-!
# The uniformity of the null ideal, under CH and under `MA(ℵ₁)`

The catalogue's `nonNullCardinal` is the least cardinality of a subset of `ℝ` that is not
Lebesgue null, where null is defined by covers with open intervals of small total length. This
file shows:

* the catalogue's null sets are exactly the sets of Lebesgue measure zero
  (`isLebesgueNullReal_iff_volume_eq_zero`, from the elementary bridge proved for TBE-OP-1003);
* `ℵ₁ ≤ nonNullCardinal ≤ 𝔠`, since countable sets are null and `ℝ` is not; hence under the
  continuum hypothesis `nonNullCardinal = ℵ₁` (`nonNullCardinal_eq_aleph_one_of_ch`);
* under `MA(ℵ₁)`, every set of at most `ℵ₁` reals is null, so `ℵ₁ < nonNullCardinal`
  (`aleph_one_lt_nonNullCardinal_of_maAlephOne`).

The last item is the classical inequality `cov(M) ≤ non(N)` of Rothberger combined with
`MA(ℵ₁) ⇒ cov(M) > ℵ₁`, in the following elementary form. The Liouville numbers form a dense
`G_δ` null set `G = ⋂ₙ Uₙ`. Given `A` with `#A ≤ ℵ₁`, the closed nowhere dense sets
`((ℝ ∖ Uₙ) - a) ∩ [0, 1]`, for `n ∈ ℕ` and `a ∈ A`, are at most `ℵ₁` many, so under `MA(ℵ₁)` they
do not cover `[0, 1]` (the library's Baire category theorem for `ℵ₁` nowhere dense sets in a
compact ccc space under `MA(ℵ₁)`). A point `x` outside all of them satisfies `x + A ⊆ G`, so `A`
is a translate of a subset of a null set. This is a standard argument, written out here by the
agents; no source was read in writing this file. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set MeasureTheory Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2831

open TopologyByExample.OpenProblems.Opit2Ch38To55

/-- The catalogue's elementary null sets of reals are exactly the Lebesgue null sets. -/
theorem isLebesgueNullReal_iff_volume_eq_zero (A : Set ℝ) :
    IsLebesgueNullReal A ↔ volume A = 0 :=
  TbeOp1003.isElemNull_iff_volume_eq_zero A

/-- `ℝ` itself is not null. -/
theorem not_isLebesgueNullReal_univ : ¬ IsLebesgueNullReal (univ : Set ℝ) := by
  rw [isLebesgueNullReal_iff_volume_eq_zero, Real.volume_univ]
  exact ENNReal.top_ne_zero

/-- The family whose infimum defines `nonNullCardinal` is nonempty: it contains `𝔠`. -/
theorem continuum_mem_nonNull_set :
    𝔠 ∈ {κ : Cardinal.{0} | ∃ A : Set ℝ, ¬ IsLebesgueNullReal A ∧ #A = κ} :=
  ⟨univ, not_isLebesgueNullReal_univ, Cardinal.mk_univ_real⟩

/-- `non(N) ≤ 𝔠`. -/
theorem nonNullCardinal_le_continuum : nonNullCardinal ≤ 𝔠 :=
  csInf_le' continuum_mem_nonNull_set

/-- `ℵ₁ ≤ non(N)`: countable sets of reals are null. -/
theorem aleph_one_le_nonNullCardinal : (aleph 1 : Cardinal.{0}) ≤ nonNullCardinal := by
  refine le_csInf ⟨_, continuum_mem_nonNull_set⟩ ?_
  rintro κ ⟨A, hA, rfl⟩
  by_contra hlt
  push Not at hlt
  have hc : A.Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable]
    rw [← Cardinal.succ_aleph0] at hlt
    exact Order.lt_succ_iff.mp hlt
  exact hA ((isLebesgueNullReal_iff_volume_eq_zero A).2 (hc.measure_zero volume))

/-- Under the continuum hypothesis, `non(N) = ℵ₁`. -/
theorem nonNullCardinal_eq_aleph_one_of_ch (hCH : Cardinal.continuum.{0} = aleph 1) :
    nonNullCardinal = aleph 1 :=
  le_antisymm (hCH ▸ nonNullCardinal_le_continuum) aleph_one_le_nonNullCardinal

/-- A subset of `ℝ` with empty interior meets `[0, 1]` in a subset of the unit interval with
empty interior. -/
theorem interior_preimage_val_eq_empty {S : Set ℝ} (hS : interior S = ∅) :
    interior ((Subtype.val : unitInterval → ℝ) ⁻¹' S) = ∅ := by
  rw [eq_empty_iff_forall_notMem]
  intro y hy
  obtain ⟨W, hWsub, hWo, hyW⟩ := mem_interior.1 hy
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hWo
  have hycl : y.val ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo zero_ne_one]
    exact y.property
  obtain ⟨z, hzO, hz⟩ := mem_closure_iff.1 hycl O hO hyW
  have hsub : O ∩ Ioo 0 1 ⊆ S := fun w hw =>
    hWsub (show (⟨w, Ioo_subset_Icc_self hw.2⟩ : unitInterval) ∈ Subtype.val ⁻¹' O from hw.1)
  have : z ∈ interior S := mem_interior.2 ⟨O ∩ Ioo 0 1, hsub, hO.inter isOpen_Ioo, hzO, hz⟩
  rw [hS] at this
  exact this

/-- The unit interval satisfies the countable chain condition. -/
theorem unitInterval_ccc : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := fun _ hS hd =>
  hd.countable_of_isOpen (fun s hs => (hS s hs).1) (fun s hs => (hS s hs).2)

/-- **Under `MA(ℵ₁)`, every set of at most `ℵ₁` reals is null** (Rothberger's argument via the
Liouville numbers and Martin's axiom for `ℵ₁` nowhere dense sets). -/
theorem isLebesgueNullReal_of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa (aleph 1))
    {A : Set ℝ} (hA : #A ≤ aleph 1) : IsLebesgueNullReal A := by
  rw [isLebesgueNullReal_iff_volume_eq_zero]
  rcases A.eq_empty_or_nonempty with rfl | ⟨a₀, ha₀⟩
  · exact measure_empty
  -- the Liouville numbers: a dense `G_δ` null set
  obtain ⟨U, hUo, hGU⟩ := IsGδ.setOfPred_liouville.eq_iInter_nat
  have hUd : ∀ n, Dense (U n) := fun n =>
    dense_liouville.mono (hGU ▸ iInter_subset _ n)
  -- index the pairs `(n, a)` by `ω₁`
  have hle : #(ℕ × A) ≤ #OmegaOne := by
    have hω : #OmegaOne = aleph 1 := by
      unfold OmegaOne
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [hω, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
    calc ℵ₀ * #A ≤ max ℵ₀ #A := Cardinal.mul_le_max_of_aleph0_le_left le_rfl
      _ ≤ aleph 1 := max_le Cardinal.aleph0_lt_aleph_one.le hA
  obtain ⟨e⟩ := hle
  have : Nonempty (ℕ × A) := ⟨(0, ⟨a₀, ha₀⟩)⟩
  set f : OmegaOne → ℕ × A := Function.invFun e with hf
  have hfs : Function.Surjective f := Function.invFun_surjective e.injective
  let K : OmegaOne → Set unitInterval := fun α =>
    Subtype.val ⁻¹' ((fun y : ℝ => y + ((f α).2 : ℝ)) ⁻¹' (U (f α).1)ᶜ)
  have hKcl : ∀ α, IsClosed (K α) := fun α =>
    ((hUo _).isClosed_compl.preimage (continuous_id.add continuous_const)).preimage
      continuous_subtypeVal
  have hKnwd : ∀ α, interior (K α) = ∅ := by
    intro α
    apply interior_preimage_val_eq_empty
    have hd : Dense ((fun y : ℝ => y + ((f α).2 : ℝ)) ⁻¹' U (f α).1) := by
      have := (hUd (f α).1).preimage (Homeomorph.addRight ((f α).2 : ℝ)).isOpenMap
      exact this
    rw [preimage_compl, interior_compl, hd.closure_eq, compl_univ]
  obtain ⟨x, hx⟩ : ∃ x, x ∉ ⋃ α, K α := by
    by_contra h
    push Not at h
    exact CompactHausdorff.maAlephOne_compact_t2_ccc_not_iUnion_nowhereDense hMA
      unitInterval_ccc K hKcl hKnwd (eq_univ_of_forall h)
  have hsub : A ⊆ (fun a : ℝ => (x : ℝ) + a) ⁻¹' {y | Liouville y} := by
    intro a ha
    simp only [mem_preimage]
    rw [hGU, mem_iInter]
    intro n
    obtain ⟨α, hα⟩ := hfs (n, ⟨a, ha⟩)
    have hxα : x ∉ K α := fun h => hx (mem_iUnion.2 ⟨α, h⟩)
    simp only [K, hα, mem_preimage, mem_compl_iff, not_not] at hxα
    simpa [add_comm] using hxα
  refine measure_mono_null hsub ?_
  rw [measure_preimage_add]
  exact volume_setOfPred_liouville

/-- Under `MA(ℵ₁)`, `ℵ₁ < non(N)`. -/
theorem aleph_one_lt_nonNullCardinal_of_maAlephOne
    (hMA : SetTheory.MartinsAxiomKappa (aleph 1)) :
    (aleph 1 : Cardinal.{0}) < nonNullCardinal := by
  obtain ⟨A, hA, hcard⟩ := csInf_mem (⟨_, continuum_mem_nonNull_set⟩ :
    {κ : Cardinal.{0} | ∃ A : Set ℝ, ¬ IsLebesgueNullReal A ∧ #A = κ}.Nonempty)
  by_contra hle
  push Not at hle
  exact hA (isLebesgueNullReal_of_maAlephOne hMA (hcard.trans_le hle))

end TopologyByExample.OpenProblems.Solutions.TbeOp2831
