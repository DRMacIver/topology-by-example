/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1852.Rudin
public import TopologyByExample.OpenProblems.Solutions.TbeOp1852.ScottGlue

/-!
# The Scott space of a product of two posets with well-filtered Scott spaces

Let `P` and `Q` be posets and give `P`, `Q` and `P × Q` (with the product order) their Scott
topologies. If the Scott spaces of `P` and `Q` are well-filtered, so is the Scott space of
`P × Q` (`isWellFilteredSpace_prod`).

This is the binary case of Theorem 3.5 of Zhengmao He (preprint, *A study for
well-filtered spaces*, arXiv:2611.01518, stated there for arbitrary products of dcpos), whose
Section 3 was read directly; the proof follows the preprint's Lemma 3.4. Let `A` be a closed
set of `P × Q` minimal among the closed sets meeting every member of a nonempty filtered
family `𝒦` of compact sets.

* `snd_image_eq_fiberSet` (Claims 2 and 3 of the paper): for each `K ∈ 𝒦`, the projection
  `Prod.snd '' A` equals the set of `t` with `(q, t) ∈ A` for some `q` in the first projection
  of `A ∩ K`, and that set is Scott closed.
* `isMinimalMeeting_snd_image` (Claim 4): `Prod.snd '' A` is closed and minimal among the
  closed sets meeting the second projections of the sets `A ∩ K`.
* `mk_mem_of_mem_fst_image_of_mem_snd_image` (Claim 5): `A` contains the rectangle
  `Prod.fst '' A ×ˢ Prod.snd '' A`.

The first coordinate is handled by transport along the swap map. In the paper the
projections are shown minimal for the upper closures of the projected sets; here the
projected sets themselves are used, which is equivalent and needs no saturation. With two
factors no induction over finite sets of coordinates is needed: if the projections are the
principal ideals of `p₁` and `p₂`, the rectangle claim puts `(p₁, p₂)` in `A`, so `A` is the
principal ideal of `(p₁, p₂)`. The argument never uses the existence of directed suprema, so
the result is stated for arbitrary posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1852

open TopologyByExample.OpenProblems

