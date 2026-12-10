/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Tactic

/-!
# A four-sheeted covering of a figure eight

The preimage of the two coordinate circles under coordinatewise squaring in the torus
consists of two horizontal and two vertical circles.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3608

/-- The ambient product of two circles. -/
abbrev Torus := Circle × Circle

/-- The two coordinate circles in the torus. -/
def cross : Set Torus := {q | q.1 = 1 ∨ q.2 = 1}

/-- The coordinatewise squaring map. -/
abbrev sqMap : Torus →* Torus := powMonoidHom 2

/-- The inverse image of the two circles contains four circles. -/
def grid : Set Torus := sqMap ⁻¹' cross

/-- The restricted four-sheeted covering map. -/
def cover : ↥grid → ↥cross := cross.restrictPreimage sqMap

private theorem connected_gridlines (S : Set Circle) (hS : S.Nonempty) :
    IsConnected {q : Torus | q.1 ∈ S ∨ q.2 ∈ S} := by
  obtain ⟨a, ha⟩ := hS
  let X := {q : Torus | q.1 ∈ S ∨ q.2 ∈ S}
  let C := connectedComponentIn X (a, a)
  have haa : (a, a) ∈ C := mem_connectedComponentIn (show (a,a) ∈ X from Or.inl ha)
  have hline {f : Circle → Torus} (hf : Continuous f) (hX : ∀ t, f t ∈ X)
      {b : Circle} (hb : f b ∈ C) : ∀ t, f t ∈ C := by
    intro t
    change f t ∈ connectedComponentIn X (a, a)
    rw [connectedComponentIn_eq hb]
    exact (isPreconnected_range hf).subset_connectedComponentIn (mem_range_self b)
      (range_subset_iff.mpr hX) (mem_range_self t)
  have hvert (y : Circle) : (a, y) ∈ C :=
    hline (f := Prod.mk a) (continuous_const.prodMk continuous_id) (fun _ ↦ Or.inl ha) haa y
  have hhor (x : Circle) : (x, a) ∈ C :=
    hline (f := fun t ↦ (t, a)) (continuous_id.prodMk continuous_const) (fun _ ↦ Or.inr ha) haa x
  have hXC : X ⊆ C := by
    rintro ⟨x,y⟩ (hx | hy)
    · exact hline (f := Prod.mk x) (continuous_const.prodMk continuous_id)
        (fun _ ↦ Or.inl hx) (hhor x) y
    · exact hline (f := fun t ↦ (t, y)) (continuous_id.prodMk continuous_const)
        (fun _ ↦ Or.inr hy) (hvert y) x
  have eq := hXC.antisymm (connectedComponentIn_subset X (a, a))
  change IsConnected X
  rw [eq]
  exact isConnected_connectedComponentIn_iff.mpr (show (a,a) ∈ X from Or.inl ha)

/-- The two coordinate circles form a compact, nondegenerate metric continuum. -/
theorem metric_cross : IsMetricContinuum ↥cross := by
  have hc : IsClosed cross := (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd continuous_const)
  have : IsConnected cross := connected_gridlines {1} (singleton_nonempty 1)
  refine ⟨⟨?_, isCompact_iff_compactSpace.mp hc.isCompact, isConnected_iff_connectedSpace.mp this,
    inferInstance⟩, inferInstance⟩
  exact ⟨⟨⟨(-1, 1), Or.inr rfl⟩, ⟨(1, 1), Or.inl rfl⟩, fun h ↦
    Circle.neg_ne_self 1 (congrArg (fun z : ↥cross ↦ z.val.1) h)⟩⟩

/-- The square grid in the fourfold cover is a compact, nondegenerate metric continuum. -/
theorem metric_grid : IsMetricContinuum ↥grid := by
  have hc : IsClosed cross := (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd continuous_const)
  have hg : IsClosed grid := hc.preimage (continuous_pow 2)
  have hconn : IsConnected grid := connected_gridlines {a : Circle | a ^ 2 = 1}
    ⟨1, one_pow 2⟩
  refine ⟨⟨?_, isCompact_iff_compactSpace.mp hg.isCompact, isConnected_iff_connectedSpace.mp hconn,
    inferInstance⟩, inferInstance⟩
  exact ⟨⟨⟨(-1, 1), Or.inr (one_pow 2)⟩, ⟨(1, 1), Or.inl (one_pow 2)⟩, fun h ↦
    Circle.neg_ne_self 1 (congrArg (fun z : ↥grid ↦ z.val.1) h)⟩⟩

