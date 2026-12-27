/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchFinite
public import TopologyByExample.Spaces.ThinBranchCofinality
public import TopologyByExample.Theorems.PiBases

/-!
# Local π-bases and bases require equally many tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP Cardinals Sapirovskii
open scoped symmDiff

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

theorem test_subset {x y : Space B} {K L : Set (Node I)} (h : box x K ⊆ box y L) :
    L ⊆ K := by
  intro t ht
  by_contra hn
  let z : Space B := ⟨x.val ∆ {t}, span_difference _ x.mem _ (singleton_mem t)⟩
  have hz : z ∈ box x K := by
    intro s hs
    change s ∈ x.val ∆ {t} ↔ _
    have : s ≠ t := by rintro rfl; exact hn hs
    simp [mem_symmDiff, this]
  have he := (h hz t ht).trans (h mem_box t ht).symm
  change t ∈ x.val ∆ {t} ↔ _ at he
  simp [mem_symmDiff] at he

theorem width_le {x : Space B} {D : Set (Set (Space B))} (h : IsLocalPiBase x D) :
    width I ≤ #D := by
  choose y hy using fun d : D ↦ (h.1 _ d.property).2
  choose K hk hs using fun d : D ↦ basic ((h.1 _ d.property).1.mem_nhds (hy d))
  have ht : Tests (range K) := by
    refine ⟨forall_mem_range.mpr hk, fun L hl ↦ ?_⟩
    obtain ⟨V, hv, he⟩ := h.2 _ (box_clopen x hl).isOpen mem_box
    let d : D := ⟨V, hv⟩
    exact ⟨K d, mem_range_self d, test_subset ((hs d).trans he)⟩
  exact ht.le.trans mk_range_le

theorem local_upper (x : Space B) : localCharacter _ x ≤ width I := by
  obtain ⟨C, hc, he⟩ := tests I
  let g (c : C) := box x c.val
  refine (localCharacter_le_of_basis (B := range g) ?_ ?_).trans (mk_range_le.trans he.le)
  · exact forall_mem_range.mpr fun c ↦ ⟨(box_clopen x (hc.1 _ c.property)).isOpen, mem_box⟩
  intro U ho hu
  obtain ⟨K, hk, hs⟩ := basic (ho.mem_nhds hu)
  obtain ⟨L, hl, h⟩ := hc.2 K hk
  exact ⟨g ⟨L, hl⟩, mem_range_self _, fun y hy ↦ hs (Agree.mono hy h)⟩

theorem local_values (x : Space B) :
    localPiCharacter _ x = width I ∧ localCharacter _ x = width I := by
  obtain ⟨C, hc, hs, he⟩ := exists_nhds_basis_mk_eq_localCharacter x
  let T := {κ : Cardinal | ∃ D : Set (Set (Space B)),
    (∀ b ∈ D, IsOpen b ∧ b.Nonempty) ∧ (∀ U, IsOpen U → x ∈ U → ∃ b ∈ D, b ⊆ U) ∧ #D = κ}
  have hm : #C ∈ T := ⟨C, fun b hb ↦ ⟨(hc b hb).1, x, (hc b hb).2⟩, hs, rfl⟩
  have ht : localPiCharacter _ x ≤ localCharacter _ x :=
    (csInf_le (OrderBot.bddBelow _) hm).trans_eq he
  obtain ⟨D, ho, hp, hd⟩ := csInf_mem (show T.Nonempty from ⟨_, hm⟩)
  have hl := (width_le (x := x) (D := D) ⟨ho, hp⟩).trans_eq hd
  exact ⟨le_antisymm (ht.trans (local_upper x)) hl, le_antisymm (local_upper x) (hl.trans ht)⟩

end TopologyByExample.ThinBranch
