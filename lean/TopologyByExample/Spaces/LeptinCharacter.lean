/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinBases
public import TopologyByExample.Theorems.PiBases

/-!
# The common weight and local π-character

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open Cardinals Sapirovskii

variable {I J : Type} [Nonempty J]

theorem cofinal_tests {x : Power I J} {B : Set (Set (Power I J))} (hb : IsLocalPiBase x B) :
    ∃ C : Set (Set I), CofinalTests C ∧ #C ≤ #B := by
  choose y hy using fun b : B ↦ (hb.1 _ b.property).2
  choose R A ha hs using fun b : B ↦ small ((hb.1 _ b.property).1.mem_nhds (hy b))
  refine ⟨range A, ⟨forall_mem_range.mpr ha, fun K hk ↦ ?_⟩, mk_range_le⟩
  let j := Classical.arbitrary J
  obtain ⟨V, hv, ht⟩ := hb.2 _ (window_open x {j} hk) mem_window
  let b : B := ⟨V, hv⟩
  exact ⟨A b, mem_range_self b, test_inclusion ((hs b).trans ht)⟩

variable [Countable J] [Uncountable I]

theorem large_basis {x : Power I J} {B : Set (Set (Power I J))} (hb : IsLocalPiBase x B) :
    Cardinals.weight (Power I J) ≤ #B := by
  obtain ⟨C, hc, hs⟩ := cofinal_tests hb
  have he : ℵ₀ < Cardinals.weight (Power I J) := aleph0_lt_mk.trans_le
    (density_lower.trans (density_le_weight _))
  have hm := weight_upper J (le_max_left ℵ₀ #B) hc (hs.trans (le_max_right _ _))
  exact (le_max_iff.mp hm).resolve_left he.not_ge

theorem local_pi (x : Power I J) : Cardinals.localPiCharacter _ x =
    Cardinals.weight (Power I J) := by
  obtain ⟨B, hb, hs⟩ := exists_basis_mk_le_weight (Power I J)
  let C := {b ∈ B | x ∈ b}
  have hc : IsLocalPiBase x C := by
    refine ⟨fun b h ↦ ⟨hb.isOpen h.1, x, h.2⟩, fun U ho hx ↦ ?_⟩
    obtain ⟨b, h, hxb, ht⟩ := hb.exists_subset_of_mem_open hx ho
    exact ⟨b, ⟨h, hxb⟩, ht⟩
  let T := {κ : Cardinal | ∃ D : Set (Set (Power I J)),
    (∀ b ∈ D, IsOpen b ∧ b.Nonempty) ∧ (∀ U, IsOpen U → x ∈ U → ∃ b ∈ D, b ⊆ U) ∧ #D = κ}
  have hm : #C ∈ T := ⟨C, hc.1, hc.2, rfl⟩
  refine le_antisymm ((csInf_le (OrderBot.bddBelow _) hm).trans ?_) ?_
  · exact (mk_le_mk_of_subset (show C ⊆ B from fun _ h ↦ h.1)).trans hs
  obtain ⟨D, ho, hp, he⟩ := csInf_mem (show T.Nonempty from ⟨_, hm⟩)
  exact (large_basis (x := x) (B := D) ⟨ho, hp⟩).trans_eq he

omit [Uncountable I] in
theorem weight_test {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) :
    Cardinals.weight (Power I J) ≤ κ ↔ ∃ C : Set (Set I), CofinalTests C ∧ #C ≤ κ := by
  refine ⟨fun h ↦ ?_, fun ⟨_, hc, hs⟩ ↦ weight_upper J hk hc hs⟩
  let x : Power I J := fun _ ↦ ⟨∅, finite_empty⟩
  obtain ⟨B, hb, hs⟩ := (weight_le_iff hk).mp h
  let C := {b ∈ B | x ∈ b}
  have hc : IsLocalPiBase x C := by
    refine ⟨fun b h ↦ ⟨hb.isOpen h.1, x, h.2⟩, fun U ho hx ↦ ?_⟩
    obtain ⟨b, h, hxb, ht⟩ := hb.exists_subset_of_mem_open hx ho
    exact ⟨b, ⟨h, hxb⟩, ht⟩
  obtain ⟨D, hd, ht⟩ := cofinal_tests hc
  exact ⟨D, hd, ht.trans ((mk_le_mk_of_subset (sep_subset _ _)).trans hs)⟩

end TopologyByExample.Leptin