/-- The two square roots of the square of a point on the circle are an antipodal pair. -/
theorem circle_square_eq {a b : Circle} : a ^ 2 = b ^ 2 ↔ a = b ∨ a = -b := by
  rw [← Circle.coe_inj, Circle.coe_pow, Circle.coe_pow, sq_eq_sq_iff_eq_or_eq_neg]
  simp only [Circle.coe_inj, ← Circle.coe_neg]

/-- Every point of the circle has a square root. -/
theorem square_surjective : Surjective (fun z : Circle ↦ z ^ 2) :=
  (Circle.isQuotientCoveringMap_npow 2).surjective

private theorem sq_fiber (q : Torus) :
    (sqMap ⁻¹' {sqMap q}) = ({q.1, -q.1} : Set Circle) ×ˢ {q.2, -q.2} := by
  ext ⟨a,b⟩
  change ((a ^ 2, b ^ 2) = (q.1 ^ 2, q.2 ^ 2)) ↔ _
  simp [Prod.ext_iff, circle_square_eq]

/-- Squaring both coordinates is surjective on the full torus. -/
theorem sqMap_surjective : Surjective sqMap := by
  rintro ⟨a, b⟩
  obtain ⟨x, rfl⟩ := square_surjective a
  obtain ⟨y, rfl⟩ := square_surjective b
  exact ⟨(x,y), rfl⟩

private theorem covering_sqMap : _root_.IsCoveringMap sqMap := by
  have hq : IsQuotientMap sqMap := .of_surjective_continuous sqMap_surjective (continuous_pow 2)
  apply (hq.isQuotientCoveringMap_of_isDiscrete_ker_monoidHom ?_).isCoveringMap
  apply Set.Finite.isDiscrete
  have hf := sq_fiber (1, 1)
  change (sqMap ⁻¹' {((1 : Circle), (1 : Circle))}).Finite
  rw [show ((1 : Circle), (1 : Circle)) = sqMap (1, 1) by simp [sqMap], hf]
  exact (toFinite _).prod (toFinite _)

/-- The grid projects onto the figure eight as a genuine four-fold covering. -/
theorem cover_four : HoustonAndNadlerContinua.IsKFoldCoveringMap 4 cover := by
  have hcov := covering_sqMap.restrictPreimage cross
  refine ⟨⟨hcov.continuous, ?_, ?_⟩, ?_⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := sqMap_surjective y
    exact ⟨⟨x, hy⟩, rfl⟩
  · intro y
    obtain ⟨hd, U, hy, hU, _, e, he⟩ := hcov y
    exact ⟨U, cover ⁻¹' {y}, inferInstance, hU, hy, hd, e, he⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := sqMap_surjective y
    let A := cover ⁻¹' {(⟨sqMap x, hy⟩ : ↥cross)}
    have hi : Subtype.val '' A = sqMap ⁻¹' {sqMap x} := by
      ext a
      constructor
      · rintro ⟨b, hb, rfl⟩
        exact congrArg Subtype.val (show cover b = _ from hb)
      · intro ha
        have he : sqMap a = sqMap x := ha
        exact ⟨⟨a, show sqMap a ∈ cross from he.symm ▸ hy⟩, Subtype.ext he, rfl⟩
    rw [sq_fiber] at hi
    have h₁ : A.Finite := (finite_image_iff Subtype.val_injective.injOn).mp
      (hi ▸ (toFinite _).prod (toFinite _))
    refine ⟨h₁, ?_⟩
    change A.ncard = 4
    rw [← ncard_image_of_injective A Subtype.val_injective, hi, ncard_prod,
      ncard_pair (Circle.neg_ne_self x.1).symm, ncard_pair (Circle.neg_ne_self x.2).symm]

end TopologyByExample.OpenProblems.Solutions.TbeOp3608
