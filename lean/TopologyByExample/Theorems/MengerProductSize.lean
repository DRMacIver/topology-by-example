/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerProduct
public import TopologyByExample.Spaces.MengerNonSigmaCompactRealSet
import TopologyByExample.Theorems.FreeSelection
import TopologyByExample.Theorems.LeafBundle006
import Mathlib.SetTheory.Cardinal.Free

/-!
# Sets and groups of size 𝔡 under Menger productivity

Under productivity, the Menger set of reals of size 𝔡 is ω-Menger.
Its Cantor space counterpart gives a Menger subgroup of the countable
power of the integers, by taking the image of a free topological group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Multiplicative

namespace TopologyByExample.CoverGames

open CardinalCharacteristics

universe u v

/-- An infinite ω-Menger space continuously injecting into an additive
topological group gives a Menger subgroup of the same size. -/
theorem exists_menger_subgroup {X : Type u} {E : Type v} [TopologicalSpace X] [Infinite X]
    [AddGroup E] [TopologicalSpace E] [IsTopologicalAddGroup E]
    (hx : Wins .omega .fin .sequence X) {i : X → E} (hi : Continuous i)
    (hinj : Function.Injective i) :
    ∃ G : AddSubgroup E, range i ⊆ G ∧ Cardinal.lift.{u} #G = Cardinal.lift.{v} #X ∧
      Wins .point .fin .sequence G := by
  let φ := FreeTopGroup.lift (ofAdd ∘ i)
  let f := toAdd ∘ φ
  have hf : Continuous f := continuous_toAdd.comp
    (FreeTopGroup.continuous_lift (continuous_ofAdd.comp hi))
  let G : AddSubgroup E :=
    { carrier := range f
      zero_mem' := ⟨1, by simp [f]⟩
      add_mem' := by
        rintro _ _ ⟨x, rfl⟩ ⟨y, rfl⟩
        exact ⟨x * y, by simp [f]⟩
      neg_mem' := by
        rintro _ ⟨x, rfl⟩
        exact ⟨x⁻¹, by simp [f]⟩ }
  have hs : range i ⊆ G := by
    rintro _ ⟨x, rfl⟩
    exact ⟨FreeTopGroup.ι x, by simp [f, φ]⟩
  have hg : Wins .point .fin .sequence (FreeTopGroup X) :=
    FreeTopGroup.selection_criteria.1 hx
  refine ⟨G, hs, ?_, SatX3.wins_of_surjective hf.rangeFactorization
    rangeFactorization_surjective hg⟩
  have hcard : #(FreeTopGroup X) = #X := by
    change #(FreeGroup X) = #X
    rw [mk_freeGroup, max_eq_left (aleph0_le_mk X)]
  refine le_antisymm ?_ ?_
  · change Cardinal.lift #(range f) ≤ _
    exact (mk_range_le_lift (f := f)).trans_eq (congrArg Cardinal.lift hcard)
  exact Cardinal.lift_mk_le_lift_mk_of_injective
    (show Function.Injective (fun x ↦ (⟨i x, hs (mem_range_self x)⟩ : G)) from
      fun _ _ h ↦ hinj (congrArg Subtype.val h))

/-- Under Menger productivity a set of reals of size 𝔡 can be ω-Menger
and fail the Hurewicz property. -/
theorem MengerProductive.exists_real_omega (hp : MengerProductive) :
    ∃ A : Set ℝ, #A = dominatingNumber ∧ Wins .omega .fin .sequence A ∧
      ¬SelectionPrinciples.Hurewicz A :=
  ⟨SatSEMengerSet.mengerSet, SatSEMengerSet.cardinal, hp.omega_iff.mpr SatSEMengerSet.menger,
    SatSEMengerSet.spec.2.2.2.1⟩

/-- Under Menger productivity there is a Menger subgroup of the countable
power of the integers of size 𝔡. -/
theorem MengerProductive.exists_int_subgroup (hp : MengerProductive) :
    ∃ G : AddSubgroup (ℕ → ℤ), #G = dominatingNumber ∧ Wins .point .fin .sequence G := by
  obtain ⟨A, ha, -, hm, -⟩ := ScaleSets.exists_cantor_menger_not_hurewicz_cardinal_d
  have : Infinite A := aleph0_le_mk_iff.mp (ha.symm ▸ aleph0_lt_dominatingNumber.le)
  let b (x : Bool) : ℤ := if x then 1 else 0
  have hb : Function.Injective b := by
    intro x y h
    cases x <;> cases y <;> simp_all only [b, Bool.false_eq_true, ↓reduceIte, zero_ne_one,
      one_ne_zero]
  let i (x : A) (n : ℕ) := b (x.val n)
  have hi : Continuous i := continuous_pi fun n ↦
    (continuous_of_discreteTopology (f := b)).comp ((continuous_apply n).comp continuous_subtypeVal)
  have hinj : Function.Injective i :=
    fun _ _ he ↦ Subtype.ext (funext fun n ↦ hb (congrFun he n))
  obtain ⟨G, -, hg, hG⟩ := exists_menger_subgroup
    (hp.omega_iff.mpr (SatSEMengerSet.wins_of_menger hm)) hi hinj
  exact ⟨G, (by simpa only [lift_id] using hg : #G = #A).trans ha, hG⟩

end TopologyByExample.CoverGames
