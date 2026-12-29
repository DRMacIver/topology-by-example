/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreePoset
import TopologyByExample.Forcing.IndependentSplitting.Uniform
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A compactness argument for finite families of promises

A sequence of lists of bounded sets of one fixed length has an ultrafilter limit in
the model. Each coordinate is still bounded because boundedness has finite character.
A finite set avoiding all the limits therefore avoids all the promises in arbitrarily
late lists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel IndependentSplitting FreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S k G : ZFSet.{u}}

private theorem common {ι : Type*} {U : ZFSet.{u}} (hu : IsUltrafilterIn V U)
    {T : Set ι} (ht : T.Finite) {P : ι → ZFSet.{u} → Prop}
    (h : ∀ i ∈ T, ∃ Y ∈ U, ∀ n ∈ ZFSet.omega, n ∈ Y → P i n)
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∀ i ∈ T, P i n := by
  classical
  choose! Y hY hP using h
  obtain ⟨X, hX, hx⟩ := hu.exists_subset ht hY
  obtain ⟨n, hn, hmn, hnX⟩ := hu.often _ hX m hm
  exact ⟨n, hn, hmn, fun i hi ↦ hP i hi n hn (hx i hi hnX)⟩

/-- Fixing the number of promises gives a compact family for finite avoidance. -/
theorem exists_cluster (hS : S ∈ V) (hk : k ∈ ZFSet.omega) (hG : G ∈ V)
    (hf : ZFSet.IsFunc ZFSet.omega (finSeqs (boundedSets V S)) G)
    (hd : ∀ n ∈ ZFSet.omega, dom (apply G n) = k) :
    ∃ F ∈ promises V S, ∀ c : Set ZFSet.{u}, c.Finite → (∀ α ∈ c, α ∈ aleph1In V) →
      (∀ α ∈ c, ∀ z ∈ F, α ∉ z) → ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧
        ∀ α ∈ c, ∀ z ∈ ran (apply G n), α ∉ z := by
  have hw := omega_mem (M := V)
  have hW := aleph1In_mem (M := V)
  have hB := boundedSets_mem hS
  have hT := finSeqs_mem_of_mem hB
  have hseq {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
      ZFSet.IsFunc k (boundedSets V S) (apply G n) := by
    obtain ⟨l, -, hl⟩ := mem_finSeqs.mp (apply_mem_codomain hf hn)
    rwa [← hd n hn, dom_eq_of_isFunc hl]
  obtain ⟨U, hu⟩ := exists_isUltrafilterIn (N := V)
  have hU := hu.mem
  let P (l α n : ZFSet.{u}) := ∃ t ∈ finSeqs (boundedSets V S), ZFSet.pair n t ∈ G ∧
    ∃ z ∈ boundedSets V S, ZFSet.pair l z ∈ t ∧ α ∈ z
  let Z (l : ZFSet.{u}) := ZFSet.sep (fun α ↦ ∃ Y ∈ U, ∀ n ∈ ZFSet.omega, n ∈ Y → P l α n)
    (aleph1In V)
  have hz (l : ZFSet.{u}) (hl : l ∈ k) : Z l ∈ boundedSets V S := by
    have hlV := trans (trans hw hk) hl
    refine mem_boundedSets.mpr ⟨sep_mem_of_definable (by unfold P; zfdef) hW,
      ZFSet.sep_subset, fun c hc hcz hcf ↦ ?_⟩
    obtain ⟨n, hn, -, hnP⟩ := common hu hcf (P := P l)
      (fun α hα ↦ (ZFSet.mem_sep.mp (hcz hα)).2) ZFSet.omega_zero
    refine (mem_boundedSets.mp (apply_mem_codomain (hseq hn) hl)).2.2 c hc (fun α hα ↦ ?_) hcf
    obtain ⟨t, -, ht, z, -, hzl, hαz⟩ := hnP α hα
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hf) ht
    exact apply_eq_of_mem (isFunction_of_isFunc (hseq hn)) hzl ▸ hαz
  have hfin := finite_of_mem_omega hk
  obtain ⟨F, hF, he⟩ := exists_mem_finSubsetsIn hB (hfin.image Z) (by
    rintro z ⟨l, hl, rfl⟩
    exact hz l hl)
  refine ⟨F, hF, fun c hc hcw hav m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, h⟩ := common hu (hc.prod hfin) (P := fun i n ↦ ¬P i.2 i.1 n) (by
    rintro ⟨α, l⟩ ⟨hα, hl⟩
    have hαV := trans hW (hcw α hα)
    have hlV := trans (trans hw hk) (show l ∈ k from hl)
    have hY : ZFSet.sep (P l α) ZFSet.omega ∈ V := sep_mem_of_definable (by unfold P; zfdef) hw
    rcases hu.ultra _ hY ZFSet.sep_subset with hy | hy
    · have hZF := (he _).mpr ⟨l, hl, rfl⟩
      exact (hav α hα _ hZF (ZFSet.mem_sep.mpr
        ⟨hcw α hα, _, hy, fun n _ hn ↦ (ZFSet.mem_sep.mp hn).2⟩)).elim
    · exact ⟨_, hy, fun n hn hy' hnP ↦ (ZFSet.mem_sdiff.mp hy').2 (ZFSet.mem_sep.mpr
        ⟨hn, hnP⟩)⟩) hm
  refine ⟨n, hn, hmn, fun α hα z hz hαz ↦ ?_⟩
  obtain ⟨l, hl⟩ := mem_ran.mp hz
  obtain ⟨hlk, hzB⟩ := ZFSet.pair_mem_prod.mp ((hseq hn).1 hl)
  exact h (α, l) ⟨hα, hlk⟩ ⟨_, apply_mem_codomain hf hn,
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn), z, hzB, hl, hαz⟩

end TopologyByExample.Forcing.FreeBranches
