/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Local.Puncture
import Mathlib.Analysis.Convex.Basic
import Mathlib.Tactic.TypeStar

/-!
# Local links from radial coordinates

On a small punctured ball, the radial projection is a homotopy equivalence with a section
at half the radius. This works for any topology in which the radial sublevels are a
neighborhood basis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open ContinuousMap Filter Topology unitInterval

namespace IsLocalLink

variable {X L : Type*} [TopologicalSpace X] [TopologicalSpace L] {x : X}

/-- Radial coordinates on the punctured open unit ball exhibit its directions as a local link.
The conditions on the radius include the neighborhood basis condition at the center. -/
theorem of_radial (r : X → ℝ) (hr : Continuous r) (hzero : r x = 0)
    (hpos : ∀ y, y ≠ x → 0 < r y)
    (hbase : ∀ O ∈ 𝓝 x, ∃ ε > (0 : ℝ), {y | r y < ε} ⊆ O)
    (d : C(Puncture x {y | r y < 1}, L)) (ray : C(I × L, X))
    (hrad : ∀ t b, r (ray (t, b)) = t.val)
    (hdir : ∀ z t b, z.val = ray (t, b) → d z = b)
    (hinv : ∀ z, ray (⟨r z.val, (hpos _ z.property.2).le, le_of_lt z.property.1⟩, d z) = z.val) :
    IsLocalLink x L := by
  have hmem (δ : ℝ) (hδ : 0 < δ) : {y | r y < δ} ∈ 𝓝 x :=
    (isOpen_lt hr continuous_const).mem_nhds (show r x < δ by rwa [hzero])
  refine ⟨_, hmem 1 one_pos, d, fun O hO ↦ ?_⟩
  obtain ⟨δ, hδ, hsub⟩ := hbase O hO
  let ε := min δ 1
  have hε : 0 < ε := lt_min hδ one_pos
  let V := {y | r y < ε}
  have inc : V ⊆ {y | r y < 1} :=
    fun y hy ↦ lt_of_lt_of_le (show r y < ε from hy) (min_le_right δ 1)
  refine ⟨V, hmem ε hε, inc,
    fun y hy ↦ hsub (lt_of_lt_of_le (show r y < ε from hy) (min_le_left δ 1)), ?_⟩
  let f := d.comp (punctureIncl x inc)
  let J := Set.Ioo (0 : ℝ) ε
  let j : J := ⟨ε / 2, half_pos hε, half_lt_self hε⟩
  let i : J → I := fun t ↦ ⟨t.val, t.property.1.le, t.property.2.le.trans (min_le_right _ _)⟩
  have hi : Continuous i := continuous_subtypeVal.subtype_mk _
  let lift : C(J × L, Puncture x V) :=
    ⟨fun p ↦ ⟨ray (i p.1, p.2), by
      change r (ray _) < ε
      rw [hrad]
      exact p.1.property.2, by
      intro h
      have ht := hrad (i p.1) p.2
      rw [h, hzero] at ht
      exact p.1.property.1.ne ht⟩,
      (ray.continuous.comp ((hi.comp continuous_fst).prodMk continuous_snd)).subtype_mk _⟩
  let g : C(L, Puncture x V) :=
    ⟨fun b ↦ lift (j, b), lift.continuous.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨⟨f, g, ?_, ?_⟩, rfl⟩
  · let path : I × Puncture x V → J := fun p ↦
      ⟨(1 - p.1.val) * j.val + p.1.val * r p.2.val,
        convex_Ioo (𝕜 := ℝ) 0 ε j.property ⟨hpos _ p.2.property.2, p.2.property.1⟩
          (sub_nonneg.mpr p.1.property.2) p.1.property.1 (sub_add_cancel _ _)⟩
    have hp : Continuous path := by
      have ht : Continuous fun p : I × Puncture x V ↦ p.1.val :=
        continuous_subtypeVal.comp continuous_fst
      exact (((continuous_const.sub ht).mul continuous_const).add
        (ht.mul (hr.comp (continuous_subtypeVal.comp continuous_snd)))).subtype_mk _
    refine ⟨⟨⟨fun p ↦ lift (path p, f p.2),
      lift.continuous.comp (hp.prodMk (f.continuous.comp continuous_snd))⟩, ?_, ?_⟩⟩
    · intro z
      have hz : path (0, z) = j := Subtype.ext (by simp [path])
      change lift (path (0, z), f z) = lift (j, f z)
      rw [hz]
    · intro z
      have hz : i (path (1, z)) =
          (⟨r z.val, (hpos _ z.property.2).le, le_of_lt (inc z.property.1)⟩ : I) :=
        Subtype.ext (by simp [i, path])
      apply Subtype.ext
      change ray (i (path (1, z)), f z) = z.val
      rw [hz]
      exact hinv (punctureIncl x inc z)
  · have heq : f.comp g = ContinuousMap.id L := by
      ext b
      exact hdir (punctureIncl x inc (g b)) (i j) b rfl
    rw [heq]

end IsLocalLink

end TopologyByExample.PL
