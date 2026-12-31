/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Bounds
public import TopologyByExample.Forcing.RandomFree.Preservation

/-!
# Uniformly numbering finite families of promises

We assign a different natural number to each promise, and thin a
cofinal family until the numbers and the slots witnessing the promises
lie in fixed finite intervals. The numberings belong to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T θ s F q m n G J : ZFSet.{u}}

/-- Codes for finite numberings of promises. -/
abbrev codes (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) :=
  finSubsetsIn V (ZFSet.prod ZFSet.omega (promises V T))

/-- The set of codes belongs to the model. -/
theorem codes_mem (ht : T ∈ V) : codes V T ∈ V :=
  finSubsetsIn_mem (prod_mem omega_mem (promises_mem ht))

/-- A numbering may leave numbers unused, but a number identifies at most one promise. -/
def Numbers (F n G : ZFSet.{u}) : Prop :=
  (∀ z ∈ F, ∃ i ∈ n, ZFSet.pair i z ∈ G) ∧
  ∀ i ∈ n, ∀ z ∈ F, ∀ w ∈ F, ZFSet.pair i z ∈ G → ZFSet.pair i w ∈ G → z = w

/-- Numberings can be chosen in the model. -/
theorem def_numbers : Definable3 V Numbers := by
  unfold Numbers
  zfdef

/-- Every finite family of promises can be numbered in some finite interval. -/
theorem Condition.numbers (h : Condition V T θ s F) (ht : T ∈ V) :
    ∃ n ∈ ZFSet.omega, ∃ G ∈ codes V T, Numbers F n G := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (promises_mem ht)).mp h.tasks
  obtain ⟨f, -, hi⟩ := slots hf ZFSet.omega_zero
  obtain ⟨n, hn, hb⟩ := exists_omega_bound_finite
    (hf.image fun z ↦ zfNat (f z)) fun _ ⟨z, _, he⟩ ↦ he ▸ zfNat_mem_omega _
  obtain ⟨G, hg, he⟩ := exists_mem_finSubsetsIn (prod_mem omega_mem (promises_mem ht))
    (hf.image fun z ↦ ZFSet.pair (zfNat (f z)) z) fun _ ⟨z, hz, he⟩ ↦
      he ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, hs hz⟩
  have eq {z i} (h : ZFSet.pair i z ∈ G) : zfNat (f z) = i := by
    obtain ⟨z', _, he'⟩ := (he _).mp h
    obtain ⟨hh, rfl⟩ := ZFSet.pair_inj.mp he'
    exact hh
  exact ⟨n, hn, G, hg, fun z hz ↦ ⟨_, hb _ ⟨z, hz, rfl⟩, (he _).mpr ⟨z, hz, rfl⟩⟩,
    fun i _ z hz w hw h₁ h₂ ↦ hi hz hw (zfNat_injective ((eq h₁).trans (eq h₂).symm))⟩

/-- Uniform bounds on a cofinal subfamily. The selector gives, at each surviving
index, a numbering of all the promises. -/
theorem uniform_numbers (ht : T ∈ V) (hq : q ∈ V)
    (hf : ZFSet.IsFunc W (conditions V T θ) q)
    (hj : J ∈ V) (hs : J ⊆ W) (hc : IsCofinalAleph1In V J) :
    ∃ K ∈ V, K ⊆ J ∧ IsCofinalAleph1In V K ∧ ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      ∃ e ∈ V, ∀ ξ ∈ K, Respects V T (fst (apply q ξ)) (snd (apply q ξ)) m ∧
        Numbers (snd (apply q ξ)) n (apply e ξ) := by
  have hω := omega_mem (M := V)
  have h (ξ) (hξ : ξ ∈ W) := (decode (apply_mem_codomain hf hξ)).1
  have hd : Definable2 V (fun ξ m ↦ Respects V T (fst (apply q ξ)) (snd (apply q ξ)) m) :=
    (def_respects ht).app (defTerm_fst (.apply (.const hq) (.var 0)))
      (defTerm_snd (.apply (.const hq) (.var 0))) (.var 1)
  obtain ⟨m, hm, hI⟩ := hc.exists_fibre hj hs hω isCountableIn_omega hd
    fun ξ hξ ↦ (h ξ (hs hξ)).bounded ht
  let I := ZFSet.sep (fun ξ ↦ Respects V T (fst (apply q ξ)) (snd (apply q ξ)) m) J
  have hi : I ∈ V := CanjarIteration.sep_mem' hj (hd.app (.var 0) (.const (trans hω hm)))
  have his : I ⊆ W := fun _ h ↦ hs (ZFSet.sep_subset h)
  have hd' : Definable2 V (fun ξ n ↦ ∃ G ∈ codes V T, Numbers (snd (apply q ξ)) n G) :=
    DefinablePred.bex' (P := fun G ρ ↦ Numbers (snd (apply q (ρ 0))) (ρ 1) G)
      (.const (codes_mem ht)) (def_numbers.app (defTerm_snd (.apply (.const hq) (.var 1)))
        (.var 2) (.var 0))
  obtain ⟨n, hn, hK⟩ := hI.exists_fibre hi his hω isCountableIn_omega hd'
    fun ξ hξ ↦ (h ξ (his hξ)).numbers ht
  let K := ZFSet.sep (fun ξ ↦ ∃ G ∈ codes V T, Numbers (snd (apply q ξ)) n G) I
  have hk : K ∈ V := CanjarIteration.sep_mem' hi (hd'.app (.var 0) (.const (trans hω hn)))
  have hp : Definable2 V (fun ξ G ↦ Numbers (snd (apply q ξ)) n G) :=
    def_numbers.app (defTerm_snd (.apply (.const hq) (.var 0))) (.const (trans hω hn)) (.var 1)
  obtain ⟨e, he, -, hg⟩ := exists_selector_of_definable hk (codes_mem ht) hp
    fun _ h ↦ (ZFSet.mem_sep.mp h).2
  refine ⟨K, hk, fun _ hx ↦ ZFSet.sep_subset (ZFSet.sep_subset hx),
    hK, m, hm, n, hn, e, he, fun ξ hξ ↦ ?_⟩
  exact ⟨(ZFSet.mem_sep.mp (ZFSet.sep_subset hξ)).2, hg ξ hξ⟩

end TopologyByExample.Forcing.RandomFree
