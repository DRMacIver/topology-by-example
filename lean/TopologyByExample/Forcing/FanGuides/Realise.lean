/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Choices
import TopologyByExample.Forcing.FanGuides.Tables
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Realising the predicted requirements

When the diamond guess is correct, a small guide meets the predicted requirements.
This supplies a solution without making a choice that depends on the forcing names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A D W γ Λ w u d p K θ X e α : ZFSet.{u}} {s z : ℕ → ZFSet.{u}}

private theorem predicted_dense (h : RightAt V A D W w u d p X e K)
    (g : Guide V K A W s z) (ha : α ∈ Model.height V K) :
    ∃ n : ℕ, DiamondTable.entry d p (Model.height V K) ∅ α (apply w (s n)) := by
  suffices ∃ n, ∀ Y ∈ K, apply e Y = α → WordDense A Y → s n ∈ Y by
    obtain ⟨n, hn⟩ := this
    exact ⟨n, (h.dense _ ha _ (g.seq n) (g.inN n)).mpr hn⟩
  by_cases he : ∃ Y ∈ K, apply e Y = α ∧ WordDense A Y
  · obtain ⟨Y, hY, rfl, hs, hd⟩ := he
    obtain ⟨n, hn⟩ := g.generic Y hY hs hd
    exact ⟨n, fun Z hZ hh _ ↦ (h.inj.apply_inj (h.sub hZ) (h.sub hY) hh).symm ▸ hn⟩
  exact ⟨0, fun Y hY h' hd ↦ (he ⟨Y, hY, h', hd⟩).elim⟩

private theorem predicted_table (hm : Model V θ K) (h : RightAt V A D W w u d p X e K)
    (g : Guide V K A W s z) (ha : α ∈ Model.height V K) :
    ∃ m, ∀ n ≥ m, ∀ x ∈ D, DiamondTable.entry d p (Model.height V K)
      (insert (apply u x) (apply u x)) α (apply w (s n)) → x ∈ z n := by
  suffices ∃ m, ∀ n ≥ m, ∀ Φ ∈ K, apply e Φ = α → Narrow V A W Φ → apply Φ (s n) ⊆ z n by
    obtain ⟨m, hv⟩ := this
    refine ⟨m, fun n hn x hx h' ↦ ?_⟩
    obtain ⟨Φ, hΦ, he, hi, hy⟩ := (h.value _ ha _ (g.seq n) (g.inN n) x hx).mp h'
    exact hv n hn Φ hΦ he hi hy
  by_cases he : ∃ Φ ∈ K, apply e Φ = α ∧ Narrow V A W Φ
  · obtain ⟨Φ, hΦ, rfl, hr⟩ := he
    have hΦV := hm.trans hΦ
    obtain ⟨j, hj, hval⟩ := hr.2
    obtain ⟨m, hv⟩ := g.covers Φ hΦ j hj (fun _ _ _ ↦ hr.unique hΦV)
      fun t ht ↦ by
        obtain ⟨Y, -, hy⟩ := hval t ht
        exact ⟨Y, hy⟩
    refine ⟨m, fun n hn Ψ hΨ e' _ ↦ ?_⟩
    obtain rfl := h.inj.apply_inj (h.sub hΨ) (h.sub hΦ) e'
    obtain ⟨_, _, hy, _⟩ := hr.value hΦV (g.seq n)
    exact hv n hn _ hy
  exact ⟨0, fun _ _ Φ hΦ h' hr ↦ (he ⟨Φ, hΦ, h', hr⟩).elim⟩

/-- At a correct prediction, the desired path and small alternatives exist. -/
theorem exists_meetsTable (hg : Growth V A D γ Λ) (hm : Model V θ K)
    (ha : A ∈ K) (hf : finSeqs A ∈ K) (hγ : γ ∈ K)
    (h : RightAt V A D (widthSet V A D γ Λ) w u d p X e K) :
    ∃ b ∈ V, ∃ v ∈ V, MeetsTable A (finSubsetsIn V D) D γ (widthSet V A D γ Λ)
      w u d p (Model.height V K) b v := by
  have hs : (∅ : ZFSet.{u}) ∈ finSeqs A :=
    mem_finSeqs.mpr ⟨_, ZFSet.omega_zero, ZFSet.empty_subset _, fun i hi ↦
      (ZFSet.notMem_empty i hi).elim⟩
  obtain ⟨s, z, g, -, hsmall⟩ := hg.exists_guide hm ha hf hγ hs (nat_in hm ha 0)
  have hw n : ZFSet.pair (insert (apply γ (s n)) (apply γ (s n))) (ZFSet.pair (s n) (z n)) ∈
      widthSet V A D γ Λ := by
    obtain ⟨c, hc⟩ := hg.value (g.seq n)
    rw [apply_eq_of_mem (isFunction_of_isFunc hg.func) hc]
    exact hsmall n c hc
  have hz n : z n ∈ finSubsetsIn V D := by
    have h' := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp (hw n)).1).2
    exact (ZFSet.pair_mem_prod.mp h').2
  obtain ⟨b, hb, hbf, he⟩ := graph_of_pairs (finSeqs_mem_of_mem hg.base) g.seq g.path
  obtain ⟨v, hv, hvf, he'⟩ := graph_of_pairs (finSubsetsIn_mem hg.range) hz g.sets
  refine ⟨b, hb, v, hv, hbf, hvf, ?_, ?_, ?_, ?_⟩
  · intro i hi
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    rw [he, he']
    exact ⟨g.length n, (h.word _ (g.seq n)).mpr (g.inN n), hw n⟩
  · intro i hi j hj hle
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    rw [he, he]
    exact g.mono (zfNat_subset_iff.mp hle)
  · intro α hα
    obtain ⟨n, hn⟩ := predicted_dense h g hα
    exact ⟨_, zfNat_mem_omega n, by rw [he]; exact hn⟩
  intro α hα
  obtain ⟨m, hm'⟩ := predicted_table hm h g hα
  refine ⟨_, zfNat_mem_omega m, fun i hi hle ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  rw [he, he']
  exact hm' n (zfNat_subset_iff.mp hle)

end TopologyByExample.Forcing.FanIteration
