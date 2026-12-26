/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Hulls
import all TopologyByExample.Theorems.CompactSequentiality
import Mathlib.Data.Set.FiniteExhaustion

/-!
# Countably compact subsets and free sequences under PFA

The Dow–Juhász selection theorem applies to a maximal centered family extending
the complements of a cover with no finite subcover. Countable compactness gives a
common cluster point of the witnesses for a growing sequence of finite tests.
This proves the compactness dichotomy and C-closedness of countably tight compacta.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

namespace TopologyByExample.CompactHausdorff

universe u

variable {X : Type u} [TopologicalSpace X] {Y : Type} {e : Y → X}

private theorem maximal_avoiding (hn : ¬IsCompact (range e)) :
    ∃ F, Maximal (CenteredOn e) F ∧
      ∀ y, ∃ V : Set X, IsOpen V ∧ e y ∈ V ∧ e ⁻¹' Vᶜ ∈ F := by
  classical
  rw [isCompact_iff_finite_subcover] at hn
  push Not at hn
  obtain ⟨ι, U, ho, hcov, hbad⟩ := hn
  let B := range fun i ↦ e ⁻¹' (U i)ᶜ
  have hb : CenteredOn e B := by
    intro C hC hf
    have := hf.fintype
    choose i hi using fun a : C ↦ hC a.property
    obtain ⟨_, ⟨y, rfl⟩, hy⟩ := not_subset.mp (hbad (Finset.univ.image i))
    refine ⟨y, fun A ha ↦ subset_closure (mem_image_of_mem _ ?_)⟩
    change y ∈ (⟨A, ha⟩ : C).val
    rw [← hi ⟨A, ha⟩]
    exact fun h ↦ hy (mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem i
      (Finset.mem_univ ⟨A, ha⟩), h⟩)
  obtain ⟨F, hbf, hm⟩ := zorn_subset_nonempty {F | CenteredOn e F} (fun c hc hch hn ↦ by
    refine ⟨⋃₀ c, ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    intro C hC hf
    obtain ⟨D, hd, hs⟩ :=
      hch.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hn hf hC
    exact (show CenteredOn e D from hc hd) C hs hf) B hb
  refine ⟨F, hm, fun y ↦ ?_⟩
  obtain ⟨i, hy⟩ := mem_iUnion.mp (hcov (mem_range_self y))
  exact ⟨U i, ho i, hy, hbf (mem_range_self i)⟩

