/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# The real line refined by removable sets

Call a set of reals *removable* if its closure is countable. We refine the topology of the real
line by declaring open every set which contains, around each of its points `x`, an ordinary open
neighbourhood of `x` minus a removable set avoiding `x`.

* A set is dense in the refinement exactly when it is dense in the ordinary sense, since a
  removable set cannot contain a set whose closure has nonempty interior. Every homeomorphism of
  the real line preserves removable sets, so it is a homeomorphism of the refinement, and countable
  dense homogeneity follows from that of the real line.
* Every subspace is separable: for each rational interval take its whole trace on the subspace
  if this trace is countable and otherwise a countable ordinarily dense subset of it.
* The space is Hausdorff but not regular: the set `{1 / (n + 1)}` is closed, yet any open set
  around it meets every neighbourhood of `0`. Hence it is not paracompact, so not hereditarily
  paracompact.

The declarations are in the namespace `TopologyByExample.RemovableRefinement`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.RemovableRefinement

/-- A set of reals is removable if its closure is countable. -/
def Removable (R : Set ℝ) : Prop := (closure R).Countable

/-- A removable set is countable. -/
theorem removableCountable {R : Set ℝ} (h : Removable R) : R.Countable := h.mono subset_closure

/-- The union of two removable sets is removable. -/
theorem removableUnion {R S : Set ℝ} (hR : Removable R) (hS : Removable S) :
    Removable (R ∪ S) := by
  unfold Removable; rw [closure_union]; exact hR.union hS

/-- A nonempty open set of reals is uncountable. -/
theorem notCountableOfIsOpen {U : Set ℝ} (hU : IsOpen U) {x : ℝ} (hx : x ∈ U) :
    ¬ U.Countable := by
  intro hc
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU x hx
  rw [Real.ball_eq_Ioo] at hball
  have := (hc.mono hball).le_aleph0
  rw [mk_Ioo_real (by linarith)] at this
  exact absurd this (not_le.2 aleph0_lt_continuum)

/-- A removable set does not contain a set whose closure contains a nonempty open set. -/
theorem existsNotMem {U S R : Set ℝ} (hU : IsOpen U) {x : ℝ} (hx : x ∈ U)
    (hUS : U ⊆ closure S) (hR : Removable R) : ∃ s ∈ S, s ∉ R := by
  by_contra! h
  exact notCountableOfIsOpen hU hx ((hR.mono (closure_mono h)).mono hUS)

/-- The real line with the refined topology. -/
@[ext] structure Refined : Type where
  /-- The underlying real number. -/
  r : ℝ

/-- The refined topology: a set is open if it contains, around each of its points, an open
neighbourhood minus a removable set avoiding the point. -/
instance : TopologicalSpace Refined where
  IsOpen O := ∀ x ∈ O, ∃ U : Set ℝ, IsOpen U ∧ x.r ∈ U ∧ ∃ R : Set ℝ, Removable R ∧ x.r ∉ R ∧
    ∀ y : Refined, y.r ∈ U → y.r ∉ R → y ∈ O
  isOpen_univ x _ := ⟨univ, isOpen_univ, trivial, ∅, by simp [Removable], by simp,
    fun _ _ _ ↦ trivial⟩
  isOpen_inter O₁ O₂ h₁ h₂ x hx := by
    obtain ⟨U₁, hU₁, hx₁, R₁, hR₁, hxR₁, hs₁⟩ := h₁ x hx.1
    obtain ⟨U₂, hU₂, hx₂, R₂, hR₂, hxR₂, hs₂⟩ := h₂ x hx.2
    exact ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hx₁, hx₂⟩, R₁ ∪ R₂, removableUnion hR₁ hR₂,
      fun h ↦ h.elim hxR₁ hxR₂, fun y hy hyR ↦ ⟨hs₁ y hy.1 fun h ↦ hyR (Or.inl h),
        hs₂ y hy.2 fun h ↦ hyR (Or.inr h)⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨O, hO, hxO⟩ := mem_sUnion.1 hx
    obtain ⟨U, hU, hxU, R, hR, hxR, hs⟩ := hS O hO x hxO
    exact ⟨U, hU, hxU, R, hR, hxR, fun y hy hyR ↦ subset_sUnion_of_mem hO (hs y hy hyR)⟩

