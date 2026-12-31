/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Relative
public import TopologyByExample.Spaces.MarkedTriangle.Group

/-!
# All abelian characters come from the marked stabilizer

The second group is perfect. To test membership in the derived
group of the fibre product one can therefore cancel the second
projection by a commutator product. The remaining condition on
the first projection is exactly the relative commutator test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Function Subgroup
open scoped commutatorElement

namespace TopologyByExample.TriangleGroups.Marked

theorem derived_fst : (commutator Gamma).map fst = commutator H :=
  map_commutator_of_surjective fst_onto

theorem derived_snd : (commutator Gamma).map snd = ⊤ := by
  rw [map_commutator_of_surjective snd_onto, Group.IsPerfect.commutator_eq_top]

theorem derived_ker {x : Gamma} (hx : x ∈ snd.ker) (hf : fst x ∈ commutator H) :
    x ∈ commutator Gamma := by
  have h : fst x ∈ markedLabels.ker := by
    rw [MonoidHom.mem_ker, fibre.agree x, MonoidHom.mem_ker.mp hx, map_one]
  have he : ⁅(⊤ : Subgroup Gamma), snd.ker⁆.map fst =
      ⁅(⊤ : Subgroup H), markedLabels.ker⁆ := by
    rw [map_commutator, Subgroup.map_top, MonoidHom.range_eq_top_of_surjective fst fst_onto,
      show snd.ker.map fst = markedLabels.ker from fibre.left_map_ker]
  obtain ⟨y, hy, hxy⟩ := (show fst x ∈ ⁅(⊤ : Subgroup Gamma), snd.ker⁆.map fst by
    rw [he]
    exact relative ⟨hf, h⟩)
  have hy' : y ∈ snd.ker := commutator_le_right _ _ hy
  have heq : y = x := fibre.ext hxy
    ((MonoidHom.mem_ker.mp hy').trans (MonoidHom.mem_ker.mp hx).symm)
  rw [← heq]
  exact commutator_mono le_rfl le_top hy

theorem ker_fst : fst.ker ≤ commutator Gamma := by
  intro x hx
  obtain ⟨y, hy, he⟩ := (show snd x ∈ (commutator Gamma).map snd by
    rw [derived_snd]; exact mem_top _)
  have hh : fst y ∈ commutator H := by
    rw [← derived_fst]
    exact ⟨_, hy, rfl⟩
  have h : x * y⁻¹ ∈ snd.ker := MonoidHom.mem_ker.mpr (by rw [map_mul, map_inv, he, mul_inv_cancel])
  have h' : fst (x * y⁻¹) ∈ commutator H := by
    rw [map_mul, map_inv, MonoidHom.mem_ker.mp hx, one_mul]
    exact inv_mem hh
  simpa only [inv_mul_cancel_right] using mul_mem (derived_ker h h') hy

theorem factor {A : Type*} [CommGroup A] (f : Gamma →* A) :
    ∃ g : H →* A, ∀ x, f x = g (fst x) :=
  ⟨fst.liftOfSurjective fst_onto
    ⟨f, ker_fst.trans (Group.Abelianization.commutator_le_ker f)⟩, fun x ↦ by simp⟩

theorem lift_gamma {A B : Type*} [CommGroup A] [CommGroup B] (f : Gamma →* A)
    (p : B →* A) (hp : Surjective p) : ∃ g : Gamma →* B, ∀ x, p (g x) = f x := by
  obtain ⟨u, hu⟩ := factor f
  obtain ⟨v, hv⟩ := lift_character u p hp
  exact ⟨v.comp fst, fun x ↦ (hv _).trans (hu x).symm⟩

theorem gamma_character : ∃ f : Gamma →* Multiplicative ℤ, ∃ x, f x = Multiplicative.ofAdd 1 := by
  obtain ⟨f, y, he⟩ := character
  obtain ⟨x, rfl⟩ := fst_onto y
  exact ⟨f.comp fst, x, he⟩

end TopologyByExample.TriangleGroups.Marked
