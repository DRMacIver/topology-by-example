/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Ultra
public import TopologyByExample.Forcing.Combinatorics.IncreasingFamilies
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Combinatorics.Club

/-!
# A column unbounded along a uniform ultrafilter

Consider an increasing unbounded family of downward closed graphs.
Along any cofinal set of indices, arbitrarily late columns attain
each finite height cofinally often. A single uniform ultrafilter
can therefore witness divergence in one such column.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel CanjarIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {B K m : ZFSet.{u}}

/-- The vertical sections of each graph are initial segments of the natural numbers. -/
@[expose] def Downward (B : ZFSet.{u}) : Prop :=
  ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
    ZFSet.pair ξ (ZFSet.pair n w) ∈ B

/-- Some column beyond any given cutoff reaches all heights cofinally often. -/
theorem high_column (hb : B ∈ V) (hi : Increasing W B) (hu : Unbounded V W B)
    (hk : K ∈ V) (hks : K ⊆ W) (hkc : IsCofinalAleph1In V K) (hm : m ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, m ⊆ n ∧ ∀ v ∈ ZFSet.omega, ∀ γ ∈ W, ∃ ξ ∈ K,
      γ ∈ ξ ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B := by
  have hω := omega_mem (M := V)
  have hmv := trans hω hm
  by_contra! hno
  let R (n v γ : ZFSet.{u}) : Prop := m ⊆ n → ∀ ξ ∈ K, γ ∈ ξ →
    ZFSet.pair ξ (ZFSet.pair n v) ∉ B
  have hd : Definable2 V (fun n γ ↦ ∃ v ∈ ZFSet.omega, R n v γ) := by
    unfold R
    zfdef
  obtain ⟨δ, hδ, h⟩ := exists_countable_bound hω isCountableIn_omega hd fun n hn ↦ by
    by_cases hmn : m ⊆ n
    · obtain ⟨v, hv, γ, hγ, ht⟩ := hno n hn hmn
      exact ⟨γ, hγ, v, hv, fun _ ↦ ht⟩
    · exact ⟨_, omega_mem_aleph1In, _, ZFSet.omega_zero, fun h ↦ (hmn h).elim⟩
  have hdv := trans aleph1In_mem hδ
  have hR : Definable2 V (fun n v ↦ R n v δ) := by
    unfold R
    zfdef
  obtain ⟨ρ, hρ, hh⟩ := hu _ (pairSep_mem hR hω hω) fun n hn ↦ by
    obtain ⟨γ, hγ, v, hv, ht⟩ := h n hn
    exact ⟨v, hv, pair_mem_pairSep.mpr ⟨hn, hv, fun hmn ξ hξ hδξ ↦
      ht hmn ξ hξ ((isOrdinal_aleph1In.mem (hks hξ)).isTransitive _ hδξ hγ)⟩⟩
  obtain ⟨α, hα, ha⟩ := finite_bound (V := V) (fun b : Bool ↦ if b then ρ else δ)
    (by rintro (_ | _)
        · exact hδ
        · exact hρ)
  obtain ⟨ξ, hξ, hαξ⟩ := hkc α hα
  have hs := (isOrdinal_aleph1In.mem (hks hξ)).isTransitive _ hαξ
  obtain ⟨n, -, hmn, v, -, hnv, hξB⟩ := Hits.up hi hρ (hks hξ) (hs (ha true)) hh m hm
  exact (pair_mem_pairSep.mp hnv).2.2 hmn ξ hξ (hs (ha false)) hξB

/-- In one column the graphs reach every height on an ultrafilter-large set. -/
theorem ultra_high (hb : B ∈ V) (hi : Increasing W B) (hu : Unbounded V W B)
    (hd : Downward B) (hk : K ∈ V) (hks : K ⊆ W) (hkc : IsCofinalAleph1In V K)
    (hm : m ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, m ⊆ n ∧ ∃ U, IsUniformUltrafilterIn V U ∧ K ∈ U ∧
      ∀ v ∈ ZFSet.omega, ZFSet.sep (fun ξ ↦ ξ ∈ K ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B) W ∈ U := by
  have hω := omega_mem (M := V)
  obtain ⟨n, hn, hmn, h⟩ := high_column hb hi hu hk hks hkc hm
  have hnv := trans hω hn
  have hp : Definable2 V (fun v ξ ↦ ξ ∈ K ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B) := by zfdef
  obtain ⟨U, hU, ht⟩ := RandomFree.exists_uniform hω ⟨_, hm⟩ hp fun F hf γ hγ ↦ by
    obtain ⟨v, hv, hvf⟩ := exists_omega_bound_finite (finite_of_mem_finSubsetsIn hω hf)
      fun _ hx ↦ subset_of_mem_finSubsetsIn hω hf hx
    obtain ⟨ξ, hξ, hγξ, hξv⟩ := h v hv γ hγ
    exact ⟨ξ, hks hξ, hγξ, fun w hw ↦ ⟨hξ, hd _ _ _ _ (hvf w hw) hξv⟩⟩
  exact ⟨n, hn, hmn, U, hU, hU.upward _ (ht m hm) _ hk hks
    (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2.1), ht⟩

end TopologyByExample.Forcing.RandomFree
