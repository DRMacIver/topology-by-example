/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetAlgebra

/-!
# Least fixed points of monotone first-order rules

Take the intersection of all internal sets closed under the rule.
The proof works for new inductive definitions in a membership model
without recursion on its underlying relation. All approximations live
in a single power set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

/-- The least subset of U closed under a monotone rule is a fixed point. -/
theorem least_fixed_point (U : M.Domain) (P : M.Domain → M.Domain → Prop)
    (mono : ∀ R S, R ⊆ U → S ⊆ U → R ⊆ S → ∀ x ∈ U, P R x → P S x)
    (hd : M.RelDef P := by set_definable) :
    ∃ R, R ⊆ U ∧ (∀ x ∈ U, x ∈ R ↔ P R x) ∧
      ∀ S, S ⊆ U → (∀ x ∈ U, P S x → x ∈ S) → R ⊆ S := by
  obtain ⟨g, hg⟩ := hd.code (M.power U) U
  let R := M.cut U fun x =>
    ∀ S, S ⊆ U → (∀ y ∈ U, M.Edge g S y → y ∈ S) → x ∈ S
  have e (x) : x ∈ R ↔ x ∈ U ∧ ∀ S, S ⊆ U → (∀ y ∈ U, P S y → y ∈ S) → x ∈ S := by
    refine mem_cut.trans (and_congr_right fun _ => ?_)
    apply forall_congr'
    intro S
    constructor
    · intro h hs k
      exact h hs fun y hy he => k _ hy (hg.at_pair.mp he).2.2
    · intro h hs k
      exact h hs fun y hy he => k _ hy (hg.at_pair.mpr ⟨mem_power.mpr hs, hy, he⟩)
  have sub : R ⊆ U := fun _ hx => ((e _).mp hx).1
  have least : ∀ S, S ⊆ U → (∀ y ∈ U, P S y → y ∈ S) → R ⊆ S :=
    fun S hs k x hx => ((e x).mp hx).2 _ hs k
  have closed : ∀ x ∈ U, P R x → x ∈ R := by
    intro x hx h
    refine (e x).mpr ⟨hx, fun S hs k => ?_⟩
    exact k _ hx (mono R S sub hs (least S hs k) x hx h)
  let D := M.cut U (P R) (hd.left R)
  have hd' : D ⊆ U := fun _ hx => (mem_cut.mp hx).1
  have smaller : D ⊆ R := fun _ hx => closed _ (mem_cut.mp hx).1 (mem_cut.mp hx).2
  have le : R ⊆ D := least D hd' fun x hx h =>
    mem_cut.mpr ⟨hx, mono D R hd' sub smaller x hx h⟩
  exact ⟨R, sub, fun x hx => ⟨fun h => (mem_cut.mp (le x h)).2, closed x hx⟩, least⟩

/-- The corresponding fixed point equation for a binary relation. -/
theorem relation_fixed_point (A B : M.Domain) (P : M.Domain → M.Domain → M.Domain → Prop)
    (mono : ∀ R S, R ⊆ S → ∀ i ∈ A, ∀ x ∈ B, P R i x → P S i x)
    (hd : M.RelDef (fun R p => ∃ i ∈ A, ∃ x ∈ B, M.Ordered i x p ∧ P R i x) :=
      by set_definable) :
    ∃ R, ∀ i ∈ A, ∀ x ∈ B, M.Edge R i x ↔ P R i x := by
  obtain ⟨R, _, e, _⟩ := least_fixed_point (M.product A B)
    (fun R p => ∃ i ∈ A, ∃ x ∈ B, M.Ordered i x p ∧ P R i x) (by
      rintro Q S _ _ h _ _ ⟨i, hi, x, hx, he, k⟩
      exact ⟨i, hi, x, hx, he, mono Q S h i hi x hx k⟩) hd
  refine ⟨R, fun i hi x hx => edge_iff.trans
    ((e _ (pair_mem_product.mpr ⟨hi, hx⟩)).trans ?_)⟩
  constructor
  · rintro ⟨j, _, y, _, he, k⟩
    obtain ⟨rfl, rfl⟩ := pair_injective (ordered_iff.mp he)
    exact k
  · exact fun h => ⟨i, hi, x, hx, ordered_iff.mpr rfl, h⟩

end TopologyByExample.Forcing.MembershipModel
