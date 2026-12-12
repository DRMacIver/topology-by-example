/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Well-filteredness and coherence of Alexandroff duplicates

The inner copy controls filtered intersections of compact saturated sets,
since compact sets contained in the isolated outer layer are finite.
Distinct limits of a sequence in a T₁ space yield a noncompact intersection
of compact saturated sets in its duplicate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

private theorem finite_outer {K : Set (AlexandroffDuplicate X)}
    (hk : IsCompact K) (h : ∀ x, inner x ∉ K) : K.Finite := by
  have hc : K ⊆ ⋃ x, ({outer x} : Set (AlexandroffDuplicate X)) := by
    intro p hp
    induction p using induction with
    | inner x => exact (h x hp).elim
    | outer x => exact mem_iUnion.mpr ⟨x, rfl⟩
  obtain ⟨I, hi⟩ := hk.elim_finite_subcover _ isOpen_singleton_outer hc
  exact (I.finite_toSet.biUnion fun _ _ ↦ finite_singleton _).subset hi

private theorem saturated_inner {K : Set X} (h : IsSaturated K) : IsSaturated (inner '' K) := by
  apply isSaturated_iff_forall_specLE.mpr
  rintro _ ⟨x, hx, rfl⟩ p hp
  induction p using induction with
  | outer y =>
    exact (specLE_iff_forall_isOpen.mp hp _ (isOpen_compl_singleton_outer y)
      (inner_ne_outer x y) rfl).elim
  | inner y =>
    refine ⟨y, isSaturated_iff_forall_specLE.mp h x hx y ?_, rfl⟩
    exact specLE_iff_forall_isOpen.mpr fun U hu ↦
      specLE_iff_forall_isOpen.mp hp _ (isOpen_fst_preimage hu)

