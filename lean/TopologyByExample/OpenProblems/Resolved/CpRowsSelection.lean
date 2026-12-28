/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Data.Set.FiniteExhaustion
import TopologyByExample.Spaces.OrdinalPatchGuess

/-!
# Selection on a countably compact space under PFA

We apply Dow and Juhász, Spaces of countable free set number and PFA,
Theorem 3.1, to a maximal family with centered countable closures. This
allows any prescribed family of closed sets with the finite intersection
property to serve as the sets that the later points must enter.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SelectCp

open Filter CompactHausdorff

/-- The ordinal parameter of the Dow–Juhász theorem. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

variable {Y : Type} [TopologicalSpace Y]

private def hull (A : Set Y) := {x | ∃ B ⊆ A, B.Countable ∧ x ∈ closure B}

private def centered (F : Set (Set Y)) : Prop :=
  ∀ C ⊆ F, C.Finite → ∃ x, ∀ A ∈ C, x ∈ hull A

private theorem maximal {B : Set (Set Y)} (hb : centered B) :
    ∃ F, B ⊆ F ∧ Maximal centered F := by
  apply zorn_subset_nonempty {F | centered F} _ B hb
  intro c hc hch hn
  refine ⟨⋃₀ c, ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
  intro C hC hf
  obtain ⟨D, hd, hs⟩ := hch.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hn hf hC
  exact (show centered D from hc hd) C hs hf

private theorem admits {F : Set (Set Y)} (hf : Maximal centered F) (H : Set Y)
    (hh : ∀ B ⊆ F, B.Countable → (H ∩ ⋂ A ∈ B, hull A).Nonempty) : H ∈ F := by
  have hi : centered (insert H F) := by
    intro C hc hfin
    obtain ⟨x, hx, h⟩ := hh (C ∩ F) inter_subset_right (hfin.inter_of_left _).countable
    refine ⟨x, fun A ha ↦ ?_⟩
    rcases hc ha with rfl | hA
    · exact ⟨{x}, singleton_subset_iff.mpr hx, countable_singleton x, subset_closure rfl⟩
    · exact mem_iInter₂.mp h A ⟨ha, hA⟩
  exact hf.2 hi (subset_insert H F) (mem_insert H F)

private theorem sampling {F : Set (Set Y)} (hf : centered F) (C : Set (Set Y)) :
    ∃ P : Set Y, P.Countable ∧
      (C.Finite → C ⊆ F → ∃ x, ∀ A ∈ C, x ∈ closure (A ∩ P)) := by
  by_cases h : C.Finite ∧ C ⊆ F
  · obtain ⟨x, hx⟩ := hf C h.2 h.1
    choose B hb hc hx' using fun a : C ↦ (show ∃ B ⊆ a.val, B.Countable ∧ x ∈ closure B from
      hx a.val a.prop)
    have : Countable C := h.1.countable.to_subtype
    refine ⟨⋃ a, B a, countable_iUnion hc, fun _ _ ↦ ⟨x, fun A ha ↦ ?_⟩⟩
    exact closure_mono (subset_inter (hb ⟨A, ha⟩) (subset_iUnion B _)) (hx' _)
  exact ⟨∅, countable_empty, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩

private theorem point [CountablyCompactSpace Y] {F : Set (Set Y)}
    (P : Set (Set Y) → Set Y) (hc : ∀ C, (P C).Countable)
    (hp : ∀ C, C.Finite → C ⊆ F → ∃ x, ∀ A ∈ C, x ∈ closure (A ∩ P C))
    (B : Set (Set Y)) (hb : B ⊆ F) (hB : B.Countable) :
    (⋂ A ∈ B, hull A ∩ closure (A ∩ samples P B)).Nonempty := by
  have hs : (samples P B).Countable :=
    (countable_ofPred_finite_subset hB).biUnion fun C _ ↦ hc C
  let E := hB.finiteExhaustion
  have he (n : ℕ) : E n ⊆ B := (subset_iUnion E n).trans E.iUnion_eq.subset
  choose x hx using fun n ↦ hp (E n) (E.finite n) ((he n).trans hb)
  obtain ⟨z, -, hz⟩ := isCountablyCompact_iff_seq_clusterPt.mp
    (isCountablyCompact_univ_iff.mpr (inferInstance : CountablyCompactSpace Y))
    x (Eventually.of_forall fun _ ↦ trivial)
  refine ⟨z, mem_iInter₂.mpr fun A ha ↦ ?_⟩
  suffices z ∈ closure (A ∩ samples P B) from
    ⟨⟨_, inter_subset_left, hs.mono inter_subset_right, this⟩, this⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (E.iUnion_eq.symm ▸ ha : A ∈ ⋃ n, E n)
  apply isClosed_closure.mem_of_mapClusterPt hz
  filter_upwards [eventually_ge_atTop n] with m hm
  have hsub : P (E m) ⊆ samples P B := fun _ h ↦
    mem_iUnion₂.mpr ⟨E m, ⟨E.finite _, he _⟩, h⟩
  exact closure_mono (inter_subset_inter_right _ hsub) (hx m A (E.mono hm hn))

/-- At each cut the preceding points lie in one chosen neighbourhood,
and the remaining points lie in its associated closed set. -/
theorem selection [CountablyCompactSpace Y] (h : SetTheory.PFA)
    (U V : Y → Set Y) (hu : ∀ y, IsOpen (U y)) (hy : ∀ y, y ∈ U y)
    (hv : ∀ y, IsClosed (V y)) (hfin : ∀ C : Set Y, C.Finite → ∃ x, ∀ y ∈ C, x ∈ V y) :
    ∃ x : OmegaOne → Y, ∀ δ, ∃ s : Y, (∀ η < δ, x η ∈ U s) ∧ ∀ ζ ≥ δ, x ζ ∈ V s := by
  have hc : centered (range V) := by
    intro C hs hf
    choose i hi using fun a : C ↦ hs a.prop
    obtain ⟨x, hx⟩ := hfin (range i) (by have := hf.fintype; exact finite_range _)
    refine ⟨x, fun A ha ↦ ⟨{x}, singleton_subset_iff.mpr ?_, countable_singleton x,
      subset_closure rfl⟩⟩
    rw [← show V (i ⟨A, ha⟩) = A from hi ⟨A, ha⟩]
    exact hx _ (mem_range_self (f := i) ⟨A, ha⟩)
  obtain ⟨F, hf, hF⟩ := maximal hc
  choose P hc' hp using sampling hF.1
  let D : DJData Y Y :=
    { ι := id
      𝒜 := F
      cl := hull
      pick := P
      pick_countable := fun C _ _ ↦ hc' C
      Z_nonempty := fun B hb hB ↦ by simpa using point P hc' hp B hb hB
      U := U
      away := V
      U_open := hu
      mem_U := hy
      away_mem := fun y ↦ hf (mem_range_self y)
      H_has_A := fun H hh ↦ ⟨H, admits hF H hh, Subset.rfl⟩ }
  obtain ⟨x, hx⟩ := D.exists_sequence_of_pfa h
  let e := OrdinalPatches.Construction.indexIso.symm
  refine ⟨fun a ↦ x (e a), fun δ ↦ ?_⟩
  obtain ⟨s, hs, hs'⟩ := hx (e δ)
  refine ⟨s, fun η he ↦ hs _ (e.strictMono he), fun ζ hz ↦ ?_⟩
  obtain ⟨B, hb, -, hB⟩ := (hs' _ (e.monotone hz)).1
  exact closure_minimal hb (hv s) hB

end TopologyByExample.OpenProblems.Resolved.SelectCp
