/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Sites
public import TopologyByExample.Theorems.CoreCube.RowFixed

/-!
# Recovering base points from the fixed rows

The root of a row determines its site. Projecting a homeomorphism to the
base therefore gives a continuous map fixing the sites outside two
specialization cones. A base point which specializes to its image under
every such map is fixed by every homeomorphism of the larger space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CoreCube.Space

open CoreBase

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Every generalization of a base point already lies in the base. -/
theorem below_base {x : Space A S T} {b : A.B} (h : x ⤳ base b) :
    ∃ y, x = base y ∧ y ⤳ b := by
  cases x with
  | base y => exact ⟨y, rfl, base_specializes.mp h⟩
  | row r i =>
    obtain ⟨_, he, _⟩ := above_row h
    cases he
  | left s =>
    obtain ⟨_, he, _⟩ := above_left h
    cases he
  | right t =>
    obtain ⟨_, he, _⟩ := above_right h
    cases he

private theorem site_image_of_root_fixed (e : Space A S T ≃ₜ Space A S T) (d : A.D)
    (he : e (row (d, 0) (some 0)) = row (d, 0) (some 0)) :
    ∃ b : A.B, e (base d.val) = base b ∧ b ⤳ d.val := by
  apply strict_pred
  · have h : (base d.val : Space A S T) ⤳ row (d, 0) (some 0) := foot_specializes _
    rwa [← he, e.isEmbedding.isInducing.specializes_iff]
  · exact fun h ↦ by cases e.injective (h.trans he.symm)

variable [T0Space A.B]

/-- A point specializing to the projection of each image is fixed. -/
theorem base_fixed_of_specializes (x : A.B)
    (h : ∀ g : Space A S T ≃ₜ Space A S T, x ⤳ foot (g (base x)))
    (e : Space A S T ≃ₜ Space A S T) : e (base x) = base x := by
  have ht := (base_specializes.mpr (h e.symm)).map e.continuous
  rw [e.apply_symm_apply] at ht
  obtain ⟨y, he, hy⟩ := below_base ht
  have hu := h e
  rw [he] at hu
  exact he.trans (congrArg base (hy.antisymm hu).eq)

/-- The first row root identifies the site without any chain restriction. -/
theorem site_fixed_of_root_fixed (e : Space A S T ≃ₜ Space A S T) (d : A.D)
    (he : e (row (d, 0) (some 0)) = row (d, 0) (some 0)) : e (base d.val) = base d.val := by
  obtain ⟨b, hb, hbd⟩ := site_image_of_root_fixed e d he
  obtain ⟨c, hc, hcd⟩ := site_image_of_root_fixed e.symm d (e.symm_apply_eq.mpr he.symm)
  have hs : e.symm (base d.val) ⤳ base d.val :=
    hc.symm ▸ hcd.map continuous_base
  have ht := hs.map e.continuous
  rw [e.apply_symm_apply, hb] at ht
  exact hb.trans (congrArg base (hbd.antisymm (embedding_base.isInducing.specializes_iff.mp ht)).eq)

variable (hoff : ∀ b ∉ A.D, (∀ y, b ⤳ y → b = y) ∨ Rich b)

include hoff

/-- Apart from the two possible exceptional cones, all sites are fixed. -/
theorem site_fixed_away (e : Space A S T ≃ₜ Space A S T) (d : A.D)
    (hp : ¬(foot (e.symm (base A.p.val)) ⤳ d.val))
    (hq : ¬(foot (e.symm (base A.q.val)) ⤳ d.val)) :
    e (base d.val) = base d.val :=
  site_fixed_of_root_fixed e d (row_fixed_away hoff e (d, 0) hp hq (some 0))

/-- Fixity at a base point detected by the remaining marks. -/
theorem base_fixed_of_approximation (x : A.B)
    (h : ∀ (f : A.B → A.B), Continuous f → ∀ b c : A.B,
      (∀ d : A.D, ¬(b ⤳ d.val) → ¬(c ⤳ d.val) → f d.val = d.val) → x ⤳ f x)
    (e : Space A S T ≃ₜ Space A S T) : e (base x) = base x := by
  refine base_fixed_of_specializes x (fun g ↦ ?_) e
  refine h (fun z ↦ foot (g (base z)))
    (continuous_foot.comp (g.continuous.comp continuous_base))
    (foot (g.symm (base A.p.val))) (foot (g.symm (base A.q.val))) ?_
  intro d hp hq
  rw [site_fixed_away hoff g d hp hq]
  rfl

end TopologyByExample.CoreCube.Space