private theorem saturated_trace {K : Set (AlexandroffDuplicate X)} (h : IsSaturated K) :
    IsSaturated (inner ⁻¹' K) := by
  apply isSaturated_iff_forall_specLE.mpr
  intro x hx y hy
  refine isSaturated_iff_forall_specLE.mp h (inner x) hx (inner y) ?_
  exact specLE_iff_forall_isOpen.mpr fun U hu ↦
    specLE_iff_forall_isOpen.mp hy _ (hu.preimage continuous_inner)

private theorem refine_away {Y : Type*} {𝒦 : Set (Set Y)} (hn : 𝒦.Nonempty)
    (hd : DirectedOn (· ⊇ ·) 𝒦) {S : Set Y} (hf : S.Finite)
    (hs : ∀ x ∈ S, x ∉ ⋂₀ 𝒦) : ∃ K ∈ 𝒦, ∀ x ∈ S, x ∉ K := by
  induction S, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨K, hk⟩ := hn
    exact ⟨K, hk, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨K, hk, hx⟩ := ih fun z hz ↦ hs z (mem_insert_of_mem _ hz)
    obtain ⟨L, hl, hxl⟩ := not_forall.mp (hs x (mem_insert _ _)) |>.imp
      (fun _ ↦ not_imp.mp)
    obtain ⟨M, hm, hmk, hml⟩ := hd _ hk _ hl
    refine ⟨M, hm, ?_⟩
    rintro _ (rfl | hz) h
    · exact hxl (hml h)
    · exact hx _ hz (hmk h)

/-- Well-filteredness passes in both directions. -/
theorem wellFilteredSpace_iff :
    WellFilteredSpace (AlexandroffDuplicate X) ↔ WellFilteredSpace X := by
  constructor
  · intro h
    constructor
    intro 𝒦 hn hd hk U hu hsub
    let 𝒜 := image inner '' 𝒦
    have had : DirectedOn (· ⊇ ·) 𝒜 := by
      rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
      obtain ⟨M, hm, hmk, hml⟩ := hd K hK L hL
      exact ⟨_, ⟨M, hm, rfl⟩, image_mono hmk, image_mono hml⟩
    have hap : ∀ A ∈ 𝒜, IsCompact A ∧ IsSaturated A := by
      rintro _ ⟨K, hK, rfl⟩
      exact ⟨(hk K hK).1.image continuous_inner, saturated_inner (hk K hK).2⟩
    have hsu : ⋂₀ 𝒜 ⊆ fst ⁻¹' U := by
      intro p hp
      apply hsub
      intro K hK
      obtain ⟨x, hx, rfl⟩ := hp _ (mem_image_of_mem _ hK)
      exact hx
    obtain ⟨_, ⟨K, hK, rfl⟩, hku⟩ := h.exists_subset_of_sInter_subset 𝒜 (hn.image _) had hap
      _ (isOpen_fst_preimage hu) hsu
    exact ⟨K, hK, fun x hx ↦ hku (mem_image_of_mem _ hx)⟩
  intro h
  constructor
  intro 𝒦 hn hd hk U hu hsub
  let 𝒜 := preimage inner '' 𝒦
  have had : DirectedOn (· ⊇ ·) 𝒜 := by
    rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
    obtain ⟨M, hm, hmk, hml⟩ := hd K hK L hL
    exact ⟨_, ⟨M, hm, rfl⟩, preimage_mono hmk, preimage_mono hml⟩
  have hap : ∀ A ∈ 𝒜, IsCompact A ∧ IsSaturated A := by
    rintro _ ⟨K, hK, rfl⟩
    exact ⟨closedInnerEmbedding.isCompact_preimage (hk K hK).1, saturated_trace (hk K hK).2⟩
  have hsu : ⋂₀ 𝒜 ⊆ inner ⁻¹' U := fun x hx ↦
    hsub fun K hK ↦ hx _ (mem_image_of_mem _ hK)
  obtain ⟨_, ⟨K, hK, rfl⟩, hku⟩ := h.exists_subset_of_sInter_subset 𝒜 (hn.image _) had hap
    _ (hu.preimage continuous_inner) hsu
  have hf := finite_outer ((hk K hK).1.inter_right hu.isClosed_compl) fun x hx ↦ hx.2 (hku hx.1)
  obtain ⟨L, hl, hav⟩ := refine_away hn hd hf fun _ hx hc ↦ hx.2 (hsub hc)
  obtain ⟨M, hm, hmk, hml⟩ := hd K hK L hl
  exact ⟨M, hm, fun x hx ↦ by_contra fun he ↦ hav x ⟨hmk hx, he⟩ (hml hx)⟩

private theorem lifted_limit [T1Space X] {u : ℕ → X} {x y : X} (hx : Tendsto u atTop (𝓝 x))
    (hy : Tendsto u atTop (𝓝 y)) (hne : x ≠ y) :
    Tendsto (outer ∘ u) atTop (𝓝 (inner x)) := by
  intro W hw
  obtain ⟨V, hv, hs⟩ := mem_nhds_inner_iff.mp hw
  have ne : ∀ᶠ n in atTop, u n ≠ x :=
    hy (isOpen_compl_singleton.mem_nhds (show y ∈ ({x} : Set X)ᶜ from hne.symm))
  have hu : ∀ᶠ n in atTop, u n ∈ V := hx hv
  exact (hu.and ne).mono fun n hn ↦ hs (outer (u n)) hn.1 (fun h ↦ hn.2 (outer_inj.mp h))

/-- Coherence of a duplicate over a T₁ space forces unique sequential limits in the base. -/
theorem uniqueSequentialLimitsSpace_of_coherent [T1Space X]
    (h : CoherentSpace (AlexandroffDuplicate X)) : UniqueSequentialLimitsSpace X where
  eq_of_tendsto {u x y} hx hy := by
    by_contra hne
    have h₁ := lifted_limit hx hy hne
    have h₂ := lifted_limit hy hx (Ne.symm hne)
    have : T1Space (AlexandroffDuplicate X) := t1Space_iff.mpr inferInstance
    have hsat (A : Set (AlexandroffDuplicate X)) : IsSaturated A :=
      isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
        have : a = b := by simpa [SpecLE] using hab
        exact this ▸ ha
    let S := range (outer ∘ u)
    have hc := h.isCompact_inter _ _ h₁.isCompact_insert_range (hsat _)
      h₂.isCompact_insert_range (hsat _)
    have he : insert (inner x) S ∩ insert (inner y) S = S := by
      have hxy := mt inner_inj.mp hne
      ext z
      simp only [mem_inter_iff, mem_insert_iff]
      grind
    rw [he] at hc
    have hp (z : X) : inner z ∉ S := by
      rintro ⟨i, hi⟩
      exact outer_ne_inner _ _ hi
    have hf := finite_outer hc hp
    obtain ⟨n, hn⟩ := (h₁.eventually (hf.isClosed.isOpen_compl.eventually_mem (hp x))).exists
    exact hn (mem_range_self n)
end TopologyByExample.AlexandroffDuplicate
