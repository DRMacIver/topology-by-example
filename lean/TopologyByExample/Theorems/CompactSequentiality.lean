/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Data.Set.FiniteExhaustion
import all TopologyByExample.Theorems.CompactHausdorffBatch14PFA
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactSequenceClosure

/-!
# Sequentiality of countably tight compacta in Model 12

We use the side-condition argument of Dow and Juhász to obtain the sequentiality
conclusion of Balogh in the joint model of PFA and 𝔱 = 𝔠. Given a sequentially
closed nonclosed subset Y, take a maximal family of subsets of Y whose closures
have the finite intersection property in Y. Start with the traces of neighbourhoods
of a missing limit point. For each finite subfamily, choose a common adherent
point and countably many points of each member witnessing adherence. Sequential
compactness keeps the countable intersections of the sampled closures nonempty
inside Y. The forcing now yields an uncountable free sequence in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

universe u

variable {X : Type u} [TopologicalSpace X] {Y : Type} {e : Y → X}

private def CenteredOn (e : Y → X) (F : Set (Set Y)) : Prop :=
  ∀ C ⊆ F, C.Finite → ∃ y, ∀ A ∈ C, e y ∈ closure (e '' A)

private theorem maximal_centered {z : X} (hz : z ∈ closure (range e)) :
    ∃ F, Maximal (CenteredOn e) F ∧ ∀ V ∈ 𝓝 z, e ⁻¹' V ∈ F := by
  let S := {F | CenteredOn e F}
  let B := (fun V ↦ e ⁻¹' V) '' (𝓝 z).sets
  have hb : B ∈ S := by
    intro C hc hf
    have aux : ∃ V ∈ 𝓝 z, ∀ A ∈ C, e ⁻¹' V ⊆ A := by
      induction C, hf using Set.Finite.induction_on with
      | empty => exact ⟨univ, univ_mem, by simp⟩
      | @insert A C _ _ ih =>
        obtain ⟨U, hu, rfl⟩ := hc (mem_insert A C)
        obtain ⟨V, hv, hs⟩ := ih (insert_subset_iff.mp hc).2
        refine ⟨U ∩ V, inter_mem hu hv, ?_⟩
        rintro D (rfl | hd)
        · exact preimage_mono inter_subset_left
        · exact (preimage_mono inter_subset_right).trans (hs D hd)
    obtain ⟨V, hv, hs⟩ := aux
    obtain ⟨_, hx, y, rfl⟩ := mem_closure_iff_nhds.mp hz V hv
    exact ⟨y, fun A ha ↦ subset_closure (mem_image_of_mem e (hs A ha hx))⟩
  obtain ⟨F, hbf, hmax⟩ := zorn_subset_nonempty S (fun c hc hchain hn ↦ by
    refine ⟨⋃₀ c, ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    intro C hC hf
    obtain ⟨D, hd, hcd⟩ :=
      hchain.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hn hf hC
    exact (show CenteredOn e D from hc hd) C hcd hf) B hb
  exact ⟨F, hmax, fun V hv ↦ hbf (mem_image_of_mem _ hv)⟩

private theorem positive_mem {F : Set (Set Y)} (hf : Maximal (CenteredOn e) F)
    (H : Set Y) (hh : ∀ C ⊆ F, C.Countable →
      (H ∩ ⋂ A ∈ C, e ⁻¹' closure (e '' A)).Nonempty) : H ∈ F := by
  suffices CenteredOn e (insert H F) from hf.2 this (subset_insert _ _) (mem_insert _ _)
  intro C hc hfin
  have hs : C \ {H} ⊆ F := fun a ha ↦ (mem_insert_iff.mp (hc ha.1)).resolve_left ha.2
  obtain ⟨y, hy, hcl⟩ := hh _ hs (hfin.sdiff.countable)
  refine ⟨y, fun A ha ↦ ?_⟩
  by_cases he : A = H
  · subst A
    exact subset_closure (mem_image_of_mem _ hy)
  exact mem_iInter₂.mp hcl A ⟨ha, he⟩

private theorem finite_samples [ht : CountablyTightSpace X] (he : Injective e)
    {F : Set (Set Y)} (hf : CenteredOn e F) (C : Set (Set Y)) :
    ∃ S : Set Y, S.Countable ∧ (C.Finite → C ⊆ F →
      ∃ y, ∀ A ∈ C, e y ∈ closure (e '' (A ∩ S))) := by
  classical
  by_cases h : C.Finite ∧ C ⊆ F
  · obtain ⟨y, hy⟩ := hf C h.2 h.1
    choose D hd hc hcl using fun a : C ↦ ht.out _ _ (hy a.val a.property)
    refine ⟨e ⁻¹' ⋃ a, D a, ?_, fun _ _ ↦ ⟨y, fun A ha ↦ ?_⟩⟩
    · have := h.1.to_subtype
      exact (countable_iUnion hc).preimage he
    refine closure_mono ?_ (hcl ⟨A, ha⟩)
    intro x hx
    obtain ⟨a, ha', rfl⟩ := hd ⟨A, ha⟩ hx
    exact ⟨a, ⟨ha', mem_iUnion.mpr ⟨⟨A, ha⟩, hx⟩⟩, rfl⟩
  exact ⟨∅, countable_empty, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩

private theorem common_sample {F : Set (Set Y)} (pick : Set (Set Y) → Set Y)
    (hp : ∀ C, C.Finite → C ⊆ F → ∃ y, ∀ A ∈ C, e y ∈ closure (e '' (A ∩ pick C)))
    (hs : IsSeqCompact (range e)) (B : Set (Set Y)) (hb : B ⊆ F) (hc : B.Countable) :
    (⋂ A ∈ B, e ⁻¹' closure (e '' (A ∩ samples pick B))).Nonempty := by
  let E := hc.finiteExhaustion
  have hE (n : ℕ) : E n ⊆ B := (subset_iUnion E n).trans E.iUnion_eq.subset
  choose x hx using fun n ↦ hp (E n) (E.finite n) ((hE n).trans hb)
  obtain ⟨_, ⟨y, rfl⟩, φ, hφ, hlim⟩ := hs (x := e ∘ x) (fun _ ↦ mem_range_self _)
  refine ⟨y, mem_iInter₂.mpr fun A ha ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (E.iUnion_eq.symm ▸ ha : A ∈ ⋃ n, E n)
  apply isClosed_closure.mem_of_tendsto hlim
  filter_upwards [eventually_ge_atTop n] with m hm
  have hsub : pick (E (φ m)) ⊆ samples pick B :=
    fun _ h ↦ mem_iUnion₂.mpr ⟨E (φ m), ⟨E.finite _, hE _⟩, h⟩
  exact closure_mono (image_mono (inter_subset_inter_right _ hsub))
    (hx (φ m) A (E.mono (hm.trans (hφ.id_le m)) hn))

private theorem range_closed [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    (hp : SetTheory.PFA) (he : Injective e) (hs : IsSeqCompact (range e)) :
    IsClosed (range e) := by
  classical
  apply isClosed_of_closure_subset
  intro z hz
  by_contra hn
  obtain ⟨F, hf, htr⟩ := maximal_centered hz
  choose pick hcount hsample using finite_samples he hf.1
  have sep (y : Y) : ∃ U V : Set X, IsOpen U ∧ e y ∈ U ∧ V ∈ 𝓝 z ∧
      Disjoint (closure U) (closure V) := by
    have hne : e y ≠ z := fun h ↦ hn ⟨y, h⟩
    obtain ⟨P, Q, hP, hQ, hy, hz', hd⟩ := t2_separation hne
    obtain ⟨U, hu, h₁, h₂⟩ := exists_open_nhds_closure_subset (hP.mem_nhds hy)
    obtain ⟨V, hv, h₃, h₄⟩ := exists_open_nhds_closure_subset (hQ.mem_nhds hz')
    exact ⟨U, V, hu, h₁, hv.mem_nhds h₃, hd.mono h₂ h₄⟩
  choose U V hu hy hv hd using sep
  let D : DJData X Y :=
    { ι := e
      𝒜 := F
      cl := fun A ↦ e ⁻¹' closure (e '' A)
      pick := pick
      pick_countable := fun C _ _ ↦ hcount C
      Z_nonempty := fun B hb hc ↦ (common_sample pick hsample hs B hb hc).mono <|
        iInter₂_mono fun _ _ ↦ subset_inter
          (preimage_mono (closure_mono (image_mono inter_subset_left))) Subset.rfl
      U := U
      away := fun y ↦ e ⁻¹' V y
      U_open := hu
      mem_U := hy
      away_mem := fun y ↦ htr _ (hv y)
      H_has_A := fun H hh ↦ ⟨H, positive_mem hf H hh, Subset.rfl⟩ }
  obtain ⟨x, _, hx⟩ := DJData.exists_freeSeq_of_pfa hp D fun y ↦
    (hd y).mono_right (closure_mono (image_preimage_subset _ _))
  exact not_countablyTightSpace_of_isFreeSeq hx inferInstance

/-- Under PFA a sequentially compact subspace of a countably tight compact Hausdorff
space is closed. A missing point can be witnessed on a separable closed subspace,
so only a small carrier is needed for the forcing. -/
theorem closed_of_pfa_seqCompact [CompactSpace X] [T2Space X] [ht : CountablyTightSpace X]
    (hp : SetTheory.PFA) {S : Set X} (hs : IsSeqCompact S) : IsClosed S := by
  apply isClosed_of_closure_subset
  intro z hz
  obtain ⟨A, ha, hc, hza⟩ := ht.out S z hz
  let K := closure A
  have : SeparableSpace K := by
    let D : Set K := Subtype.val ⁻¹' A
    refine ⟨D, hc.preimage Subtype.val_injective, fun y ↦ ?_⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    have heq : Subtype.val '' D = A := by
      ext x
      exact ⟨by rintro ⟨a, h, rfl⟩; exact h, fun h ↦ ⟨⟨x, subset_closure h⟩, h, rfl⟩⟩
    rw [heq]
    exact y.property
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : CountablyTightSpace K := countablyTightSpace_of_embedding IsEmbedding.subtypeVal
  have : WeightAtMostContinuum K := separable_regular_weightAtMostContinuum
  have hcard : #K ≤ 𝔠 :=
    pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum hp
  let T := S ∩ K
  have : Small.{0} T := by
    have hle : #T ≤ #(ULift.{u, 0} (ℕ → Bool)) := by
      rw [Cardinal.mk_uLift, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
      simpa [← Cardinal.two_power_aleph0] using
        (mk_le_mk_of_subset (show T ⊆ K from inter_subset_right)).trans hcard
    obtain ⟨f, hf⟩ := (Cardinal.le_def T (ULift.{u, 0} (ℕ → Bool))).mp hle
    exact small_of_injective hf
  let e : Shrink.{0} T → X := Subtype.val ∘ (equivShrink T).symm
  have hr : range e = T := by
    rw [show e = _ from rfl, range_comp, (equivShrink T).symm.surjective.range_eq,
      image_univ, Subtype.range_val]
  have hT : IsSeqCompact T := by
    intro s h
    obtain ⟨y, hy, φ, hφ, hl⟩ := hs (x := s) (fun n ↦ (h n).1)
    exact ⟨y, ⟨hy, isClosed_closure.mem_of_tendsto hl
      (Eventually.of_forall fun n ↦ (h (φ n)).2)⟩, φ, hφ, hl⟩
  have ht' : IsClosed T := hr ▸ range_closed hp
    (show Injective e from Subtype.val_injective.comp (equivShrink T).symm.injective)
    (hr.symm ▸ hT)
  exact (closure_minimal (subset_inter ha subset_closure) ht' hza).1

/-- Balogh's sequentiality conclusion under the joint hypotheses of Model 12. -/
theorem sequential_of_pfa_tower [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) : SequentialSpace X := by
  have := seqCompact_of_pfa_tower_tight (X := X) hp ht
  constructor
  intro S hs
  apply closed_of_pfa_seqCompact hp
  intro s h
  obtain ⟨y, _, φ, hφ, hl⟩ := isSeqCompact_univ (x := s) (fun _ ↦ mem_univ _)
  exact ⟨y, hs (fun n ↦ h (φ n)) hl, φ, hφ, hl⟩

end TopologyByExample.CompactHausdorff
