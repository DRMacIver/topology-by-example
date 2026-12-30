/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TipExtension.Basic
public import TopologyByExample.Theorems.CompleteProperties

/-!
# A trace criterion for complete normality

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting and extending an argument supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TipExtension

noncomputable section

variable {I : Type*} {U : I → Ultrafilter ℕ}

local notation "X" => Space U
local notation "a" => @Space.node I U
local notation "b" => @Space.tip I U


/-- Every set of tips can be specified by a single set of nodes. -/
def Codes (U : I → Ultrafilter ℕ) : Prop :=
  ∀ B : Set I, ∃ A : Set ℕ, ∀ i, A ∈ U i ↔ i ∈ B

/-- Separate a set of tips from the remaining tips. -/
theorem codes_of_normal [NormalSpace X] : Codes U := by
  intro B
  have hd : Disjoint (b '' B) (b '' Bᶜ) := by
    rw [Set.disjoint_left]
    rintro _ ⟨i, hi, rfl⟩ ⟨j, hj, he⟩
    exact hj (Space.tip.inj he ▸ hi)
  obtain ⟨V, W, hv, hw, hB, hC, hd'⟩ :=
    normal_separation (tips_closed _) (tips_closed _) hd
  refine ⟨a ⁻¹' V, fun i ↦ ⟨fun h ↦ ?_, fun hi ↦ op.mp hv i (hB ⟨_, hi, rfl⟩)⟩⟩
  by_contra hi
  obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem (inter_mem h (op.mp hw i (hC ⟨_, hi, rfl⟩)))
  exact Set.disjoint_left.mp hd' (show a n ∈ V from hn) hn'

/-- The clopen extension of a set of nodes. -/
def cut (U : I → Ultrafilter ℕ) (A : Set ℕ) :=
  block U A {i | A ∈ U i}

theorem cut_clopen (A : Set ℕ) : IsClopen (cut U A) := by
  refine ⟨isOpen_compl_iff.mp (op.mpr fun i hi ↦ ?_), open_block.mpr fun _ hi ↦ hi⟩
  rw [preimage_compl, cut, node_part]
  exact Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ hi (tip_mem.mpr h)

theorem large_compl {T : Set X} {i : I} (h : b i ∉ closure T) :
    (a ⁻¹' T)ᶜ ∈ U i :=
  mem_of_superset (op.mp isClosed_closure.isOpen_compl i h)
    fun _ hn he ↦ hn (subset_closure he)

/-- A code for the tips in S can be adjusted on the nodes of S and T. -/
theorem clopen_between (hc : Codes U) {S T : Set X}
    (hs : Disjoint (closure S) T) (ht : Disjoint S (closure T)) :
    ∃ V : Set X, IsClopen V ∧ S ⊆ V ∧ T ⊆ Vᶜ := by
  obtain ⟨P, hp⟩ := hc (b ⁻¹' S)
  let A := (P ∪ a ⁻¹' S) \ a ⁻¹' T
  refine ⟨cut U A, cut_clopen _, ?_, ?_⟩
  · rintro (n | i) hx
    · exact node_mem.mpr ⟨Or.inr hx, fun he ↦ Set.disjoint_left.mp ht hx (subset_closure he)⟩
    refine tip_mem.mpr (inter_mem ?_ (large_compl (fun he ↦ Set.disjoint_left.mp ht hx he)))
    exact mem_of_superset ((hp i).mpr hx) subset_union_left
  · rintro (n | i) hx h
    · exact (node_mem.mp h).2 hx
    have hP : Pᶜ ∈ U i := Ultrafilter.compl_mem_iff_notMem.mpr fun he ↦
      Set.disjoint_left.mp hs (subset_closure ((hp i).mp he)) hx
    have hS : (a ⁻¹' S)ᶜ ∈ U i := large_compl fun he ↦ Set.disjoint_left.mp hs he hx
    obtain ⟨n, ⟨hn, hn'⟩, he⟩ :=
      Filter.nonempty_of_mem (inter_mem (inter_mem hP hS)
        ((tip_mem (B := {j | A ∈ U j}) (i := i)).mp h))
    exact he.1.elim hn hn'

theorem completely_normal (hc : Codes U) : CompletelyNormalSpace X := by
  constructor
  intro S T hs ht
  obtain ⟨V, hv, hS, hT⟩ := clopen_between hc hs ht
  exact separatedNhds_iff_disjoint.mp
    ⟨V, Vᶜ, hv.isOpen, hv.isClosed.isOpen_compl, hS, hT, disjoint_compl_right⟩

theorem ultranormal (hc : Codes U) : UltranormalSpace X := by
  constructor
  intro S T hs ht hd
  exact clopen_between hc (hs.closure_eq.symm ▸ hd) (ht.closure_eq.symm ▸ hd)

theorem normal_iff : NormalSpace X ↔ Codes U :=
  ⟨fun _ ↦ codes_of_normal, fun hc ↦ by
    have := completely_normal hc
    infer_instance⟩

end

end TopologyByExample.TipExtension