theorem isOpenOfIsOpen {U : Set ℝ} (hU : IsOpen U) : IsOpen (Refined.r ⁻¹' U) :=
  fun _ hx ↦ ⟨U, hU, hx, ∅, by simp [Removable], by simp, fun _ hy _ ↦ hy⟩

theorem continuousR : Continuous Refined.r :=
  continuous_def.2 fun _ hU ↦ isOpenOfIsOpen hU

instance : T2Space Refined :=
  T2Space.of_injective_continuous (f := Refined.r) (fun _ _ h ↦ Refined.ext h) continuousR

/-- A homeomorphism of the real line is continuous for the refined topology. -/
theorem continuousLift (h : ℝ ≃ₜ ℝ) : Continuous (fun x : Refined ↦ (⟨h x.r⟩ : Refined)) := by
  refine continuous_def.2 fun O hO x hx ↦ ?_
  obtain ⟨U, hU, hxU, R, hR, hxR, hs⟩ := hO _ hx
  refine ⟨h ⁻¹' U, hU.preimage h.continuous, hxU, h ⁻¹' R, ?_, hxR,
    fun y hy hyR ↦ hs ⟨h y.r⟩ hy hyR⟩
  unfold Removable
  rw [← h.preimage_closure]
  exact hR.preimage h.injective

/-- A homeomorphism of the real line as a homeomorphism of the refinement. -/
def lift (h : ℝ ≃ₜ ℝ) : Refined ≃ₜ Refined where
  toFun x := ⟨h x.r⟩
  invFun x := ⟨h.symm x.r⟩
  left_inv x := Refined.ext (h.symm_apply_apply x.r)
  right_inv x := Refined.ext (h.apply_symm_apply x.r)
  continuous_toFun := continuousLift h
  continuous_invFun := continuousLift h.symm

theorem denseIff (D : Set Refined) : Dense D ↔ Dense (Refined.r '' D) := by
  constructor
  · intro hD
    refine dense_iff_inter_open.2 fun U hU ⟨u, hu⟩ ↦ ?_
    obtain ⟨d, hdU, hdD⟩ := dense_iff_inter_open.1 hD _ (isOpenOfIsOpen hU) ⟨⟨u⟩, hu⟩
    exact ⟨d.r, hdU, d, hdD, rfl⟩
  · intro hD
    refine dense_iff_inter_open.2 fun O hO ⟨x, hx⟩ ↦ ?_
    obtain ⟨U, hU, hxU, R, hR, hxR, hs⟩ := hO x hx
    obtain ⟨s, ⟨hsU, d, hdD, rfl⟩, hsR⟩ :=
      existsNotMem hU hxU (hD.open_subset_closure_inter hU) hR
    exact ⟨d, hs d hsU hsR, hdD⟩

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace Refined := by
  refine ⟨fun D₁ D₂ hc₁ hd₁ hc₂ hd₂ ↦ ?_⟩
  obtain ⟨h, hh⟩ := PolishSpaces.realLine_countableDenseHomogeneous.out (Refined.r '' D₁)
    (Refined.r '' D₂) (hc₁.image _) ((denseIff D₁).1 hd₁) (hc₂.image _) ((denseIff D₂).1 hd₂)
  refine ⟨lift h, (Set.image_injective.2 (fun a b h ↦ Refined.ext h)) ?_⟩
  rw [image_image, ← hh, image_image]
  rfl

theorem hereditarilySeparableSpace : HereditarilySeparableSpace Refined := by
  refine ⟨fun S ↦ ?_⟩
  let T : Set ℝ := Refined.r '' S
  let I : ℚ × ℚ → Set ℝ := fun pq ↦ Ioo (pq.1 : ℝ) pq.2
  have hC : ∀ pq : ℚ × ℚ, ∃ C : Set ℝ, C.Countable ∧ C ⊆ T ∩ I pq ∧
      T ∩ I pq ⊆ closure C ∧ ((T ∩ I pq).Countable → C = T ∩ I pq) := by
    intro pq
    by_cases hc : (T ∩ I pq).Countable
    · exact ⟨_, hc, subset_rfl, subset_closure, fun _ ↦ rfl⟩
    · obtain ⟨C, hCc, hCs, hCd⟩ := TopologicalSpace.exists_countable_dense_subset (T ∩ I pq)
      exact ⟨C, hCc, hCs, hCd, fun h ↦ absurd h hc⟩
  choose C hCc hCsub hCcl hCeq using hC
  let C₀ : Set ℝ := ⋃ pq, C pq
  have hC₀ : (Refined.r ⁻¹' C₀).Countable :=
    (countable_iUnion hCc).preimage (fun a b h ↦ Refined.ext h)
  refine ⟨⟨Subtype.val ⁻¹' (Refined.r ⁻¹' C₀), hC₀.preimage Subtype.val_injective, ?_⟩⟩
  rw [Subtype.dense_iff, Subtype.image_preimage_coe]
  intro a ha
  rw [mem_closure_iff]
  intro O hO haO
  obtain ⟨U, hU, haU, R, hR, haR, hs⟩ := hO a haO
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU a.r haU
  obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show a.r - ε < a.r by linarith)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show a.r < a.r + ε by linarith)
  have hIU : I (p, q) ⊆ U := fun y hy ↦ hball (by
    rw [Real.ball_eq_Ioo]; exact ⟨by linarith [hy.1], by linarith [hy.2]⟩)
  have haI : a.r ∈ I (p, q) := ⟨hp2, hq1⟩
  by_cases hcount : (T ∩ I (p, q)).Countable
  · have haC : a.r ∈ C (p, q) := by rw [hCeq _ hcount]; exact ⟨⟨a, ha, rfl⟩, haI⟩
    exact ⟨a, haO, ha, mem_iUnion.2 ⟨_, haC⟩⟩
  · have hsub : ¬ C (p, q) ⊆ R := fun h ↦
      hcount ((hR.mono (closure_mono h)).mono (hCcl _))
    obtain ⟨s, hsC, hsR⟩ := not_subset.1 hsub
    obtain ⟨⟨b, hbS, rfl⟩, hsI⟩ := hCsub _ hsC
    exact ⟨b, hs b (hIU hsI) hsR, hbS, mem_iUnion.2 ⟨_, hsC⟩⟩

