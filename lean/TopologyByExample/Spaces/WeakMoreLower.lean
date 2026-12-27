/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreSlots
public import TopologyByExample.Theorems.WeakProductSupports
public import TopologyByExample.Cardinals.TinyBundle008

/-!
# Cardinal lower bounds from changing one slot

The centre misses a fixed group element at every position. Every dense
set must collectively have all positions in its finite supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

open Cardinal Cardinals

variable {I G : Type} [One G] {L : Set I} [TopologicalSpace G]

theorem index_density : #I ≤ density (Mixed G L) := by
  obtain ⟨D, hd, hh⟩ := exists_dense_mk_le_density (Mixed G L)
  have hs : (univ : Set I) ⊆ ⋃ x : D, supp x.val := by
    intro i _
    have hn : (moved G L i).Nonempty :=
      ⟨_, (flipped_moved (finite_singleton i)).mpr (mem_singleton _)⟩
    obtain ⟨x, hx, hm⟩ := hd.inter_open_nonempty _ (moved_clopen i).isOpen hn
    refine mem_iUnion.mpr ⟨⟨x, hm⟩, ?_⟩
    change x.val i ≠ base G L i
    exact fun he ↦ hx ((congrArg active he).trans (active_base _ _))
  have hk := aleph0_le_density (Mixed G L)
  rw [← mk_univ]
  refine (mk_le_mk_of_subset hs).trans ((mk_iUnion_le _).trans ?_)
  apply le_trans _ (mul_eq_self hk).le
  exact mul_le_mul' hh (ciSup_le' fun x ↦
    (le_aleph0_iff_set_countable.mpr (supp_finite x.val).countable).trans hk)

theorem index_lower [Nontrivial G] [T1Space G] :
    #I ≤ spread (Mixed G L) ∧ #I ≤ piCharacter (Mixed G L) ∧ #I ≤ pseudocharacter (Mixed G L) := by
  obtain ⟨a, ha⟩ := exists_ne (1 : G)
  have h (i : I) : (centre G L).val i ≠ Sum.inl a := by
    intro he
    exact ha ((congrArg value he).symm.trans (value_base L i))
  apply Standard.coords_le IsInducing.subtypeVal (centre G L) _ h
  intro x i
  let v := fun _ : I ↦ (Sum.inl a : Factor G)
  exact ⟨replaceAt x {i} (finite_singleton i) v, replaceAt_in x _ v (mem_singleton i),
    fun _ h ↦ replaceAt_out _ _ _ h⟩

end TopologyByExample.WeakProduct.Switch
