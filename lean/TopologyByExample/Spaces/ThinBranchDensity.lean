/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchPaths
public import TopologyByExample.Spaces.ThinBranchNetwork
public import TopologyByExample.Cardinals.Basic

/-!
# All dense sets have full size

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP Cardinals

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

theorem lower {Y : Type} {T : Set Y} (K : Space B → Set Y)
    (h : ∀ x, (K x).Countable) (g : ∀ D : Set (Space B), Dense D → T ⊆ ⋃ d : D, K d.val) :
    #T ≤ density (Space B) := by
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density (Space B)
  apply (mk_le_mk_of_subset (g _ hd)).trans
  apply (mk_iUnion_le _).trans
  exact (mul_le_mul' hc (ciSup_le' fun d : D ↦ (h d.val).le_aleph0)).trans_eq
    (mul_aleph0_eq (aleph0_le_density _))

theorem node_lower : #(Node I) ≤ density (Space B) := by
  rw [← mk_univ]
  apply lower (fun x : Space B ↦ x.val) countable_support
  intro D hd t _
  obtain ⟨x, hx, hm⟩ := mem_closure_iff.mp (hd (atom B t)) _ (test_clopen t).isOpen
    (mem_singleton t)
  exact mem_iUnion.mpr ⟨⟨x, hm⟩, hx⟩

theorem branch_lower : #B ≤ density (Space B) := by
  apply lower (fun x : Space B ↦ {a | path a ⊆ x.val}) (fun x ↦ (finite_paths x).countable)
  intro D hd a ha
  let x := branch (B := B) ⟨a, ha⟩
  obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp (hd x) _ (box_clopen x (path_countable a)).isOpen
    mem_box
  exact mem_iUnion.mpr ⟨⟨y, hm⟩, fun t ht ↦ (hy t ht).mpr ht⟩

theorem density_eq (B : Set (ℕ → I)) [Infinite I] : density (Space B) = max #I #B := by
  refine le_antisymm ?_ (max_le ((node_size I).symm.le.trans node_lower) branch_lower)
  rw [← size]
  exact (density_le_iff ((aleph0_le_mk I).trans ((le_max_left _ _).trans_eq (size B).symm))).mpr
    ⟨univ, dense_univ, mk_set_le _⟩

end TopologyByExample.ThinBranch