section Transport

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Minimal meeting closed sets are preserved by preimages under homeomorphisms. -/
theorem IsMinimalMeeting.preimage_homeomorph (g : Y ≃ₜ X) {𝒦 : Set (Set X)} {A : Set X}
    (hA : IsMinimalMeeting 𝒦 A) : IsMinimalMeeting ((g ⁻¹' ·) '' 𝒦) (g ⁻¹' A) := by
  refine ⟨hA.1.preimage g.continuous, ?_, fun C hC hCA hCK ↦ ?_⟩
  · rintro _ ⟨K, hK, rfl⟩
    obtain ⟨x, hxA, hxK⟩ := hA.2.1 K hK
    exact ⟨g.symm x, by simpa using hxA, by simpa using hxK⟩
  have hC' : g.symm ⁻¹' C = A := by
    refine hA.2.2 _ (hC.preimage g.symm.continuous) (fun x hx ↦ ?_) fun K hK ↦ ?_
    · simpa using hCA hx
    · obtain ⟨y, hyC, hyK⟩ := hCK _ ⟨K, hK, rfl⟩
      exact ⟨g y, by simpa using hyC, hyK⟩
  ext y
  rw [mem_preimage, ← hC', mem_preimage, Homeomorph.symm_apply_apply]

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- Filtered families are preserved by taking preimages. -/
theorem FilteredFamily.preimage (g : Y → X) {𝒦 : Set (Set X)} (h : FilteredFamily 𝒦) :
    FilteredFamily ((g ⁻¹' ·) '' 𝒦) := by
  rintro _ ⟨K₁, h₁, rfl⟩ _ ⟨K₂, h₂, rfl⟩
  obtain ⟨K₃, h₃, hs⟩ := h K₁ h₁ K₂ h₂
  exact ⟨_, ⟨K₃, h₃, rfl⟩, fun x hx ↦ hs hx⟩

end Transport

variable {P Q : Type*} [PartialOrder P] [PartialOrder Q]
  [TopologicalSpace P] [IsScott P univ] [TopologicalSpace Q] [IsScott Q univ]
  [TopologicalSpace (P × Q)] [IsScott (P × Q) univ]

/-- The set of second coordinates `t` with `(q, t) ∈ A` for some `q` in the first projection
of `A ∩ K` (the set `E_λ` of He's Lemma 3.4). -/
def fiberSet (A K : Set (P × Q)) : Set Q :=
  {t | ∃ q ∈ Prod.fst '' (A ∩ K), (q, t) ∈ A}

/-- He's Claim 2: for `A` closed and `K` compact, `fiberSet A K` is Scott closed. -/
theorem isClosed_fiberSet {A K : Set (P × Q)} (hA : IsClosed A) (hK : IsCompact K) :
    IsClosed (fiberSet A K) := by
  have hlow : IsLowerSet A := IsScott.isLowerSet_of_isClosed hA
  rw [IsScott.isClosed_iff_isLowerSet_and_dirSupClosed]
  constructor
  · rintro a b hba ⟨q, hq, hqa⟩
    exact ⟨q, hq, hlow (Prod.mk_le_mk.2 ⟨le_rfl, hba⟩) hqa⟩
  intro d hd hne hdir t ht
  have hH : IsCompact (Prod.fst '' (A ∩ K)) := (hK.inter_left hA).image continuous_fst_scott
  have : (Prod.fst '' (A ∩ K) ∩ ⋂ e : d, (fun q ↦ (q, (e : Q))) ⁻¹' A).Nonempty := by
    refine hH.inter_iInter_nonempty _ (fun e ↦ hA.preimage (continuous_mk_const_right _))
      fun u ↦ ?_
    obtain ⟨e₀, he₀, hu⟩ := exists_ub_of_finset_of_directedOn (r := (· ≤ ·))
      (fun _ _ _ ↦ le_trans) hdir hne u
    obtain ⟨q, hq, hqe⟩ := hd he₀
    exact ⟨q, hq, mem_iInter₂.2 fun i hi ↦ hlow (Prod.mk_le_mk.2 ⟨le_rfl, hu i hi⟩) hqe⟩
  obtain ⟨q, hq, hall⟩ := this
  have hcl : IsClosed ((fun y ↦ (q, y)) ⁻¹' A) := hA.preimage (continuous_mk_const_left q)
  exact ⟨q, hq, IsScott.dirSupClosed_of_isClosed hcl
    (fun e he ↦ mem_iInter.1 hall ⟨e, he⟩) hne hdir ht⟩

section Claims

variable {𝒦 : Set (Set (P × Q))} {A : Set (P × Q)}

/-- He's Claim 3: the second projection of `A` is `fiberSet A K` for every `K ∈ 𝒦`; in
particular it is Scott closed. -/
theorem snd_image_eq_fiberSet (h𝒦 : ∀ K ∈ 𝒦, IsCompact K) (hfilt : FilteredFamily 𝒦)
    (hA : IsMinimalMeeting 𝒦 A) {K : Set (P × Q)} (hK : K ∈ 𝒦) :
    Prod.snd '' A = fiberSet A K := by
  refine subset_antisymm ?_ fun t ⟨q, _, hqt⟩ ↦ ⟨(q, t), hqt, rfl⟩
  have hsub : A ⊆ Prod.snd ⁻¹' fiberSet A K := by
    refine (hA.closure_inter_eq hfilt hK).symm.subset.trans (closure_minimal ?_ ?_)
    · exact fun x hx ↦ ⟨x.1, ⟨x, hx, rfl⟩, by simpa using hx.1⟩
    · exact (isClosed_fiberSet hA.1 (h𝒦 K hK)).preimage continuous_snd_scott
  rintro _ ⟨x, hx, rfl⟩
  exact hsub hx

/-- The family of second projections of the sets `A ∩ K`, `K ∈ 𝒦`. -/
def sndFamily (𝒦 : Set (Set (P × Q))) (A : Set (P × Q)) : Set (Set Q) :=
  (fun K ↦ Prod.snd '' (A ∩ K)) '' 𝒦

omit [TopologicalSpace P] [IsScott P univ] in
/-- The family of second projections is a nonempty filtered family of compact sets. -/
theorem sndFamily_props (hne : 𝒦.Nonempty) (h𝒦 : ∀ K ∈ 𝒦, IsCompact K)
    (hfilt : FilteredFamily 𝒦) (hA : IsClosed A) :
    (sndFamily 𝒦 A).Nonempty ∧ (∀ M ∈ sndFamily 𝒦 A, IsCompact M) ∧
      FilteredFamily (sndFamily 𝒦 A) := by
  refine ⟨hne.image _, ?_, ?_⟩
  · rintro _ ⟨K, hK, rfl⟩
    exact ((h𝒦 K hK).inter_left hA).image continuous_snd_scott
  · rintro _ ⟨K₁, h₁, rfl⟩ _ ⟨K₂, h₂, rfl⟩
    obtain ⟨K₃, h₃, hs⟩ := hfilt K₁ h₁ K₂ h₂
    exact ⟨_, ⟨K₃, h₃, rfl⟩, subset_inter
      (image_mono (inter_subset_inter_right _ (hs.trans inter_subset_left)))
      (image_mono (inter_subset_inter_right _ (hs.trans inter_subset_right)))⟩

/-- He's Claim 4: the second projection of `A` is closed and minimal among the closed sets
meeting every second projection of `A ∩ K`, `K ∈ 𝒦`. -/
theorem isMinimalMeeting_snd_image (hne : 𝒦.Nonempty) (h𝒦 : ∀ K ∈ 𝒦, IsCompact K)
    (hfilt : FilteredFamily 𝒦) (hA : IsMinimalMeeting 𝒦 A) :
    IsMinimalMeeting (sndFamily 𝒦 A) (Prod.snd '' A) := by
  obtain ⟨K₀, hK₀⟩ := hne
  refine ⟨?_, ?_, fun C hC hCA hCK ↦ ?_⟩
  · rw [snd_image_eq_fiberSet h𝒦 hfilt hA hK₀]
    exact isClosed_fiberSet hA.1 (h𝒦 K₀ hK₀)
  · rintro _ ⟨K, hK, rfl⟩
    obtain ⟨x, hx⟩ := hA.2.1 K hK
    exact ⟨x.2, ⟨x, hx.1, rfl⟩, ⟨x, hx, rfl⟩⟩
  have hC' : A ∩ Prod.snd ⁻¹' C = A := by
    refine hA.2.2 _ (hA.1.inter (hC.preimage continuous_snd_scott)) inter_subset_left
      fun K hK ↦ ?_
    obtain ⟨_, hcC, x, hx, rfl⟩ := hCK _ ⟨K, hK, rfl⟩
    exact ⟨x, ⟨hx.1, hcC⟩, hx.2⟩
  refine subset_antisymm hCA ?_
  rintro _ ⟨x, hx, rfl⟩
  rw [← hC'] at hx
  exact hx.2

/-- If the Scott space of `Q` is well-filtered, the second projection of `A` is the closure of a
point. -/
theorem exists_closure_singleton_eq_snd_image (hQ : IsWellFilteredSpace Q)
    (hne : 𝒦.Nonempty) (h𝒦 : ∀ K ∈ 𝒦, IsCompact K) (hfilt : FilteredFamily 𝒦)
    (hA : IsMinimalMeeting 𝒦 A) : ∃ p, closure ({p} : Set Q) = Prod.snd '' A := by
  obtain ⟨h1, h2, h3⟩ := sndFamily_props hne h𝒦 hfilt hA.1
  exact exists_closure_singleton_eq_of_isWellFilteredSpace hQ h1 h2 h3
    (isMinimalMeeting_snd_image hne h𝒦 hfilt hA)

/-- He's Claim 5: `A` contains the product of its two projections. -/
theorem mk_mem_of_mem_fst_image_of_mem_snd_image
    (h𝒦 : ∀ K ∈ 𝒦, IsCompact K) (hfilt : FilteredFamily 𝒦) (hA : IsMinimalMeeting 𝒦 A)
    {q : P} {t : Q} (hq : q ∈ Prod.fst '' A) (ht : t ∈ Prod.snd '' A) : (q, t) ∈ A := by
  have hB : IsClosed ((fun y ↦ (y, t)) ⁻¹' A) := hA.1.preimage (continuous_mk_const_right t)
  have hC : A ∩ Prod.fst ⁻¹' ((fun y ↦ (y, t)) ⁻¹' A) = A := by
    refine hA.2.2 _ (hA.1.inter (hB.preimage continuous_fst_scott)) inter_subset_left
      fun K hK ↦ ?_
    rw [snd_image_eq_fiberSet h𝒦 hfilt hA hK] at ht
    obtain ⟨_, ⟨x, hx, rfl⟩, hxt⟩ := ht
    exact ⟨x, ⟨hx.1, hxt⟩, hx.2⟩
  obtain ⟨y, hy, rfl⟩ := hq
  rw [← hC] at hy
  exact hy.2

end Claims

/-- The swap homeomorphism between the Scott spaces of `Q × P` and `P × Q`. -/
def swapHomeomorph [TopologicalSpace (Q × P)] [IsScott (Q × P) univ] : Q × P ≃ₜ P × Q where
  toEquiv := Equiv.prodComm Q P
  continuous_toFun := continuous_swap_scott
  continuous_invFun := continuous_swap_scott

/-- **He's Theorem 3.5, binary case.** If the Scott spaces of the posets `P` and `Q` are
well-filtered, so is the Scott space of `P × Q` with the product order. -/
theorem isWellFilteredSpace_prod (hP : IsWellFilteredSpace P) (hQ : IsWellFilteredSpace Q) :
    IsWellFilteredSpace (P × Q) := by
  let _ : TopologicalSpace (Q × P) := scott (Q × P) univ
  have _ : IsScott (Q × P) univ := ⟨rfl⟩
  refine isWellFilteredSpace_of_forall_isMinimalMeeting fun 𝒦 A hne h𝒦 hfilt hA ↦ ?_
  have hc : ∀ K ∈ 𝒦, IsCompact K := fun K hK ↦ (h𝒦 K hK).2.1
  obtain ⟨p₂, hp₂⟩ := exists_closure_singleton_eq_snd_image hQ hne hc hfilt hA
  let g : Q × P ≃ₜ P × Q := swapHomeomorph
  obtain ⟨p₁, hp₁⟩ := exists_closure_singleton_eq_snd_image hP (hne.image _)
    (by
      rintro _ ⟨K, hK, rfl⟩
      exact g.isCompact_preimage.2 (hc K hK))
    (hfilt.preimage g) (hA.preimage_homeomorph g)
  have he : Prod.snd '' (g ⁻¹' A) = Prod.fst '' A := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.swap, hy, rfl⟩
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.swap, (show (y.swap.swap) ∈ A by simpa using hy), rfl⟩
  rw [he, IsScott.closure_singleton] at hp₁
  rw [IsScott.closure_singleton] at hp₂
  have hp : (p₁, p₂) ∈ A := mk_mem_of_mem_fst_image_of_mem_snd_image hc hfilt hA
    (hp₁ ▸ mem_Iic.2 le_rfl) (hp₂ ▸ mem_Iic.2 le_rfl)
  refine ⟨(p₁, p₂), ?_⟩
  rw [IsScott.closure_singleton]
  refine subset_antisymm (fun x hx ↦ IsScott.isLowerSet_of_isClosed hA.1 hx hp) fun x hx ↦ ?_
  exact Prod.mk_le_mk.2 ⟨(hp₁.symm ▸ ⟨x, hx, rfl⟩ : x.1 ∈ Iic p₁),
    (hp₂.symm ▸ ⟨x, hx, rfl⟩ : x.2 ∈ Iic p₂)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1852
