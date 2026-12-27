/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchTraces
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Countable traces and the sparse-family principle

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I J : Type} {B : Set (ℕ → I)}

/-- Each countable coordinate set sees only countably many traces. -/
def Kurepa (F : Set (Set J)) : Prop :=
  ∀ K : Set J, K.Countable → ((fun s ↦ s ∩ K) '' F).Countable

theorem traces_of_lindelof {F : Set (Set J)} [LindelofSpace (Row F)] : Kurepa F := by
  intro K hk
  obtain ⟨T, hc, hs⟩ := (isLindelof_univ (X := Row F)).elim_countable_subcover
    (fun x ↦ box x K) (fun x ↦ (box_clopen x hk).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_box⟩)
  apply (hc.image (fun y ↦ y.val ∩ K)).mono
  rintro _ ⟨s, h, rfl⟩
  obtain ⟨x, hx, hb⟩ := mem_iUnion₂.mp (hs (mem_univ (⟨s, h⟩ : Row F)))
  refine ⟨x, hx, ?_⟩
  ext i
  exact ⟨fun hi ↦ ⟨(hb i hi.2).mpr hi.1, hi.2⟩,
    fun hi ↦ ⟨(hb i hi.2).mp hi.1, hi.2⟩⟩

theorem thin_of_kurepa {F : Set (Set (Node I))} (h : Kurepa F)
    (hp : ∀ x ∈ B, path x ∈ F) : Thin B := by
  intro S hs
  apply countable_of_injective_of_countable_image (f := path) path_inj.injOn
  apply (h _ (over_countable hs)).mono
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨_, hp _ hx.1, inter_eq_self_of_subset_left (path_over hx.2)⟩

theorem thin_of_lindelof {F : Set (Set (Node I))} [LindelofSpace (Row F)]
    (hp : ∀ x ∈ B, path x ∈ F) : Thin B :=
  thin_of_kurepa traces_of_lindelof hp

/-- Enumerate each member of a sparse family once. -/
theorem enumerate {D : Set (Set I)} (hd : D ⊆ candidates I) (hs : Sparse D) :
    ∃ B : Set (ℕ → I), Thin B ∧ #B = #D := by
  choose x hx using fun d : D ↦ (hd d.property).1.exists_eq_range (hd d.property).2
  refine ⟨range x, fun S hc ↦ ?_, mk_range_eq (f := x) ?_⟩
  · let C := {d : D | d.val ⊆ S}
    have h : C.Countable := by
      apply countable_of_injective_of_countable_image (f := Subtype.val) Subtype.val_injective.injOn
      exact (hs S hc).mono fun _ ⟨d, h, he⟩ ↦ he ▸ ⟨d.property, h⟩
    apply (h.image x).mono
    rintro _ ⟨⟨d, rfl⟩, ht⟩
    exact ⟨d, by change d.val ⊆ S; rw [hx]; exact ht, rfl⟩
  exact fun d e h ↦ Subtype.ext ((hx d).trans ((congrArg range h).trans (hx e).symm))

theorem large_thin (h : Principle) :
    ∃ (I : Type) (_ : Infinite I) (B : Set (ℕ → I)), Thin B ∧ #I < #B := by
  obtain ⟨I, hi, D, hd, hl, hs⟩ := h
  obtain ⟨B, hb, he⟩ := enumerate hd hs
  exact ⟨I, hi, B, hb, hl.trans_eq he.symm⟩

end TopologyByExample.ThinBranch