private theorem cluster_sample {F : Set (Set Y)} (pick : Set (Set Y) → Set Y)
    (hp : ∀ C, C.Finite → C ⊆ F → ∃ y, ∀ A ∈ C, e y ∈ closure (e '' (A ∩ pick C)))
    (hs : IsCountablyCompact (range e)) (B : Set (Set Y)) (hb : B ⊆ F) (hc : B.Countable) :
    (⋂ A ∈ B, e ⁻¹' closure (e '' (A ∩ samples pick B))).Nonempty := by
  let E := hc.finiteExhaustion
  have hE (n : ℕ) : E n ⊆ B := (subset_iUnion E n).trans E.iUnion_eq.subset
  choose x hx using fun n ↦ hp (E n) (E.finite n) ((hE n).trans hb)
  obtain ⟨_, ⟨y, rfl⟩, hy⟩ := isCountablyCompact_iff_forall_seq_clusterPt.mp hs
    (e ∘ x) (fun _ ↦ mem_range_self _)
  refine ⟨y, mem_iInter₂.mpr fun A ha ↦ isClosed_closure.mem_of_mapClusterPt hy ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (E.iUnion_eq.symm ▸ ha : A ∈ ⋃ n, E n)
  filter_upwards [eventually_ge_atTop n] with m hm
  have hsub : pick (E m) ⊆ samples pick B := fun _ h ↦
    mem_iUnion₂.mpr ⟨E m, ⟨E.finite _, hE _⟩, h⟩
  exact closure_mono (image_mono (inter_subset_inter_right _ hsub))
    (hx m A (E.mono hm hn))

variable [RegularSpace X]

private theorem free_in_range [CountablyTightSpace X] (hp : SetTheory.PFA)
    (he : Function.Injective e) (hs : IsCountablyCompact (range e))
    (hn : ¬IsCompact (range e)) :
    ∃ x : OrdinalCombinatorics.OmegaOne → X, (∀ α, x α ∈ range e) ∧ IsFreeSeq x := by
  classical
  obtain ⟨F, hf, hv⟩ := maximal_avoiding hn
  choose V hvo hvy hmem using hv
  choose U hu hy hc using fun y ↦ exists_open_nhds_closure_subset ((hvo y).mem_nhds (hvy y))
  choose pick hcount hsample using finite_samples he hf.1
  let D : DJData X Y :=
    { ι := e
      𝒜 := F
      cl := fun A ↦ e ⁻¹' closure (e '' A)
      pick := pick
      pick_countable := fun C _ _ ↦ hcount C
      Z_nonempty := fun B hb hc ↦ (cluster_sample pick hsample hs B hb hc).mono <|
        iInter₂_mono fun _ _ ↦ subset_inter
          (preimage_mono (closure_mono (image_mono inter_subset_left))) Subset.rfl
      U := U
      away := fun y ↦ e ⁻¹' (V y)ᶜ
      U_open := hu
      mem_U := hy
      away_mem := hmem
      H_has_A := fun H hh ↦ ⟨H, positive_mem hf H hh, Subset.rfl⟩ }
  obtain ⟨x, hx⟩ := D.exists_sequence_of_pfa hp
  refine ⟨e ∘ x, fun _ ↦ mem_range_self _, fun α ↦ ?_⟩
  obtain ⟨s, hleft, hright⟩ := hx α
  refine disjoint_compl_right.mono ((closure_mono ?_).trans (hc s))
    (closure_minimal ?_ (hvo s).isClosed_compl)
  · rintro _ ⟨i, hi, rfl⟩
    exact hleft i hi
  · rintro _ ⟨i, hi, rfl⟩
    exact closure_minimal (image_preimage_subset e (V s)ᶜ) (hvo s).isClosed_compl
      (hright i hi).2

/-- Under PFA, a noncompact countably compact subset of a regular countably tight space
contains a sequence free in the ambient space. -/
theorem freeSeq_of_pfa_countablyCompact [CountablyTightSpace X] (hp : SetTheory.PFA)
    {A : Set X} (ha : IsCountablyCompact A) (hn : ¬IsCompact A) :
    ∃ x : OrdinalCombinatorics.OmegaOne → X, (∀ α, x α ∈ A) ∧ IsFreeSeq x := by
  obtain ⟨B, hba, hsize, hb, hnb⟩ := exists_small_noncompact ha hn
  have : Small.{0} B := by
    have hle : #B ≤ #(ULift.{u, 0} (ℕ → Bool)) := by
      rw [Cardinal.mk_uLift, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
      simpa [← Cardinal.two_power_aleph0] using hsize
    obtain ⟨f, hf⟩ := (Cardinal.le_def B (ULift.{u, 0} (ℕ → Bool))).mp hle
    exact small_of_injective hf
  let g : Shrink.{0} B → X := Subtype.val ∘ (equivShrink B).symm
  have hg : range g = B := by
    rw [show g = _ from rfl, range_comp, (equivShrink B).symm.surjective.range_eq,
      image_univ, Subtype.range_val]
  obtain ⟨x, hx, hfree⟩ := free_in_range hp
    (show Function.Injective g from Subtype.val_injective.comp (equivShrink B).symm.injective)
    (hg.symm ▸ hb) (hg.symm ▸ hnb)
  exact ⟨x, fun α ↦ hba (hg ▸ hx α), hfree⟩

/-- Under PFA, every regular countably compact space with no uncountable free sequence
is compact and countably tight. -/
theorem compact_tight_of_pfa_no_free [CountablyCompactSpace X] (hp : SetTheory.PFA)
    (hn : ∀ x : OrdinalCombinatorics.OmegaOne → X, ¬IsFreeSeq x) :
    CompactSpace X ∧ CountablyTightSpace X := by
  have ht : CountablyTightSpace X := tight_of_countablyCompact_no_free hn
  refine ⟨⟨?_⟩, ht⟩
  by_contra h
  obtain ⟨x, _, hx⟩ := freeSeq_of_pfa_countablyCompact hp
    CountablyCompactSpace.isCountablyCompact_univ h
  exact hn x hx

omit [RegularSpace X] in
/-- Under PFA, every compact Hausdorff space of countable tightness is C-closed. -/
theorem isCClosed_of_pfa [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    (hp : SetTheory.PFA) : IsCClosed X := by
  intro A ha
  by_contra hn
  obtain ⟨_, _, hx⟩ := freeSeq_of_pfa_countablyCompact hp ha (fun h ↦ hn h.isClosed)
  exact not_countablyTightSpace_of_isFreeSeq hx inferInstance

end TopologyByExample.CompactHausdorff
