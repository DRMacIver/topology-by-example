/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Rotations

/-!
# Deforming a point to the section over its parameter

A correction vanishing on the rim pushes any chosen cell to the
rim without affecting restricted values. Follow the corrections by
rotations to reach the canonical section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.GateRigid

open Gate Function ContinuousMap
open scoped unitInterval NNReal

/-- Add a multiple of the defect of the square relation. -/
def adjust (k : ℂ) (m : Cell) : Cell := (m.1, m.2 + k * ((m.1 : ℂ) - m.2 ^ 2))

theorem adjust_rim (k : ℂ) (u : Circle) : adjust k (rim u) = rim u := by
  simp [adjust, rim]

theorem allowed_adjust {j : Index} {x : Parameters} {m : Cell}
    (h : Allowed j x m) (k : ℂ) : Allowed j x (adjust k m) := by
  rcases h with h | h
  · exact .inl h
  exact .inr (by simp [adjust, h])

/-- Adjust any specified cell onto the rim. -/
theorem exists_adjust (m : Cell) : ∃ (k : ℂ) (z : Circle), adjust k m = rim z := by
  by_cases hm : (m.1 : ℂ) = m.2 ^ 2
  · obtain ⟨z, hz⟩ := (mem_range_rim m).mpr hm
    exact ⟨0, z, hz ▸ adjust_rim 0 z⟩
  obtain ⟨t, ht⟩ := Circle.exp_surjective m.1
  let z := Circle.exp (t / 2)
  refine ⟨((z : ℂ) - m.2) / ((m.1 : ℂ) - m.2 ^ 2), z, Prod.ext ?_ ?_⟩
  · change m.1 = Circle.exp (t / 2) ^ 2
    rw [sq, ← Circle.exp_add, add_halves, ht]
  change m.2 + _ / _ * _ = (z : ℂ)
  rw [div_mul_cancel₀ _ (sub_ne_zero.mpr hm), add_sub_cancel]

/-- Simultaneous corrections of all cells. -/
def correct (k : Index → ℂ) (b : B) : B :=
  ⟨(projection b, fun j => adjust (k j) (coordinate j b)),
    fun j => allowed_adjust (b.property j) _⟩

theorem continuous_correct {Z : Type*} [TopologicalSpace Z] {k : Z → Index → ℂ} {b : Z → B}
    (hk : Continuous k) (hb : Continuous b) : Continuous fun z => correct (k z) (b z) := by
  apply isEmbedding_val.continuous_iff.mpr
  apply (projection.continuous.comp hb).prodMk
  apply continuous_pi
  intro j
  have h := (continuous_apply j).comp hk
  have c := (coordinate j).continuous.comp hb
  exact c.fst.prodMk (c.snd.add (h.mul ((continuous_subtypeVal.comp c.fst).sub (c.snd.pow 2))))

@[simp] theorem correct_zero (b : B) : correct 0 b = b := by
  apply Subtype.ext
  refine Prod.ext rfl (funext fun j => ?_)
  change adjust 0 (coordinate j b) = coordinate j b
  simp [adjust]

/-- The corrections act by maps homotopic to the identity. -/
theorem correct_homotopic (k : Index → ℂ) :
    (ContinuousMap.id B).Homotopic
      ⟨correct k, continuous_correct continuous_const continuous_id⟩ := by
  let p : Path (0 : Index → ℂ) k :=
    ⟨⟨fun t j => (t.val : ℂ) * k j, continuous_pi fun j =>
      (Complex.continuous_ofReal.comp continuous_subtypeVal).mul continuous_const⟩,
      by ext j; simp, by ext j; simp⟩
  refine ⟨⟨⟨fun x => correct (p x.1) x.2,
    continuous_correct (p.continuous.comp continuous_fst) continuous_snd⟩, ?_, ?_⟩⟩
  · intro b
    change correct (p 0) b = b
    rw [p.source, correct_zero]
  intro b
  change correct (p 1) b = correct k b
  rw [p.target]

/-- Every point can be moved to the canonical section by an endomorphism
homotopic to the identity. The map may depend on the point. -/
theorem to_section (b : B) :
    ∃ f : C(B, B), (ContinuousMap.id B).Homotopic f ∧ f b = sectionMap (projection b) := by
  choose k z hz using fun j => exists_adjust (coordinate j b)
  refine ⟨_, (rotations_homotopic z⁻¹).comp (correct_homotopic k), ?_⟩
  apply Subtype.ext
  refine Prod.ext rfl (funext fun j => ?_)
  change rotate (z j)⁻¹ (adjust (k j) (coordinate j b)) = rim 1
  rw [hz]
  have h (u : Circle) : rotate u⁻¹ (rim u) = rim 1 := by
    simp [rotate, rim, inv_pow, Circle.coe_ne_zero]
  exact h _

end TopologyByExample.GateRigid
