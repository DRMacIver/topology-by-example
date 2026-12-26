/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.SmallTrace

/-!
# The positive inspections for the stationary-domain forcing

All positive entries are hereditarily countable and hence are fixed
under a model isomorphism. After a single inspection only ordinals in
the prescribed bound can be added on that branch.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

variable {θ K L h Y : ZFSet.{u}}

/-- A positive entry is hereditarily countable. -/
theorem point_hc (hx : x ∈ B.X) : x ∈ heredCardLtIn V (aleph1In V) := by
  obtain ⟨s, hs, i, hi, rfl⟩ := ZFSet.mem_prod.mp (B.sub hx)
  have hs' := TreePoset.node_hered (TreePoset.mem_trees.mpr ⟨B.tree, B.souslin⟩) hs
  exact pair_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
    hs' (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hi)

/-- The conditions agree point by point under the isomorphism. -/
theorem agree (C : Limits B.table.forcing θ K L h (B.masks (Model.height V K)))
    (hp : p ∈ side B.table.forcing K) (hx : x ∈ B.X) : x ∈ p ↔ x ∈ apply h p := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  have hh := B.point_hc hx
  have test (hm : x ∈ K) : x ∈ p ↔ x ∈ apply h p := by
    have hf := C.iso.mem_iff hm hk
    rwa [C.iso.fix hm hh] at hf
  have hcnt := (B.table.forcing.mem_conds.mp hc).2.2.1
  constructor
  · intro ht
    exact (test (C.iso.model₁.countable_subset hk hcnt ht)).mp ht
  intro ht
  have hxl := C.iso.model₂.countable_subset (C.iso.image hk) (C.iso.countable_image hk hcnt) ht
  exact (test (C.iso.mem_left hxl hh)).mpr ht

/-- The merged condition and the left condition have the same positive entries. -/
theorem same (C : Limits B.table.forcing θ K L h (B.masks (Model.height V K)))
    (hp : p ∈ side B.table.forcing K) (hx : x ∈ both h p) (ht : x ∈ B.X) : x ∈ p :=
  (ZFSet.mem_union.mp hx).elim id (B.agree C hp ht).mpr

/-- A node at or above a given level has a restriction there. -/
theorem restrict (ht : t ∈ B.T) (hδ : δ ∈ aleph1In V) (hle : δ ⊆ dom t) :
    ∃ u ∈ level B.T δ, u ⊆ t := by
  rcases (isOrdinal_aleph1In.mem hδ).mem_trichotomous
    (isOrdinal_aleph1In.mem (B.souslin.isOrdinal_dom ht)) with h | h | h
  · obtain ⟨u, hu, hs, hd⟩ := PartitionForcing.exists_restriction B.souslin ht h
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hu, hd⟩, hs⟩
  · exact ⟨_, ZFSet.mem_sep.mpr ⟨ht, h.symm⟩, fun _ h ↦ h⟩
  exact (ZFSet.mem_irrefl _ (hle h)).elim

/-- At a designated branch, impose the restriction of a singleton
target and no additional omissions. -/
theorem protect (C : Limits B.table.forcing θ K L h (B.masks (Model.height V K)))
    (hγ : Model.height V K ⊆ γ) (hp : p ∈ side B.table.forcing K)
    (ht : t ∈ level B.T γ) :
    ∃ z ∈ B.masks (Model.height V K), ∀ q ∈ V, q ⊆ K ∪ L → both h p ⊆ q →
      Avoid (both h p) q z → B.BranchTest (Model.height V K) t q := by
  obtain ⟨ht, hd⟩ := ZFSet.mem_sep.mp ht
  have hδ := C.iso.model₁.height_mem
  obtain ⟨u, hu, hut⟩ := B.restrict ht hδ (hd.symm ▸ hγ)
  have hw : ({u} : ZFSet) ∈ b3FinSubsetsIn V (level B.T (Model.height V K)) := by
    refine (mem_finSubsetsIn_iff (level_mem B.tree hδ)).mpr
      ⟨fun x hx ↦ (ZFSet.mem_singleton.mp hx).symm ▸ hu, ?_⟩
    exact (Set.finite_singleton u).subset fun _ h ↦ ZFSet.mem_singleton.mp h
  refine ⟨_, B.mask_in hδ hw (empty_fin (trans aleph1In_mem hδ)), fun q _ _ _ hv ↦
    ⟨_, hu, hut, _, (ZFSet.mem_inter.mp hp).2, ?_⟩⟩
  intro s _ i _ hx hq hm
  exact or_iff_not_imp_right.mpr fun hn ↦ B.same C hp (hv _ hq (B.mem_mask.mpr
    ⟨hx, u, ZFSet.mem_singleton.mpr rfl, hm, .inr hn⟩)) hx

/-- The full interface for positive entries, for no insertion or for
a prescribed set using only finitely many extra ordinals. -/
theorem traceTests (C : Limits B.table.forcing θ K L h (B.masks (Model.height V K)))
    (hy : IsCountableIn V Y) (hyx : Y ⊆ B.X)
    (he : e ∈ b3FinSubsetsIn V (aleph1In V)) (hf : ∀ s i, ZFSet.pair s i ∈ Y → i ∈ e)
    (hγ : γ ∈ aleph1In V) (hδγ : Model.height V K ⊆ γ) :
    B.table.TraceTests K L h (B.masks (Model.height V K)) Y γ
      (B.BranchTest (Model.height V K)) := by
  refine ⟨hy, hyx, B.branch_def C.iso.model₁.height_mem,
    fun _ hp _ ht ↦ B.protect C hδγ hp ht, ?_⟩
  intro z _ _ h _ _ _
  apply B.add_finite _ he hf
  by_cases ha : ∃ x ∈ z, x ∈ B.X
  · obtain ⟨x, hx, hx'⟩ := ha
    apply B.small_of_level (δ := Model.height V K) hγ
    intro t ht
    obtain ⟨b, -, hz, hb⟩ := h x hx hx' t ht
    exact ⟨b, hz, hb⟩
  exact B.vacuous fun x hx h' ↦ ha ⟨x, hx, h'⟩

end BranchLadder

end TopologyByExample.Forcing.TreePromises