/-- The closed sequence `1 / (n + 1)`. -/
noncomputable def seqSet : Set ℝ := range fun n : ℕ ↦ 1 / ((n : ℝ) + 1)

theorem removableSeqSet : Removable seqSet := by
  have hK := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).isCompact_insert_range
  have : closure seqSet ⊆ insert 0 seqSet :=
    closure_minimal (subset_insert _ _) hK.isClosed
  exact ((countable_range _).insert 0).mono this

theorem notRegularSpace : ¬ RegularSpace Refined := by
  intro _
  have hF : IsClosed (Refined.r ⁻¹' seqSet) := by
    rw [← isOpen_compl_iff]
    intro x hx
    exact ⟨univ, isOpen_univ, trivial, seqSet, removableSeqSet, hx, fun y _ hy ↦ hy⟩
  have h0 : (⟨0⟩ : Refined) ∉ Refined.r ⁻¹' seqSet := by
    rintro ⟨n, hn⟩
    have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    simp only at hn
    linarith
  have hdis := RegularSpace.regular hF h0
  obtain ⟨V, ⟨hV, hFV⟩, W, ⟨h0W, hW⟩, hVW⟩ :=
    ((hasBasis_nhdsSet _).disjoint_iff (nhds_basis_opens _)).1 hdis
  obtain ⟨U₀, hU₀, h0U₀, R₀, hR₀, -, hs₀⟩ := hW _ h0W
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU₀ 0 h0U₀
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have hxV : (⟨1 / ((n : ℝ) + 1)⟩ : Refined) ∈ V := hFV ⟨n, rfl⟩
  obtain ⟨U₁, hU₁, hxU₁, R₁, hR₁, -, hs₁⟩ := hV _ hxV
  have hxU₀ : (1 / ((n : ℝ) + 1) : ℝ) ∈ U₀ := hball (by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by positivity)]; exact hn)
  obtain ⟨z, hz, hzR⟩ := existsNotMem (hU₀.inter hU₁) ⟨hxU₀, hxU₁⟩ subset_closure
    (removableUnion hR₀ hR₁)
  exact Set.disjoint_left.1 hVW (hs₁ ⟨z⟩ hz.2 fun h ↦ hzR (Or.inr h))
    (hs₀ ⟨z⟩ hz.1 fun h ↦ hzR (Or.inl h))

theorem notHereditarilyParacompactSpace : ¬ HereditarilyParacompactSpace Refined := by
  intro h
  have : ParacompactSpace Refined :=
    (Homeomorph.Set.univ Refined).paracompactSpace_iff.1 (h.out univ)
  exact notRegularSpace inferInstance

end TopologyByExample.RemovableRefinement
