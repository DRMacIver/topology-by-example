/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Code
public import TopologyByExample.Forcing.ThinSets.Rows

/-!
# The formula asking for an uncountable thin set

Only the conclusion goes into the formula used for choosing a forcing order.
The relation is reflexive on its index set, so that the latter is recovered
from the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel CompactPoints PureDelta0

/-- The model contains an uncountable thin set of diagonal vertices. -/
def Witness (T : Set ZFSet.{u}) (w p _q R : ZFSet.{u}) : Prop :=
  ∃ X ∈ T, (∀ i ∈ X, ZFSet.pair i i ∈ R) ∧ (∀ i ∈ p, ZFSet.pair i i ∈ R → i ∈ X) ∧
    ∃ b ∈ T, b ⊆ X ∧ ¬ HasInjectionIn T b w ∧ ∀ i ∈ X,
      ∃ t ∈ T, (t ⊆ X ∧ ∃ n ∈ w, HasInjectionIn T t n) ∧ ∀ x ∈ b, ZFSet.pair i x ∈ R → x ∈ t

/-- The formula used by the choice of an iterand. -/
theorem pure_codedWitness :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ CodedF Witness T (ρ 0) := by
  apply pure_codedF
  unfold Witness
  exact .ex ((ball 0 (pair_mem 0 0 2)).toPureFormula.and
    ((ball 5 ((pair_mem 0 0 2).imp (mem 0 1))).toPureFormula.and
      (.ex ((subset 0 1).toPureFormula.and ((PureFormula.hasInjectionIn 0 3).not.and
        (.ball 1 (.ex ((PureFormula.finitePart 0 3 5).and
          (ball 2 ((pair_mem 2 0 5).imp (mem 0 1))).toPureFormula))))))))

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X R C p q : ZFSet.{u}}

theorem witness_iff (hX : X ∈ W) (hXp : X ⊆ p) (hR : R ⊆ ZFSet.prod X X)
    (hd : ∀ i ∈ X, ZFSet.pair i i ∈ R) :
    Witness W ZFSet.omega p q R ↔ HasThinSet W X R := by
  constructor
  · rintro ⟨Y, -, hY, h, b, hb, hbs, hc, ht⟩
    obtain rfl : X = Y := ZFSet.ext fun i ↦
      ⟨fun hi ↦ h i (hXp hi) (hd i hi), fun hi ↦ (ZFSet.pair_mem_prod.mp (hR (hY i hi))).1⟩
    refine ⟨_, (mem_powersetIn hX).mpr ⟨hb, hbs⟩, hc, fun i hi ↦ ?_⟩
    obtain ⟨t, ht, ⟨hs, hf⟩, h⟩ := ht i hi
    exact ⟨_, (mem_finSubsetsIn hX).mpr ⟨ht, hs,
      (isFiniteIn_iff_exists_hasInjectionIn_omega ht).mpr hf⟩, h⟩
  · rintro ⟨b, hb, hc, ht⟩
    obtain ⟨hb, hs⟩ := (mem_powersetIn hX).mp hb
    refine ⟨_, hX, hd, fun _ _ hi ↦ (ZFSet.pair_mem_prod.mp (hR hi)).1, b, hb, hs, hc,
      fun i hi ↦ ?_⟩
    obtain ⟨t, ht, h⟩ := ht i hi
    obtain ⟨ht, hs, hf⟩ := (mem_finSubsetsIn hX).mp ht
    exact ⟨t, ht, ⟨hs, (isFiniteIn_iff_exists_hasInjectionIn_omega ht).mp hf⟩, h⟩

theorem codedWitness_iff (hVW : V ⊆ W) (hC : C ∈ V) (hX : X ∈ V) (hs : X ⊆ realsIn V)
    (he : relOf (realsIn V) C = R) (hR : R ⊆ ZFSet.prod X X)
    (hd : ∀ i ∈ X, ZFSet.pair i i ∈ R) :
    CodedF Witness W (ZFSet.pair (ZFSet.pair (aleph1In V) (realsIn V)) C) ↔
      HasThinSet W X R := by
  rw [codedF_iff hVW hC, he]
  exact witness_iff (hVW hX) hs hR hd

end TopologyByExample.Forcing.ThinSets
