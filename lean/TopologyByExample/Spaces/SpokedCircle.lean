/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpokedCircleExcursions
public import TopologyByExample.Theorems.CantorFanImages
public import Mathlib.Topology.Covering.AddCircle
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Metrizable.Urysohn

/-!
# A circle with a countable family of attached arcs

At each rational height between a quarter and three quarters, attach
an arc to the origin of the circle. Its angular projection first rises
to the prescribed height, then falls by a full turn and returns to
zero. Separate the arcs by a coordinate for each rational number. The
unmarked paths on the circle supply all limiting paths, giving a compact
covering family and a continuous surjection from the Cantor fan.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.SpokedCircle

/-- The circle with its angular coordinate measured in turns. -/
abbrev A := AddCircle (1 : ℝ)

/-- Each rational coordinate can only be marked at its own height. -/
def indices : Set (heights × (ℚ → Bool)) :=
  {d | ∀ q : ℚ, d.2 q = false ∨ d.1.val = q}

/-- A path index records the height and any mark. -/
abbrev Index := ↥indices

/-- Labels of the attached arcs. -/
abbrev Label := {q : ℚ // (q : ℝ) ∈ heights}

/-- The path with a given height on the circle itself. -/
def unmarked (r : heights) : Index := ⟨(r, fun _ ↦ false), fun _ ↦ Or.inl rfl⟩

/-- The index of an attached arc. -/
def marked (q : Label) : Index :=
  ⟨(⟨q.val, q.property⟩, fun p ↦ decide (q.val = p)), by
    intro p
    by_cases h : q.val = p
    · exact Or.inr (congrArg Rat.cast h)
    exact Or.inl (decide_eq_false h)⟩

/-- An index is either unmarked or has a single rational mark. -/
theorem index_cases (d : Index) : (∃ r, d = unmarked r) ∨ ∃ q, d = marked q := by
  by_cases h : ∀ q, d.val.2 q = false
  · exact Or.inl ⟨d.val.1, Subtype.ext (Prod.ext rfl (funext h))⟩
  push Not at h
  obtain ⟨q, hq⟩ := h
  have hr := (d.property q).resolve_left hq
  have hm : (q : ℝ) ∈ heights := hr ▸ d.val.1.property
  refine Or.inr ⟨⟨q, hm⟩, Subtype.ext (Prod.ext (Subtype.ext hr) (funext fun p ↦ ?_))⟩
  change d.val.2 p = decide (q = p)
  by_cases hp : q = p
  · subst p
    simp [hq]
  rw [decide_eq_false hp]
  exact (d.property p).resolve_right (fun he ↦ hp (Rat.cast_injective (hr.symm.trans he)))

/-- The index space is closed in the product of an interval and a Cantor space. -/
theorem compact_index : CompactSpace Index := by
  apply isCompact_iff_compactSpace.mp
  apply IsClosed.isCompact
  simp only [indices, Set.ofPred_forall]
  refine isClosed_iInter fun q ↦ ?_
  exact (isClosed_eq ((continuous_apply q).comp continuous_snd) continuous_const).union
    (isClosed_eq (continuous_subtypeVal.comp continuous_fst) continuous_const)

/-- Trace the angular path and record its parameter in the marked coordinate. -/
def point (p : Index × I) : A × (ℚ → I) :=
  ((angle p.1.val.1 p.2 : A), fun q ↦ if p.1.val.2 q then p.2 else 0)

/-- Joint continuity of the covering family. -/
theorem continuous_point : Continuous point := by
  refine Continuous.prodMk ?_ (continuous_pi fun q ↦ ?_)
  · exact (AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_angle.comp
      ((continuous_fst.comp (continuous_subtypeVal.comp continuous_fst)).prodMk continuous_snd))
  · have hb : Continuous (fun p : Index × I ↦ p.1.val.2 q) :=
      (continuous_apply q).comp (continuous_snd.comp
        (continuous_subtypeVal.comp continuous_fst))
    have h : Continuous (fun b : Bool ↦ if b then (1 : I) else 0) :=
      continuous_of_discreteTopology
    convert (h.comp hb).mul continuous_snd using 1
    funext p
    change (if p.1.val.2 q then p.2 else (0 : I)) = (if p.1.val.2 q then 1 else 0) * p.2
    rw [ite_mul, one_mul, zero_mul]

/-- The circle together with the attached arcs. -/
abbrev Space := ↥(range point)

/-- The covering family valued in the space. -/
def spoke : Index × I → Space := rangeFactorization point

/-- The family is continuous. -/
theorem continuous_spoke : Continuous spoke := continuous_point.subtype_mk _

/-- Every point is reached by a spoke. -/
theorem surjective_spoke : Surjective spoke := rangeFactorization_surjective

/-- Projection to the angular coordinate. -/
def projection (x : Space) : A := x.val.1

/-- The projection to the circle is continuous. -/
theorem continuous_projection : Continuous projection := continuous_fst.comp continuous_subtypeVal

/-- The coordinate measuring progress on a particular arc. -/
def marker (q : ℚ) (x : Space) : I := x.val.2 q

/-- Each marker is continuous. -/
theorem continuous_marker (q : ℚ) : Continuous (marker q) :=
  (continuous_apply q).comp (continuous_snd.comp continuous_subtypeVal)

/-- A nonzero marker determines the angle of the point. -/
theorem projection_of_marker {q : Label} {x : Space} (h : marker q.val x ≠ 0) :
    projection x = (angle ⟨q.val, q.property⟩ (marker q.val x) : A) := by
  obtain ⟨⟨d, t⟩, rfl⟩ := surjective_spoke x
  change (if d.val.2 q.val then t else 0) ≠ 0 at h
  change (angle d.val.1 t : A) =
    (angle ⟨q.val, q.property⟩ (if d.val.2 q.val then t else 0) : A)
  rcases d.property q.val with he | he
  · simp [he] at h
  · have hh : d.val.2 q.val = true := by
      by_contra! hn
      simp [hn] at h
    rw [ite_eq_left hh, show d.val.1 = (⟨q.val, q.property⟩ : heights) from Subtype.ext he]

/-- At the free tip of a marked arc its marker equals one. -/
theorem marker_tip (q : Label) : marker q.val (spoke (marked q, 1)) = 1 := by
  change (if decide (q.val = q.val) then (1 : I) else 0) = 1
  simp

/-- All paths start at the same point. -/
def base : Space := spoke (unmarked ⟨1 / 2, by norm_num [heights]⟩, 0)

/-- The common initial point of the family. -/
theorem spoke_zero (d : Index) : spoke (d, 0) = base := by
  apply Subtype.ext
  change point (d, 0) = point (_, 0)
  simp [point, angle_zero]

/-- The space is compact. -/
theorem compact_space : CompactSpace Space := by
  let _ := compact_index
  exact isCompact_iff_compactSpace.mp (isCompact_range continuous_point)

/-- The space is metrizable as a subspace of a countable product. -/
theorem metrizable_space : MetrizableSpace Space := by
  let _ : MetrizableSpace A := (AddCircle.homeomorphCircle one_ne_zero).isEmbedding.metrizableSpace
  infer_instance

/-- The space is nondegenerate. -/
theorem nontrivial_space : Nontrivial Space := by
  let q : Label := ⟨1 / 2, by norm_num [heights]⟩
  refine ⟨base, spoke (marked q, 1), fun h ↦ zero_ne_one (α := I) ?_⟩
  exact (congrArg (marker q.val) h).trans (marker_tip q)

/-- The space is path connected. -/
theorem pathConnected_space : PathConnectedSpace Space := by
  have h (x : Space) : Joined base x := by
    obtain ⟨⟨d, t⟩, rfl⟩ := surjective_spoke x
    exact ⟨⟨⟨fun s ↦ spoke (d, s * t), continuous_spoke.comp
      (continuous_const.prodMk (continuous_id.mul continuous_const))⟩,
      by simp [spoke_zero], by simp⟩⟩
  exact ⟨⟨base⟩, fun x y ↦ (h x).symm.trans (h y)⟩

/-- A continuous surjection from the Cantor fan onto the space. -/
theorem cantorFanImage :
    ∃ f : OnePoint ((ℕ → Bool) × ↥(Ico (0 : ℝ) 1)) → Space, Continuous f ∧ Surjective f := by
  let _ := compact_index
  let _ := compact_space
  let _ : Nonempty Space := ⟨base⟩
  let _ := metrizable_space
  let _ := metrizableSpaceMetric Space
  let _ := metrizableSpaceMetric Index
  apply (UniformPaths.uniformlyPathwiseConnected_iff_cantorFanImage Space).mp
  let F (p : Index × I) := spoke (p.1, unitInterval.symm p.2)
  refine UniformPaths.uniformlyPathwiseConnected_of_family (F := F) (a := base)
    (continuous_spoke.comp (continuous_fst.prodMk
      (unitInterval.continuous_symm.comp continuous_snd))) ?_ ?_
  · intro x
    obtain ⟨⟨d, t⟩, rfl⟩ := surjective_spoke x
    exact ⟨(d, unitInterval.symm t), by simp [F]⟩
  · intro c
    simp [F, spoke_zero]

end TopologyByExample.SpokedCircle
