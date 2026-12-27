/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsCone
public import TopologyByExample.Theorems.FiniteLevelsFresh
public import TopologyByExample.Spaces.FiniteLevelsColour

/-!
# A lower dimension bound from intersections of stars

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} [Uncountable D] {k n d : ℕ}

/-- The dimension is at least the difference between the size bounds. -/
theorem lower_dim (hp : 0 < k) (h : k < n) (hd : CoveringDimLe (Point D k n) d) :
    n - k ≤ d := by
  classical
  obtain ⟨s, _, hs⟩ := (infinite_univ (α := D)).exists_subset_card_eq (k - 1)
  let I := {i // i ∉ s}
  have : Uncountable I := uncountable_outside s
  let E := cone s (k := k) (by omega) h
  let m := n - k + 1
  have hm : 0 < m := Nat.succ_pos _
  obtain ⟨q, hq⟩ := colour I m hm
  obtain ⟨V, ho, hv, hb⟩ := E.thin q hd hm
  choose F hf using fun i ↦ control ((ho (q i)).mem_nhds (hv i))
  let B (i : I) := {j : I | j.val ∈ F i}
  obtain ⟨a, ha, hfree⟩ := fresh B (fun i ↦
    (F i).finite_toSet.preimage Subtype.val_injective.injOn) m _ hq
  let t := s ∪ Finset.univ.image (fun i ↦ (a i).val)
  have hu : t.card ≤ n := by
    have hl := Finset.card_union_le s (Finset.univ.image (fun i ↦ (a i).val))
    have hi : (Finset.univ.image (fun i ↦ (a i).val)).card ≤ m :=
      Finset.card_image_le.trans (by simp)
    unfold t m at *
    omega
  have hmem (i) : (E.v (a i)).val ⊆ t := by
    exact Finset.insert_subset (Finset.mem_union_right _ (Finset.mem_image_of_mem _
      (Finset.mem_univ _))) Finset.subset_union_left
  let y : Point D k n := ⟨t, (E.v (a ⟨0, hm⟩)).lower.trans
    (Finset.card_le_card (hmem _)), hu⟩
  have hit (i : Fin m) : y ∈ V i := by
    have he : q (a i) = i := ha i
    rw [← he]
    refine hf _ _ fun j hj ↦ ⟨?_, fun h ↦ hmem i h⟩
    intro ht
    rcases Finset.mem_union.mp ht with hjs | hja
    · exact Finset.mem_insert_of_mem hjs
    obtain ⟨l, _, rfl⟩ := Finset.mem_image.mp hja
    have hli : l = i := of_not_not fun hl ↦ hfree l i hl hj
    rw [hli]
    exact Finset.mem_insert_self _ _
  have hr := hb y
  have he : {i | y ∈ V i} = univ := eq_univ_of_forall hit
  rw [he, ncard_univ, Nat.card_fin] at hr
  exact Nat.le_of_succ_le_succ hr

theorem not_dim_one (hp : 0 < k) (h : k + 2 ≤ n) :
    ¬DimAtMostOneSpace (Point D k n) := by
  intro hd
  have := lower_dim hp (by omega : k < n) hd.out
  omega

end Point

end TopologyByExample.FiniteLevels
