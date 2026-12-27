/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Ground
public import TopologyByExample.Forcing.StemForcing.OneStep
import TopologyByExample.Forcing.MeasuredQSet.Arith

/-!
# The one-step property for the systems of a ground model

We consider the systems of tests given by the points and the slaloms of the stages of a construction
in a ground model `M`. In every larger model with the same countable ordinals each forcing with
stems has the one-step property for all these systems.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomKept.Stem

open TransitiveModel PartitionTight PPointLimit RandomGuess MeasuredQSet MeasuredModel CreatureQSet

variable {M N : CTM.{u}} {ι r O J z δ st : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}
  {ℙ : ForcingPoset N.carrier} {St : ZFSet.{u} → ZFSet.{u} → Prop}

attribute [local irreducible] OneStepR

/-- **Forcings with stems have the one-step property for the systems of the ground model.** -/
theorem oneStepR_baseSystem (hB : IsBase M.carrier ι r U) (hMN : M.carrier ⊆ N.carrier)
    (h1 : aleph1In N.carrier = aleph1In M.carrier) (hδ : δ ∈ aleph1In M.carrier)
    (hS : Stemmed ℙ St) (hst : ∀ X t, ZFSet.pair X t ∈ st ↔ St X t)
    (hJ : MergesR (baseSystem M.carrier U δ) rates O J)
    (hz : ∀ {θ K : ZFSet.{u}}, Model N.carrier θ K → z ∈ K → ℙ.P ∈ K → ℙ.le ∈ K →
      (primSet ∈ K ∧ O ∈ K ∧ J ∈ K) ∧ st ∈ K) :
    OneStepR N (baseSystem M.carrier U δ) rates ℙ z := by
  have he : baseSystem M.carrier U δ = valueTests N.carrier (ptY (U δ)) (slalom (U δ)) δ := by
    rw [baseSystem, valueTests, valueTests, h1]
  have hI := hB.isIn hδ
  have hI' : (baseSystem M.carrier U δ).IsIn N.carrier := ⟨hMN hI.A, hMN hI.W, hMN hI.bad,
    hMN hI.B, hMN hI.U, hMN hI.hit, hMN hI.X, hMN hI.K⟩
  have hA := arithClosed_reals (V := M.carrier)
  have hU := ar_mem (hB.real δ hδ).1
  have hp : Ar (reals M.carrier) fun s : Str ↦ s = seg (ptY (U δ)) s.length := by
    have h (s : Str) : s = seg (ptY (U δ)) s.length ↔ ∀ i : ℕ, i < s.length →
        (s[i]? = some true → Nat.pair 0 i ∈ U δ) ∧ (Nat.pair 0 i ∈ U δ → s[i]? = some true) :=
      pre_iff.symm.trans (forall₂_congr fun i _ ↦ iff_def)
    simp only [h]
    arith hA [hU, Primrec₂.natPair]
  have hs : Ar (reals M.carrier) fun p : ℕ × ℕ ↦ p.2 ∈ slalom (U δ) p.1 := by
    simp only [slalom, slot, row, Set.mem_ofPred_eq]
    arith hA [hU, Primrec₂.natPair]
  rw [he] at hI' hJ ⊢
  exact oneStepR_stemmed hS hst hI' (hMN (pointCode_mem hA hp hs)) hJ hz

end TopologyByExample.Forcing.RandomKept.Stem
