/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Basic
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# The separation order at a proper stage

Under CH the separation order can be presented on the first uncountable ordinal.
Every antichain of the presentation injects into the countable set of stems.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Y R e : ZFSet.{u}}

private theorem countable_sepA : IsCountableIn V (sepA V) :=
  isCountableIn_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem)
    (isCountableIn_prod omega_mem rndBinSeqs_mem isCountableIn_omega isCountableIn_rndBinSeqs)

private theorem size (hc : CHIn V) (hY : Y ∈ V) (hs : Y ⊆ cantorRealsIn V) :
    HasInjectionIn V (sepP V Y) (aleph1In V) := by
  have hw := aleph1In_mem (M := V)
  have ho : ZFSet.omega.{u} ∈ V := omega_mem
  have hi : HasInjectionIn V ZFSet.omega (aleph1In V) :=
    hasInjectionIn_of_subset ho omega_subset_aleph1In
  have hy := hasInjectionIn_trans hY cantorRealsIn_mem hw (hasInjectionIn_of_subset hY hs)
    (hasInjectionIn_trans cantorRealsIn_mem (powersetIn_mem ho) hw
      hasInjectionIn_cantorRealsIn_powerset_omega hc)
  refine hasInjectionIn_trans (sepP_mem hY) (prod_mem sepA_mem (sepB_mem hY)) hw
    (hasInjectionIn_of_subset (sepP_mem hY) ?_)
    (hasInjectionIn_prod_of_bounds hw isCardinalIn_aleph1In omega_subset_aleph1In
      sepA_mem (sepB_mem hY) (hasInjectionIn_trans sepA_mem ho hw countable_sepA hi)
      (hasInjectionIn_finSubsetsIn (prod_mem ho hY) hw isCardinalIn_aleph1In omega_subset_aleph1In
        (hasInjectionIn_prod_of_bounds hw isCardinalIn_aleph1In omega_subset_aleph1In
          ho hY hi hy)))
  intro z hz
  obtain ⟨a, ha, E, hE, rfl, -⟩ := exists_of_mem_sepP hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hE⟩

/-- A presentation with zero as greatest condition. -/
theorem exists_copy (hc : CHIn V) (hY : Y ∈ V) (hs : Y ⊆ cantorRealsIn V) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ ∃ e ∈ V, Copy V Y R e := by
  let P := sepPoset V Y hY
  have hw := aleph1In_mem (M := V)
  obtain ⟨e, he, hf, ht, h⟩ := exists_surjection_map_empty P hw
    (omega_subset_aleph1In ZFSet.omega_zero) (size hc hY hs)
  refine ⟨_, pullback_le_mem P hw he, ?_, e, he, hf, ht, h, fun i hi j hj ↦ ?_⟩
  · intro z hz
    obtain ⟨i, hi, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩
  rw [pair_mem_pairSep, and_iff_right hi, and_iff_right hj]
  change ZFSet.pair _ _ ∈ ZFSet.pairSep _ _ _ ↔ _
  rw [pair_mem_pairSep]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨apply_mem_codomain hf hi, apply_mem_codomain hf hj, h⟩⟩

namespace Copy

variable {i j : ZFSet.{u}} (h : Copy V Y R e)

include h

theorem mem (hi : i ∈ aleph1In V) : apply e i ∈ sepP V Y :=
  apply_mem_codomain h.func hi

theorem le_iff (hY : Y ∈ V) (hi : i ∈ aleph1In V) (hj : j ∈ aleph1In V) :
    ZFSet.pair i j ∈ R ↔ (sepPoset V Y hY).Le (apply e i) (apply e j) := by
  change _ ↔ ZFSet.pair _ _ ∈ ZFSet.pairSep _ _ _
  rw [pair_mem_pairSep, and_iff_right (h.mem hi), and_iff_right (h.mem hj), h.le i hi j hj]

private theorem common (hY : Y ∈ V) (hi : i ∈ aleph1In V) (hj : j ∈ aleph1In V)
    {a E D : ZFSet.{u}} (he : apply e i = ZFSet.pair a E) (hd : apply e j = ZFSet.pair a D) :
    ∃ k ∈ aleph1In V, ZFSet.pair k i ∈ R ∧ ZFSet.pair k j ∈ R := by
  have hp := h.mem hi
  have hq := h.mem hj
  rw [he] at hp
  rw [hd] at hq
  obtain ⟨ha, hE, h1⟩ := mem_sepP.mp hp
  obtain ⟨-, hD, h2⟩ := mem_sepP.mp hq
  have hf {F} := mem_finSubsetsIn_iff (F := F) (prod_mem omega_mem hY)
  obtain ⟨he₁, he₂⟩ := hf.mp hE
  obtain ⟨hd₁, hd₂⟩ := hf.mp hD
  have hr : ZFSet.pair a (E ∪ D) ∈ sepP V Y := mem_sepP.mpr ⟨ha, hf.mpr
    ⟨fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (fun h ↦ he₁ h) (fun h ↦ hd₁ h),
      finite_union he₂ hd₂⟩,
    fun n hn s hs hns x hx ↦ (ZFSet.mem_union.mp hx).elim (h1 n hn s hs hns x)
      (h2 n hn s hs hns x)⟩
  obtain ⟨k, hk, hk'⟩ := h.onto _ hr
  refine ⟨k, hk, (h.le_iff hY hk hi).mpr ?_, (h.le_iff hY hk hj).mpr ?_⟩
  · rw [hk', he]
    exact sepLe_iff.mpr ⟨hr, hp, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩
  rw [hk', hd]
  exact sepLe_iff.mpr ⟨hr, hq, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩

/-- The presentation is a ccc preorder on the stage labels. -/
theorem isCountablePreorder (hY : Y ∈ V) (he : e ∈ V) : StageRule.IsCountablePreorder V R := by
  let P := sepPoset V Y hY
  refine ⟨fun _ hi ↦ (h.le_iff hY hi hi).mpr (P.le_refl _ (h.mem hi)),
    fun _ hi ↦ (h.le_iff hY hi (omega_subset_aleph1In ZFSet.omega_zero)).mpr ?_,
    fun _ hi _ hj _ hk hij hjk ↦ (h.le_iff hY hi hk).mpr
      (P.le_trans ((h.le_iff hY hi hj).mp hij) ((h.le_iff hY hj hk).mp hjk)),
    fun A hA hs ha ↦ ?_⟩
  · rw [h.top]
    exact P.le_one _ (h.mem hi)
  have hb := sepB_mem hY
  refine isCountableIn_of_injective (R := fun a i ↦ ∃ D ∈ sepB V Y, apply e i = ZFSet.pair a D)
    hA sepA_mem countable_sepA (by zfdef) (fun i hi ↦ ?_) ?_
  · obtain ⟨a, h₁, D, h₂, h₃, -⟩ := exists_of_mem_sepP (h.mem (hs hi))
    exact ⟨a, h₁, D, h₂, h₃⟩
  rintro a - i hi j hj ⟨D, -, hd⟩ ⟨E, -, he⟩
  exact Classical.byContradiction fun hn ↦ ha i hi j hj hn (h.common hY (hs hi) (hs hj) hd he)

end Copy

end TopologyByExample.Forcing.FreeQSet
