/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Translate
import Mathlib.Order.Filter.Finite

/-!
# Finite lists of names under an action

The top condition can be used to assemble a fixed finite list of names
into one name. The equality with any other name for this list persists
along the tail of the orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Symmetries

open Forcing Forcing.TransitiveModel Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  (A : Symmetries P) {G : Set ZFSet.{u}} {σ τ : ZFSet.{u}}

/-- Evaluate the n-th translate in the given generic filter. -/
def orbit (G : Set ZFSet.{u}) (σ : ZFSet.{u}) (n : ℕ) : ZFSet.{u} :=
  val G ((A.move n).autName σ)

theorem orbit_eq (G : Set ZFSet.{u}) (h : IsName P.P σ) (n : ℕ) :
    A.orbit G σ n = val ((A.move n).toCompleteEmbedding.preimage G) σ :=
  (A.move n).toCompleteEmbedding.val_mapName h

theorem eventually_eq (hG : IsGeneric P G) (hσ : σ ∈ V) (hn : IsName P.P σ)
    (hτ : τ ∈ V) (hm : IsName P.P τ) (he : val G σ = val G τ) :
    ∀ᶠ n in atTop, A.orbit G σ n = A.orbit G τ n := by
  obtain ⟨p, hp, hf⟩ := (truth_eq hG hσ hτ hn hm).1 he
  filter_upwards [A.eventually_mem hG hp] with n hu
  rw [A.orbit_eq G hn, A.orbit_eq G hm]
  exact (truth_eq ((A.move n).toCompleteEmbedding.preimage_isGeneric hG) hσ hτ hn hm).2
    ⟨p, ⟨hG.subset hp, hu⟩, hf⟩

theorem eventually_pair {a : ZFSet.{u}} (hG : IsGeneric P G)
    (hσ : σ ∈ V) (hn : IsName P.P σ) (ha : a ∈ V)
    (hτ : τ ∈ V) (hm : IsName P.P τ) (he : val G σ = ZFSet.pair a (val G τ)) :
    ∀ᶠ n in atTop, A.orbit G σ n = ZFSet.pair a (A.orbit G τ n) := by
  have hm' := opairName_mem P.one_mem (check_mem P.one_mem ha) hτ
  have hn' := isName_opairName P.one_mem_P (isName_check P.one_mem_P a) hm
  have ht := A.eventually_eq hG hσ hn hm' hn' (by
    rwa [val_opairName hG.one_mem, val_check hG.one_mem])
  filter_upwards [ht] with n h
  have hg := (A.move n).toCompleteEmbedding.preimage_isGeneric hG
  rw [h, A.orbit_eq G hn', val_opairName hg.one_mem, val_check hg.one_mem, A.orbit_eq G hm]

/-- A name for a finite graph of names, with fixed first entries. -/
theorem finite_graph {ι : Type v} [Finite ι] {l ν : ι → ZFSet.{u}} (hl : ∀ i, l i ∈ V)
    (hm : ∀ i, ν i ∈ V) (hn : ∀ i, IsName P.P (ν i)) :
    ∃ D ∈ V, IsName P.P D ∧ ∀ H, IsGeneric P H → ∀ z, z ∈ val H D ↔
      ∃ i, z = ZFSet.pair (l i) (val H (ν i)) := by
  let c (i : ι) := opairName P.one (check P.one (l i)) (ν i)
  let d (i : ι) := ZFSet.pair (c i) P.one
  obtain ⟨D, hD, _, he⟩ := exists_isFiniteIn_of_finite (M := V) (Set.finite_range d) (by
    rintro z ⟨i, rfl⟩
    exact pair_mem (opairName_mem P.one_mem (check_mem P.one_mem (hl i)) (hm i)) P.one_mem)
  refine ⟨D, hD, isName_iff.2 ?_, fun H hH z ↦ ?_⟩
  · intro z hz
    obtain ⟨i, rfl⟩ := (he z).1 hz
    exact ⟨_, _, rfl, P.one_mem_P,
      isName_opairName P.one_mem_P (isName_check P.one_mem_P (l i)) (hn i)⟩
  have hv (i : ι) : val H (c i) = ZFSet.pair (l i) (val H (ν i)) := by
    unfold c
    rw [val_opairName hH.one_mem, val_check hH.one_mem]
  constructor
  · intro hz
    obtain ⟨σ, p, hp, _, rfl⟩ := mem_val.1 hz
    obtain ⟨i, hi⟩ := (he _).1 hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 hi
    exact ⟨i, hv i⟩
  rintro ⟨i, rfl⟩
  exact mem_val.2 ⟨c i, P.one, (he _).2 ⟨i, rfl⟩, hH.one_mem, hv i⟩

theorem eventually_graph {ι : Type v} [Finite ι] {l ν : ι → ZFSet.{u}}
    (hG : IsGeneric P G) (hσ : σ ∈ V) (hn : IsName P.P σ) (hl : ∀ i, l i ∈ V)
    (hm : ∀ i, ν i ∈ V) (hv : ∀ i, IsName P.P (ν i))
    (he : ∀ z, z ∈ val G σ ↔ ∃ i, z = ZFSet.pair (l i) (val G (ν i))) :
    ∀ᶠ n in atTop, ∀ z, z ∈ A.orbit G σ n ↔ ∃ i, z = ZFSet.pair (l i) (A.orbit G (ν i) n) := by
  obtain ⟨D, hD, hdn, hd⟩ := finite_graph hl hm hv
  have heq : val G σ = val G D := ZFSet.ext fun z ↦ (he z).trans (hd G hG z).symm
  filter_upwards [A.eventually_eq hG hσ hn hD hdn heq] with n h
  intro z
  rw [h, A.orbit_eq G hdn, hd _ ((A.move n).toCompleteEmbedding.preimage_isGeneric hG)]
  exact exists_congr fun i ↦ by rw [A.orbit_eq G (hv i)]

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Symmetries
