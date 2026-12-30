/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowPair

/-!
# Homeomorphism group properties of the two attachments

Once the pair of actions accounts for all symmetries, rigidity, finiteness,
countability, commutativity and torsion obey conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

private theorem left_injective (A : Design) (T : Type) [TopologicalSpace T] :
    Injective (fun f : S ≃ₜ S ↦ pairExtension A (f, Homeomorph.refl T)) :=
  fun _ _ h ↦ congrArg Prod.fst (injective_pairExtension A h)

private theorem right_injective (A : Design) (S : Type) [TopologicalSpace S] :
    Injective (fun g : T ≃ₜ T ↦ pairExtension A (Homeomorph.refl S, g)) :=
  fun _ _ h ↦ congrArg Prod.snd (injective_pairExtension A h)

private theorem pairExtension_refl (A : Design) :
    pairExtension A (Homeomorph.refl S, Homeomorph.refl T) = Homeomorph.refl _ := by
  ext x
  cases x <;> rfl

variable (H : Surjective (pairExtension (S := S) (T := T) A))

include H

/-- Rigidity of the two attachments is equivalent to rigidity of the whole. -/
theorem rigid_pair_iff : RigidSpace (Space A S T) ↔ RigidSpace S ∧ RigidSpace T := by
  constructor
  · intro h
    refine ⟨⟨fun f ↦ left_injective A T ?_⟩, ⟨fun g ↦ right_injective A S ?_⟩⟩
    · exact (h.out _).trans (pairExtension_refl A).symm
    · exact (h.out _).trans (pairExtension_refl A).symm
  · rintro ⟨hs, ht⟩
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨⟨f, g⟩, rfl⟩ := H e
    rw [hs.out f, ht.out g]
    exact pairExtension_refl A

/-- Finiteness of the homeomorphism group is a conjunction. -/
theorem finite_pair_iff : FiniteHomeomorphismGroup (Space A S T) ↔
    FiniteHomeomorphismGroup S ∧ FiniteHomeomorphismGroup T := by
  constructor
  · intro h
    have := h.out
    exact ⟨⟨Finite.of_injective _ (left_injective A T)⟩,
      ⟨Finite.of_injective _ (right_injective A S)⟩⟩
  · rintro ⟨hs, ht⟩
    have := hs.out
    have := ht.out
    exact ⟨Finite.of_surjective _ H⟩

/-- Countability of the homeomorphism group is a conjunction. -/
theorem countable_pair_iff : CountableHomeomorphismGroup (Space A S T) ↔
    CountableHomeomorphismGroup S ∧ CountableHomeomorphismGroup T := by
  constructor
  · intro h
    have := h.out
    exact ⟨⟨(left_injective A T).countable⟩, ⟨(right_injective A S).countable⟩⟩
  · rintro ⟨hs, ht⟩
    have := hs.out
    have := ht.out
    exact ⟨Countable.of_equiv _ (Equiv.ofBijective _ ⟨injective_pairExtension A, H⟩)⟩

/-- The two actions commute with one another, so it suffices to test
commutativity on each attachment. -/
theorem abelian_pair_iff : AbelianHomeomorphismGroup (Space A S T) ↔
    AbelianHomeomorphismGroup S ∧ AbelianHomeomorphismGroup T := by
  constructor
  · intro h
    have he (f g : (S ≃ₜ S) × (T ≃ₜ T)) :
        (f.1.trans g.1, f.2.trans g.2) = (g.1.trans f.1, g.2.trans f.2) := by
      apply injective_pairExtension A
      rw [← pairExtension_trans, ← pairExtension_trans, h.out]
    exact ⟨⟨fun f g ↦ congrArg Prod.fst
      (he (f, Homeomorph.refl _) (g, Homeomorph.refl _))⟩,
      ⟨fun f g ↦ congrArg Prod.snd
        (he (Homeomorph.refl _, f) (Homeomorph.refl _, g))⟩⟩
  · rintro ⟨hs, ht⟩
    refine ⟨fun e k ↦ ?_⟩
    obtain ⟨f, rfl⟩ := H e
    obtain ⟨g, rfl⟩ := H k
    rw [pairExtension_trans, pairExtension_trans, hs.out, ht.out]

/-- A common multiple of the periods on the two attachments is a period
of the extended action. -/
theorem torsion_pair_iff : TorsionHomeomorphismGroup (Space A S T) ↔
    TorsionHomeomorphismGroup S ∧ TorsionHomeomorphismGroup T := by
  have hl (f : (S ≃ₜ S) × (T ≃ₜ T)) :
      Semiconj (left : S → Space A S T) f.1 (pairExtension A f) := fun _ ↦ rfl
  have hr (f : (S ≃ₜ S) × (T ≃ₜ T)) :
      Semiconj (right : T → Space A S T) f.2 (pairExtension A f) := fun _ ↦ rfl
  constructor
  · intro h
    refine ⟨⟨fun f ↦ ?_⟩, ⟨fun g ↦ ?_⟩⟩
    · obtain ⟨n, hn, he⟩ := h.out (pairExtension A (f, Homeomorph.refl T))
      refine ⟨n, hn, funext fun s ↦ left.inj (A := A) (T := T) ?_⟩
      exact ((hl (f, Homeomorph.refl T)).iterate_right n s).trans
        (congrFun he (left s))
    · obtain ⟨n, hn, he⟩ := h.out (pairExtension A (Homeomorph.refl S, g))
      refine ⟨n, hn, funext fun t ↦ right.inj (A := A) (S := S) ?_⟩
      exact ((hr (Homeomorph.refl S, g)).iterate_right n t).trans
        (congrFun he (right t))
  · rintro ⟨hs, ht⟩
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨f, rfl⟩ := H e
    obtain ⟨m, hm, he⟩ := hs.out f.1
    obtain ⟨n, hn, hg⟩ := ht.out f.2
    refine ⟨m * n, Nat.mul_pos hm hn, funext fun x ↦ ?_⟩
    cases x with
    | left s =>
      rw [← (hl f).iterate_right (m * n) s, iterate_mul, he, iterate_id]
      rfl
    | right t =>
      rw [← (hr f).iterate_right (m * n) t, Nat.mul_comm, iterate_mul, hg, iterate_id]
      rfl
    | row r i => exact iterate_fixed (f := pairExtension A f) (x := row r i) rfl _
    | base b => exact iterate_fixed (f := pairExtension A f) (x := base b) rfl _

end TopologyByExample.CoreCube.Space
