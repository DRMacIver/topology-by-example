/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Tactic.Group

/-!
# Constructing a Mal'tsev operation on a coset space

A map transforming under independent translations by the product of
the two multipliers need not have a unit. Given also an inversion of
the action, first make a ternary map and correct it by invariant factors
on the right. Normality of the subgroup is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  (D : Subgroup G)

/-- The quotient map identifying points related by left translation by D. -/
def project (x : G) : G ⧸ D := QuotientGroup.mk x⁻¹

theorem openQuotient_project : IsOpenQuotientMap (project D) :=
  QuotientGroup.isOpenQuotientMap_mk.comp (Homeomorph.inv G).isOpenQuotientMap

omit [TopologicalSpace G] [IsTopologicalGroup G] in
theorem project_eq {x y : G} :
    project D x = project D y ↔ ∃ a ∈ D, x = a * y := by
  unfold project
  rw [QuotientGroup.eq, inv_inv]
  constructor
  · exact fun h ↦ ⟨_, h, (inv_mul_cancel_right _ _).symm⟩
  · rintro ⟨a, ha, rfl⟩
    rwa [mul_inv_cancel_right]

private theorem descend_ternary {T : G → G → G → G}
    (hc : Continuous fun p : G × G × G ↦ T p.1 p.2.1 p.2.2)
    (h₁ : ∀ x y, T x y y = x) (h₂ : ∀ x y, T x x y = y)
    (ht : ∀ a ∈ D, ∀ b ∈ D, ∀ c ∈ D, ∀ x y z,
      T (a * x) (b * y) (c * z) = a * b⁻¹ * c * T x y z) :
    ∃ m : G ⧸ D → G ⧸ D → G ⧸ D → G ⧸ D, (∀ x y, m x y y = x) ∧
      (∀ x y, m x x y = y) ∧
      Continuous fun p : (G ⧸ D) × (G ⧸ D) × (G ⧸ D) ↦ m p.1 p.2.1 p.2.2 := by
  have h := openQuotient_project D
  choose s hs using h.surjective
  have e (x : G) : ∃ a ∈ D, s (project D x) = a * x := (project_eq D).mp (hs _)
  let m := fun x y z ↦ project D (T (s x) (s y) (s z))
  refine ⟨m, fun x y ↦ ?_, fun x y ↦ ?_, ?_⟩
  · unfold m
    rw [h₁, hs]
  · unfold m
    rw [h₂, hs]
  · apply (h.prodMap (h.prodMap h)).continuous_comp_iff.mp
    apply (h.continuous.comp hc).congr
    rintro ⟨x, y, z⟩
    change project D (T x y z) = project D (T (s (project D x)) (s (project D y))
      (s (project D z)))
    obtain ⟨a, ha, ea⟩ := e x
    obtain ⟨b, hb, eb⟩ := e y
    obtain ⟨c, hc, ec⟩ := e z
    rw [ea, eb, ec, ht _ ha _ hb _ hc]
    exact ((project_eq D).mpr ⟨_, D.mul_mem (D.mul_mem ha (D.inv_mem hb)) hc, rfl⟩).symm

/-- A two-variable equivariant pairing suffices for a Mal'tsev operation
if inversion on the subgroup is realized by a continuous map of the group. -/
theorem maltsev_cosets {F : G → G → G} (hf : Continuous (uncurry F))
    (he : ∀ a ∈ D, ∀ b ∈ D, ∀ x y, F (a * x) (b * y) = a * b * F x y)
    {J : G → G} (hj : Continuous J)
    (hi : ∀ b ∈ D, ∀ x, J (b * x) = b⁻¹ * J x) :
    ∃ m : G ⧸ D → G ⧸ D → G ⧸ D → G ⧸ D, (∀ x y, m x y y = x) ∧
      (∀ x y, m x x y = y) ∧
      Continuous fun p : (G ⧸ D) × (G ⧸ D) × (G ⧸ D) ↦ m p.1 p.2.1 p.2.2 := by
  let B := fun x y z ↦ F (F x (J y)) z
  let R := fun x y ↦ (B x y y)⁻¹ * x
  let S := fun y z ↦ (B y y z)⁻¹ * z
  let T := fun x y z ↦ B x y z * R x y * (R y y)⁻¹ * S y z
  have h (a : G) (ha : a ∈ D) (b : G) (hb : b ∈ D) (c : G) (hc : c ∈ D)
      (x y z : G) : B (a * x) (b * y) (c * z) = a * b⁻¹ * c * B x y z := by
    unfold B
    rw [hi b hb, he _ ha _ (D.inv_mem hb), he _ (D.mul_mem ha (D.inv_mem hb)) _ hc]
  have cr {Y : Type} [TopologicalSpace Y] {x y z : Y → G}
      (hx : Continuous x) (hy : Continuous y) (hz : Continuous z) :
      Continuous fun w ↦ B (x w) (y w) (z w) :=
    hf.comp ((hf.comp (hx.prodMk (hj.comp hy))).prodMk hz)
  apply descend_ternary D (T := T)
  · have hx := @continuous_fst G (G × G) _ _
    have hy : Continuous (fun p : G × G × G ↦ p.2.1) := continuous_snd.fst
    have hz : Continuous (fun p : G × G × G ↦ p.2.2) := continuous_snd.snd
    exact (((cr hx hy hz).mul ((cr hx hy hy).inv.mul hx)).mul
      ((cr hy hy hy).inv.mul hy).inv).mul ((cr hy hy hz).inv.mul hz)
  · intro x y
    unfold T R S
    group
  · intro x y
    unfold T R S
    group
  · intro a ha b hb c hc x y z
    unfold T R S
    rw [h _ ha _ hb _ hc, h _ ha _ hb _ hb, h _ hb _ hb _ hb, h _ hb _ hb _ hc]
    group

end TopologyByExample.MaltsevCompact
