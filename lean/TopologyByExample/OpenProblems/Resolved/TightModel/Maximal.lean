/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Maximal
public import TopologyByExample.OpenProblems.Resolved.TightModel.TupleWitness

/-!
# Maximal extension of a family with a finite character condition

Use an ordinal list of all candidates and add the prescribed family
to every test of finite character. Repetitions in the listing are
harmless.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel

namespace Centered

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y L U W T R I J H F f g a b x y z i j k m n p q r s t α β δ : ZFSet.{u}}

/-- A restriction specified on every finite subset of the family. -/
def Safe (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (P : ZFSet.{u} → Prop) (B : ZFSet.{u}) :=
  ∀ a ∈ b3FinSubsetsIn V X, a ⊆ B → P a

/-- Old elements together with those reached at selected indices. -/
def Added (B f J x : ZFSet.{u}) := x ∈ B ∨ ∃ i ∈ J, ZFSet.pair i x ∈ f

/-- A finite family uses only finitely many of the new indices. -/
theorem lift_finite (hi : I ∈ V) (hj : J ⊆ I)
    (ha : Set.Finite {x | x ∈ a}) (h : ∀ x ∈ a, Added B f J x) :
    ∃ F ∈ b3FinSubsetsIn V I, F ⊆ J ∧ ∀ x ∈ a, Added B f F x := by
  let S := {x | x ∈ a ∧ x ∉ B}
  have hs : S.Finite := ha.subset fun _ h ↦ h.1
  have : Finite S := hs.to_subtype
  choose g hg he using fun x : S ↦ (h x x.property.1).resolve_left x.property.2
  have ht : ZFSet.range g ⊆ J := by
    intro i h
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp h
    exact hg x
  refine ⟨_, (mem_finSubsetsIn_iff hi).mpr ⟨fun _ h ↦ hj (ht h), ?_⟩, ht, fun x hx ↦ ?_⟩
  · apply (Set.finite_univ.image g).subset
    intro i h
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp h
    exact ⟨x, Set.mem_univ _, rfl⟩
  by_cases hb : x ∈ B
  · exact .inl hb
  let y : S := ⟨x, hx, hb⟩
  exact .inr ⟨_, ZFSet.mem_range.mpr ⟨y, rfl⟩, he y⟩

/-- Maximal extension for a definable test on finite subsets of any set. -/
theorem extend (hx : X ∈ V) (hb : B ∈ V) (hsub : B ⊆ X) {P : ZFSet.{u} → Prop}
    (hd : Definable1 V P) (hs : Safe V X P B) :
    ∃ Y ∈ V, B ⊆ Y ∧ Y ⊆ X ∧ Safe V X P Y ∧ ∀ x ∈ X, Safe V X P (insert x Y) → x ∈ Y := by
  obtain ⟨I, hi, ho, f, hf, hF, hsur⟩ := TransitiveModel.choice hx
  have hfin := b3FinSubsetsIn_mem hx
  let Bad (F : ZFSet.{u}) := ∃ a ∈ b3FinSubsetsIn V X, (∀ x ∈ a, Added B f F x) ∧ ¬ P a
  let Z := ZFSet.sep Bad (b3FinSubsetsIn V I)
  have hz : Z ∈ V :=
    sep_mem_of_definable (by unfold Bad Added; zfdef [hd]) (b3FinSubsetsIn_mem hi)
  have ne : ∅ ∉ Z := by
    intro h
    obtain ⟨-, a, ha, hh, hn⟩ := ZFSet.mem_sep.mp h
    refine hn (hs a ha fun x h ↦ ?_)
    rcases hh _ h with h | ⟨i, h, -⟩
    · exact h
    exact (ZFSet.notMem_empty _ h).elim
  obtain ⟨J, hj, hji, hsafe, hmax⟩ := ENS.maximal_family hi ho hz
    (fun _ h ↦ ((mem_finSubsetsIn_iff hi).mp (ZFSet.mem_sep.mp h).1).2) ne
  let Y := ZFSet.sep (Added B f J) X
  have hy : Y ∈ V := sep_mem_of_definable (by unfold Added; zfdef) hx
  have hby : B ⊆ Y := fun _ h ↦ ZFSet.mem_sep.mpr ⟨hsub h, .inl h⟩
  refine ⟨Y, hy, hby, ZFSet.sep_subset, ?_, ?_⟩
  · intro a ha h
    obtain ⟨F, hF', hfj, hf'⟩ := lift_finite (B := B) (f := f) hi hji
      ((mem_finSubsetsIn_iff hx).mp ha).2 fun _ h' ↦ (ZFSet.mem_sep.mp (h h')).2
    exact of_not_not fun hn ↦ hsafe _ (ZFSet.mem_sep.mpr ⟨hF', _, ha, hf', hn⟩) hfj
  intro x hx' hgood
  obtain ⟨i, hi', he⟩ := hsur x hx'
  by_cases hh : i ∈ J
  · exact ZFSet.mem_sep.mpr ⟨hx', .inr ⟨_, hh, he⟩⟩
  obtain ⟨F, hF', _, hsub'⟩ := hmax i hi' hh
  obtain ⟨-, a, ha, h, hn⟩ := ZFSet.mem_sep.mp hF'
  exfalso
  refine hn (hgood a ha fun y hy ↦ ?_)
  rcases h y hy with h | ⟨j, hj, hje⟩
  · exact ZFSet.mem_insert_of_mem _ (hby h)
  rcases ZFSet.mem_insert_iff.mp (hsub' hj) with rfl | hj
  · exact ZFSet.mem_insert_iff.mpr (.inl ((isFunction_of_isFunc hF).2 _ _ _ hje he))
  exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
    ⟨((mem_finSubsetsIn_iff hx).mp ha).1 hy, .inr ⟨_, hj, hje⟩⟩)

end Centered

end TopologyByExample.Forcing.LevelSelection
