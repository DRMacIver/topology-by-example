/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.CodeStep
public import TopologyByExample.Forcing.GradedFull.Reduction

/-!
# Refining a tower of graded sets

Keep the number and the finite set of a graded tuple unchanged, and replace its row by
a later row on another tower with a smaller tail. This leaves the grading unchanged.
If the towers agree at the height of the submodel, a hit on the new tuple gives a hit on
the original tuple.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit SubOstaszewski BoundedQSet PartitionTight

/-- Each row of `B` almost contains some later row of `B'`. -/
def RefinesRows (I B B' : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, ∃ j ∈ I, i ∈ j ∧ Ev fun k ↦ ZFSet.pair j k ∈ B' → ZFSet.pair i k ∈ B

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N T B B' L : ZFSet.{u}}

/-- An inclusion at the height of the submodel transfers hits in the opposite direction. -/
theorem RefinesRows.reduction (h : RefinesRows (aleph1In V) B B') (hm : Model V θ N)
    (hB : B ∈ N) (hB' : B' ∈ N)
    (hδ : ∀ k ∈ ZFSet.omega, ZFSet.pair (Model.height V N) k ∈ B →
      ZFSet.pair (Model.height V N) k ∈ B') :
    RowReduction (graded V) (rows V) (rel V T) N
      (hitSet V T B N (Model.height V N) L) (hitSet V T B' N (Model.height V N) L) := by
  let R := ZFSet.sep (fun w ↦ ∃ u ∈ graded V, ∃ v ∈ graded V, w = ZFSet.pair u v ∧
    ∃ x ∈ ZFSet.omega.{u}, ∃ i ∈ aleph1In V, ∃ z ∈ ZFSet.omega.{u}, ∃ E ∈ finSets V,
    ∃ j ∈ aleph1In V, ∃ t ∈ ZFSet.omega.{u}, IsTup V u x i z E ∧ IsTup V v x j t E ∧ i ∈ j ∧
      ∀ k ∈ ZFSet.omega.{u}, t ⊆ k → ZFSet.pair j k ∈ B' → z ⊆ k ∧ ZFSet.pair i k ∈ B)
    (ZFSet.prod (graded V) (graded V))
  have hω := hm.omega_mem hB
  have hR : R ∈ N := by
    have hne : ∃ a, a ∈ N := ⟨_, hB⟩
    have h1 := hm.aleph1 hB
    have hE : finSets V ∈ N := TreePoset.model_finSubsets_mem hm h1
    have h2 := hm.prod_mem hω hE
    have h3 := hm.prod_mem h1 h2
    have hg : graded V ∈ N := hm.prod_mem hω h3
    unfold R IsTup
    exact sep_mem_model hm (hm.prod_mem hg hg) (by simp only [ZFSet.subset_def]; bdef hne)
  refine ⟨R, hR, ?_, ?_⟩
  · intro mc hmc u hu hmu
    obtain ⟨m, hm, c, hc, rfl⟩ := ZFSet.mem_prod.mp hmc
    obtain ⟨x, hx, i, hi, z, hz, E, hE, rfl⟩ := exists_tup hu
    obtain ⟨j, hj, hij, a, ha, hji⟩ := h i hi
    obtain ⟨z, rfl⟩ := mem_omega_iff.mp hz
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    have ht := zfNat_mem_omega.{u} (max a z)
    have hv := mem_graded.mpr ⟨hx, hj, ht, hE⟩
    refine ⟨_, hv, pair_mem_rel.mpr ⟨⟨hm, hc⟩, hv, (pair_mem_rel.mp hmu).2.2⟩,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩, _, hu, _, hv, rfl, x, hx, i, hi,
        _, hz, E, hE, j, hj, _, ht, isTup hi hz hE, isTup hj ht hE, hij, fun k hk htk hkB ↦ ?_⟩⟩
    exact ⟨fun _ hz ↦ htk (zfNat_subset_iff.mpr (le_max_right _ _) hz),
      hji k hk (fun _ ha ↦ htk (zfNat_subset_iff.mpr (le_max_left _ _) ha)) hkB⟩
  intro u hu v _ huv n hn
  obtain ⟨-, _, -, _, -, he, x, _, i, _, z, hz, E, _, j, hj, t, _, h1, h2, hij, hsub⟩ :=
    ZFSet.mem_sep.mp huv
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain rfl := h1.eq
  obtain rfl := h2.eq
  obtain ⟨hn, -, hvN, hb, he⟩ := pair_mem_hitSet.mp hn
  obtain ⟨hxN, hjN⟩ := hm.unpair hvN
  obtain ⟨hjN, htN⟩ := hm.unpair hjN
  have hiN := hm.countable_subset hjN (isCountableIn_of_mem_aleph1In hj) hij
  have hzN := hm.countable_subset hω isCountableIn_omega hz
  refine pair_mem_hitSet.mpr ⟨hn, hu,
    hm.pair hxN (hm.pair hiN (hm.pair hzN (hm.unpair htN).2)), fun k hk hxk hkB ↦ ?_, he⟩
  exact (hb k hk hxk (hδ k hk hkB)).elim (hsub k hk)

end TopologyByExample.Forcing.GradedFull
