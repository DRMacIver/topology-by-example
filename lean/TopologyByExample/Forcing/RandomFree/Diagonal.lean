/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Ultra
public import TopologyByExample.Forcing.RandomFree.Columns
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Detecting failure of sparsity

If a finitely approximated relation has unbounded support, one
slot occurs unboundedly often. For that slot the sets of columns
forbidding it on a given point have unbounded finite intersections.
They therefore belong to a common uniform ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T d : ZFSet.{u}}

private theorem frequent_slot (hd : Approximated V T d)
    (hn : ¬ ∃ γ ∈ W, ∀ x ∈ W, ∀ n ∈ ZFSet.omega, ZFSet.pair x n ∈ d → x ∈ γ) :
    ∃ n ∈ ZFSet.omega, ∀ γ ∈ W, ∃ x ∈ W, γ ∈ x ∧ ZFSet.pair x n ∈ d := by
  have hw := aleph1In_mem (M := V)
  have hdv := hd.1
  by_contra! h
  have hp : Definable2 V (fun n γ ↦ ∀ x ∈ W, γ ∈ x → ZFSet.pair x n ∉ d) := by zfdef
  obtain ⟨δ, hδ, hδb⟩ := exists_countable_bound omega_mem isCountableIn_omega hp h
  apply hn
  refine ⟨δ, hδ, fun x hx n hnx hxn ↦ ?_⟩
  obtain ⟨γ, hγ, hb⟩ := hδb n hnx
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hx)
      ((isOrdinal_aleph1In.mem hδ).mem hγ) with hlt | rfl | hgt
  · exact mem_aleph1In_trans hδ hlt hγ
  · exact hγ
  · exact (hb x hx hgt hxn).elim

/-- In a non-sparse triangular array there is a slot forbidden at
unboundedly many points, each for a set of columns large in the same
uniform ultrafilter. -/
theorem diagonal (ht : T ∈ V)
    (hl : ∀ β ∈ W, ∀ x ∈ W, ∀ n ∈ ZFSet.omega, ZFSet.pair β (ZFSet.pair x n) ∈ T → x ∈ β)
    (hs : ¬ Sparse V T) :
    ∃ n ∈ ZFSet.omega, ∃ J ∈ V, J ⊆ W ∧ IsCofinalAleph1In V J ∧
      ∃ U, IsUniformUltrafilterIn V U ∧
        ∀ x ∈ J, ZFSet.sep (fun β ↦ ZFSet.pair β (ZFSet.pair x n) ∈ T) W ∈ U := by
  have hn : ¬ ∀ d, Approximated V T d → ∃ γ ∈ W, ∀ x ∈ W,
      ∀ n ∈ ZFSet.omega, ZFSet.pair x n ∈ d → x ∈ γ := fun h ↦ hs ⟨ht, hl, h⟩
  obtain ⟨d, hd, hb⟩ := not_forall.mp hn |>.imp fun _ ↦ not_imp.mp
  obtain ⟨n, hn, h⟩ := frequent_slot hd hb
  have hw := aleph1In_mem (M := V)
  have hnv := trans (omega_mem (M := V)) hn
  have hdv := hd.1
  let J := ZFSet.sep (fun x ↦ ZFSet.pair x n ∈ d) W
  have hj : J ∈ V := sep_mem_of_definable (by zfdef) hw
  have hu : IsCofinalAleph1In V J := fun γ hγ ↦ by
    obtain ⟨x, hx, hγx, hxn⟩ := h γ hγ
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, hxn⟩, hγx⟩
  refine ⟨n, hn, J, hj, ZFSet.sep_subset, hu, ?_⟩
  obtain ⟨x, hx, -⟩ := hu _ omega_mem_aleph1In
  have hp : Definable2 V (fun x β ↦ ZFSet.pair β (ZFSet.pair x n) ∈ T) := by zfdef
  refine RandomFree.exists_uniform hj ⟨x, hx⟩ hp fun F hf γ hγ ↦ ?_
  obtain ⟨y, hy, hγy⟩ := hu γ hγ
  have hsub : insert y {x | x ∈ F} ⊆ {x | x ∈ J} :=
    Set.insert_subset hy (fun _ hx ↦ subset_of_mem_finSubsetsIn hj hf hx)
  obtain ⟨s, hsm, he⟩ := exists_mem_finSubsetsIn (prod_mem hw omega_mem)
    (((finite_of_mem_finSubsetsIn hj hf).insert y).image (fun x ↦ ZFSet.pair x n))
    fun _ ⟨x, hx, hxe⟩ ↦ hxe ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.sep_subset (hsub hx), hn⟩
  obtain ⟨β, hβ, hβs⟩ := hd.2.2 s hsm fun z hz ↦ by
    obtain ⟨x, hx, rfl⟩ := (he z).mp hz
    exact (ZFSet.mem_sep.mp (hsub hx)).2
  have hyβ := hl _ hβ _ (ZFSet.sep_subset hy) _ hn
    (hβs _ ((he _).mpr ⟨y, .inl rfl, rfl⟩))
  exact ⟨β, hβ, mem_aleph1In_trans hβ hγy hyβ, fun x hx ↦
    hβs _ ((he _).mpr ⟨x, .inr hx, rfl⟩)⟩

end TopologyByExample.Forcing.RandomFree
