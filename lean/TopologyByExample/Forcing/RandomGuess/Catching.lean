/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Ground
public import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.TreePoset.Model

/-!
# Catching the sequences of a stage

Let `W` be a model which contains the ground model `V`. We consider the following property of `W`.
For each sequence of sets of natural numbers indexed by the countable ordinals of `V`, there is an
arbitrarily large countable ordinal `δ` such that the set of strings of the stage `δ` of the ground
model catches all sequences of relations which are coded by terms with index below `δ`.

It follows from the existence of good submodels, and it is a first-order property of `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- The rows of `G` form a sequence of relations in `V` whose `n`-th term is small of order `n`. -/
def IsRow (V : Set ZFSet.{u}) (G : Set ℕ) : Prop :=
  ∀ n : ℕ, row G n ∈ reals V ∧ ∀ c, weight (valueAt (row G n) c) ≤ 2⁻¹ ^ n

/-- For each sequence `t` of sets of natural numbers in `W`, indexed by the countable ordinals of
`V`, there are arbitrarily large `δ` such that the stage `δ` of the ground model catches all the
sequences of small relations coded by rows of the terms of `t` with index below `δ`. -/
def Catching (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (U : ZFSet.{u} → Set ℕ) : Prop :=
  ∀ t ∈ W, ZFSet.IsFunc (aleph1In V) (powersetIn W ZFSet.omega) t → ∀ ξ₀ ∈ aleph1In V,
    ∃ δ ∈ aleph1In V, ξ₀ ∈ δ ∧ ∀ ξ ∈ δ, ∀ G : Set ℕ, apply t ξ = natSet G → ∀ e : ℕ,
      IsRow V (row G e) → ∀ k : ℕ, ∃ n ≥ k, value (row (row G e) n) (ptY (U δ)) ⊆ setS (U δ)

/-- **Good submodels give the catching property.** -/
theorem catching_of_supplied (hVW : V ⊆ W) (hs : Supplied W (systems V U)) : Catching V W U := by
  intro t ht hf ξ₀ hξ₀
  obtain ⟨θ, hθ, hθr, hθ1, N, hN, hz, _, ⟨δ, hδ, rfl⟩, hT, hG⟩ :=
    hs (ZFSet.pair primSet (ZFSet.pair t ξ₀)) (pair_mem primSet_mem (pair_mem ht
      (hVW (trans aleph1In_mem hξ₀))))
  have hm : Model W θ N := ⟨hθ, hθr, hθ1, hN⟩
  have hp {x y} (h : ZFSet.pair x y ∈ N) := elemSubmodel_pair_proj_mem hm.mem hm.regular
    hm.elem.2.2 h
  obtain ⟨hprim, hz⟩ := hp hz
  obtain ⟨htN, hξN⟩ := hp hz
  have ha : ArithModel W θ N := ⟨hm, hprim⟩
  have hA := ha.arithClosed
  refine ⟨δ, hδ, (hG.trace ξ₀ hξ₀).mp hξN, fun ξ hξ G hGe e hr k ↦ ?_⟩
  have hξ1 : ξ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive.mem_trans hξ hδ
  have hξN : ξ ∈ N := (hG.trace ξ hξ1).mpr hξ
  have htf := isFunction_of_isFunc hf
  have hpt := pair_apply_mem htf (a := ξ) (by rwa [dom_eq_of_isFunc hf])
  rw [hGe] at hpt
  have hne := ha.nonempty
  have hGN := ha.real (R := fun x ↦ ∃ v ∈ t, ∃ c ∈ v, ∃ w ∈ c, v = ZFSet.pair ξ w ∧ x ∈ w)
    (by bdef hne)
  have hGm (n : ℕ) : (∃ v ∈ t, ∃ c ∈ v, ∃ w ∈ c, v = ZFSet.pair ξ w ∧ zfNat n ∈ w) ↔ n ∈ G := by
    constructor
    · rintro ⟨_, hv, _, -, w, -, rfl, hn⟩
      exact zfNat_mem_natSet.mp (htf.2 _ _ _ hpt hv ▸ hn)
    · exact fun h ↦ ⟨_, hpt, {ξ, natSet G}, by simp [ZFSet.pair], _, by simp, rfl,
        zfNat_mem_natSet.mpr h⟩
  simp only [hGm] at hGN
  have hG' := ar_mem hGN
  refine catch_of_good ha hT hG (τ := fun n ↦ row (row G e) n) ?_ (fun n ↦ (hr n).1)
    (fun n ↦ (hr n).2) k
  simp only [row, Set.mem_ofPred_eq]
  simp only [Set.mem_ofPred_eq] at hG'
  arith hA [hG', Primrec₂.natPair]

end TopologyByExample.Forcing.RandomGuess
