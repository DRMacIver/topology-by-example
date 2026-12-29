/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Frequent
public import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Cofinal occurrence of all requested values

If each large coordinate had a value realised only at bounded
indices, the supremum of these bounds would give a tail contradicting
the filling property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel Filling

/-- Every condition admitting the requested value at some index. -/
def candidates (w W C f n v : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ ξ ∈ w, ZFSet.pair ξ p ∈ W ∧ Val f ξ n v) C

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W C f n k v p : ZFSet.{u}}

theorem candidates_mem (hW : W ∈ V) (hC : C ∈ V) (hf : f ∈ V) (hn : n ∈ V) (hv : v ∈ V) :
    candidates (aleph1In V) W C f n v ∈ V := by
  have hw : aleph1In V ∈ V := aleph1In_mem
  exact sep_mem_of_definable (by unfold Val; zfdef) hC

theorem mem_candidates {w : ZFSet.{u}} : p ∈ candidates w W C f n v ↔
    p ∈ C ∧ ∃ ξ ∈ w, ZFSet.pair ξ p ∈ W ∧ Val f ξ n v :=
  ZFSet.mem_sep

theorem Frequent.values (hW : W ∈ V) (hC : C ∈ V) (hf : f ∈ V)
    (hu : Frequent V W C) (h : Fills V (aleph1In V) f) (hk : k ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ v ∈ n,
      Frequent V W (candidates (aleph1In V) W C f n v) := by
  have ho : ZFSet.omega.{u} ∈ V := omega_mem
  have hw : aleph1In V ∈ V := aleph1In_mem
  have hkm := trans ho hk
  let P (n γ : ZFSet.{u}) := k ∈ n → ∃ v ∈ n, ∀ ξ ∈ aleph1In V, γ ∈ ξ →
    ∀ p ∈ C, ZFSet.pair ξ p ∈ W → ¬ Val f ξ n v
  have hp : Definable2 V P := by unfold P Val; zfdef
  by_contra! hn
  obtain ⟨α, hα, he⟩ := exists_countable_bound ho isCountableIn_omega hp fun n hn' ↦ by
    by_cases ha : k ∈ n
    · obtain ⟨v, hv, hvn⟩ := hn n hn' ha
      unfold Frequent at hvn
      push Not at hvn
      obtain ⟨γ, hγ, hmiss⟩ := hvn
      exact ⟨γ, hγ, fun _ ↦ ⟨v, hv, fun ξ hξ hγξ p hp hW hval ↦ hmiss ξ hξ p
        (mem_candidates.mpr ⟨hp, ξ, hξ, hW, hval⟩) hγξ hW⟩⟩
    exact ⟨_, omega_mem_aleph1In, fun ha' ↦ (ha ha').elim⟩
  let S := ZFSet.sep (fun ξ ↦ α ∈ ξ ∧ ∃ p ∈ C, ZFSet.pair ξ p ∈ W) (aleph1In V)
  have ham := trans hw hα
  have hS : S ∈ V := sep_mem_of_definable (by zfdef) hw
  obtain ⟨n, hn', hkn, hv⟩ := h S hS ZFSet.sep_subset (fun γ hγ ↦ by
    obtain ⟨ξ, hξ, p, hp, hd, hm⟩ := hu _ (union_mem_of_isOrdinal isOrdinal_aleph1In hα hγ)
    have ha := (isOrdinal_aleph1In.mem hα).mem_of_subset_of_mem (isOrdinal_aleph1In.mem hξ)
      (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hd
    have hg := (isOrdinal_aleph1In.mem hγ).mem_of_subset_of_mem (isOrdinal_aleph1In.mem hξ)
      (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hd
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, ha, p, hp, hm⟩, hg⟩) k hk
  obtain ⟨γ, hγ, hp⟩ := he n hn'
  obtain ⟨v, hnv, hmiss⟩ := hp hkn
  obtain ⟨ξ, hξ, hval⟩ := hv v hnv
  obtain ⟨hξ, ha, p, hp, hm⟩ := ZFSet.mem_sep.mp hξ
  exact hmiss ξ hξ ((isOrdinal_aleph1In.mem hξ).isTransitive _ ha hγ) p hp hm hval

end TopologyByExample.Forcing.DowCompacta
