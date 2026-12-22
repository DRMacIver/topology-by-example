/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Ground
public import TopologyByExample.Forcing.RandomKept.OneStep
import TopologyByExample.Forcing.Internal.HTheta

/-!
# The one-step property of Laver forcing for the systems of a ground model

We consider the systems of tests given by the points and the slaloms of the stages of a construction
in a ground model `M`. In every larger model with the same countable ordinals Laver forcing has the
one-step property for all these systems. The only parameter from the ground model is one set, which
depends neither on the system nor on the larger model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight PPointLimit RandomGuess MeasuredQSet MeasuredModel Encodable
open CreatureQSet

variable {M : CTM.{u}} {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-- The point and the slalom of a code are given by a set of natural numbers. -/
theorem pointCode_mem {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {A : Set ℕ} (hA : A ∈ 𝒩) :
    pointCode (ptY A) (slalom A) ∈ 𝒩 := by
  have hAr : Ar 𝒩 fun n : ℕ ↦ n ∈ A := by
    simp only [Ar, decode_nat, Option.some.injEq, exists_eq_left']
    exact hA
  have hp : Ar 𝒩 fun s : Str ↦ ∀ i : ℕ, i < s.length →
      (s[i]? = some true → Nat.pair 0 i ∈ A) ∧ (Nat.pair 0 i ∈ A → s[i]? = some true) := by
    arith h𝒩 [hAr, Primrec₂.natPair]
  obtain ⟨Q, hQ, h1⟩ : ∃ Q : Str → Prop, Ar 𝒩 Q ∧ ∀ s : Str, s = seg (ptY A) s.length ↔ Q s :=
    ⟨_, hp, fun s ↦ pre_iff.symm.trans (forall₂_congr fun i _ ↦ iff_def)⟩
  have hS : Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ slalom A p.1 := by
    simp only [slalom, slot, row, Set.mem_ofPred_eq]
    arith h𝒩 [hAr, Primrec₂.natPair]
  obtain ⟨Q', hQ', h2⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ q v, v ∈ slalom A q ↔ Q (q, v) :=
    ⟨_, hS, fun _ _ ↦ Iff.rfl⟩
  have h3 : Ar 𝒩 fun c : ℕ ↦ (∃ s : Str, Q s ∧ encode (0, encode s) = c) ∨
      ∃ q v : ℕ, Q' (q, v) ∧ encode (1, encode (q, v)) = c := by arith h𝒩 [hQ, hQ']
  have h4 : Ar 𝒩 fun c : ℕ ↦ c ∈ pointCode (ptY A) (slalom A) := by
    refine h3.of_iff fun c ↦ or_congr ⟨?_, ?_⟩ ?_
    · rintro ⟨s, hs, h⟩
      exact ⟨s.length, by rwa [← (h1 s).mpr hs]⟩
    · exact fun ⟨l, h⟩ ↦ ⟨_, (h1 _).mp (by simp), h⟩
    · simp only [h2]
  simp only [Ar, decode_nat, Option.some.injEq, exists_eq_left'] at h4
  exact h4

/-- **Laver forcing over larger models has the one-step property for all systems of the ground
model**, with one parameter from the ground model. -/
theorem exists_oneStepR_laver_base (hB : IsBase M.carrier ι r U) : ∃ z₀ ∈ M.carrier,
    ∀ N : CTM.{u}, M.carrier ⊆ N.carrier → aleph1In N.carrier = aleph1In M.carrier →
      ∀ δ ∈ aleph1In M.carrier, ∀ l, IsRegularCardinalIn N.carrier l →
        powersetIn N.carrier (powersetIn N.carrier (laverPoset N.carrier).P) ∈
          heredCardLtIn N.carrier l →
        OneStepR N (baseSystem M.carrier U δ) MeasuredQSet.rates (laverPoset N.carrier)
          (ZFSet.pair z₀ (heredCardLtIn N.carrier l)) := by
  obtain ⟨O, hO, J, hJ, hOJ⟩ := exists_mergesR M.carrier
  refine ⟨ZFSet.pair primSet (ZFSet.pair O J), pair_mem primSet_mem (pair_mem hO hJ),
    fun N hMN h1 δ hδ l _ _ ↦ ?_⟩
  have he : baseSystem M.carrier U δ = valueTests N.carrier (ptY (U δ)) (slalom (U δ)) δ := by
    rw [baseSystem, valueTests, valueTests, h1]
  have hI := hB.isIn hδ
  have hI' : (baseSystem M.carrier U δ).IsIn N.carrier := ⟨hMN hI.A, hMN hI.W, hMN hI.bad,
    hMN hI.B, hMN hI.U, hMN hI.hit, hMN hI.X, hMN hI.K⟩
  have hU := pointCode_mem arithClosed_reals (hB.real δ hδ).1
  have hJ' : MergesR (baseSystem M.carrier U δ) rates O J := hOJ _ _ _
  rw [he] at hI' hJ' ⊢
  refine @oneStepR_laver N O J _ δ _ _ hI' (hMN hU) hJ' fun {θ K} hm hz ↦ ?_
  have hp {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ K) : x ∈ K ∧ y ∈ K :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  obtain ⟨h2, h3⟩ := hp (hp hz).1
  exact ⟨h2, hp h3⟩

end TopologyByExample.Forcing.RandomKept
