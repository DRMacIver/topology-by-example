/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.DeletedDiameter
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.WheelWithoutHub
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.NestedAngles
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.LongRay

/-!
# Fixed-point-free maps on planes, rays and graphs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

private theorem fixedFreeLine {X : Type*} [TopologicalSpace X] {p : X → ℝ} {g : ℝ → X}
    (hp : Continuous p) (hg : Continuous g) (h : ∀ t, p (g t) = t) :
    ¬ FixedPointProperty X := by
  intro hf
  obtain ⟨x, hx⟩ := hf.out _ (hg.comp (hp.add (continuous_const (y := (1 : ℝ)))))
  exact (lt_add_one (p x)).ne' ((h _).symm.trans (congrArg p hx))

/-- Shift one coordinate and return along a continuous line. -/
theorem DeletedDiameter.not_fixedPointProperty : ¬ FixedPointProperty DeletedDiameter := by
  apply fixedFreeLine continuous_toPlane.snd (continuous_line 0 (v := (0, 1)) one_ne_zero)
  intro t
  change 0 + t * 1 = t
  ring

/-- Shift one coordinate and return along a continuous line. -/
theorem DeletedRadius.not_fixedPointProperty : ¬ FixedPointProperty DeletedRadius := by
  apply fixedFreeLine continuous_toPlane.snd (continuous_line 0 (v := (0, 1)) one_ne_zero)
  intro t
  change 0 + t * 1 = t
  ring

/-- Shift one coordinate and return along a continuous line. -/
theorem Niemytzki.not_fixedPointProperty : ¬ FixedPointProperty Niemytzki := by
  apply fixedFreeLine continuous_toPlane.fst (g := fun t ↦ ofPlane (t, 1))
  · exact continuous_iff_continuousAt.mpr fun _ ↦
      (continuousAt_ofPlane (q := (_, 1)) zero_lt_one).comp (f := fun t : ℝ ↦ (t, 1))
        (continuous_id.prodMk continuous_const).continuousAt
  · intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem Butterfly.not_fixedPointProperty : ¬ FixedPointProperty Butterfly := by
  apply fixedFreeLine continuous_toPlane.fst (g := fun t ↦ ofPlane (t, 1))
  · exact continuous_iff_continuousAt.mpr fun _ ↦
      (continuousAt_ofPlane (q := (_, 1)) zero_lt_one).comp (f := fun t : ℝ ↦ (t, 1))
        (continuous_id.prodMk continuous_const).continuousAt
  · intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem RadialPlane.not_fixedPointProperty : ¬ FixedPointProperty RadialPlane := by
  apply fixedFreeLine continuous_toPlane.snd (continuous_vertical 0)
  intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem DoubleOriginPlane.not_fixedPointProperty : ¬ FixedPointProperty DoubleOriginPlane := by
  apply fixedFreeLine continuous_proj.fst (g := fun t ↦ pt (t, 1))
  · exact continuousOn_pt_punctured.comp_continuous
      (continuous_id.prodMk continuous_const) fun t ↦ by simp [punctured]
  · intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem EverywhereDoubledLine.not_fixedPointProperty :
    ¬ FixedPointProperty EverywhereDoubledLine := by
  apply fixedFreeLine continuous_coord continuous_lower
  intro t; rfl

/-- Return to the horizontal axis one unit to the right. -/
theorem NestedAngles.not_fixedPointProperty : ¬ FixedPointProperty NestedAngles := by
  exact fixedFreeLine (continuous_subtypeVal.fst)
    (g := fun t ↦ ⟨(t, 0), Or.inr rfl⟩)
    ((continuous_id.prodMk continuous_const).subtype_mk _) fun _ ↦ rfl

/-- The real part retracts onto a single line. -/
theorem RadialInterval.not_fixedPointProperty : ¬ FixedPointProperty RadialInterval := by
  have h : Continuous fun p : RadialInterval ↦ (toRI.symm p).re := by
    apply continuous_of_lineMap
    intro u _
    change Continuous fun t : ℝ ↦ ((t : ℂ) * u).re
    fun_prop
  exact fixedFreeLine h (continuous_lineMap (u := 1) one_ne_zero)
    fun t ↦ by change ((t : ℂ) * 1).re = t; simp

/-- The real axis is isometric to the ordinary line. -/
theorem RadialMetric.not_fixedPointProperty : ¬ FixedPointProperty RadialMetric := by
  have hi : Isometry (fun t : ℝ ↦ toRad t) := by
    apply Isometry.of_dist_eq
    intro x y
    simp [dist_eq, rdist_of_coll (show Coll x y by simp [Coll]), ← Complex.ofReal_sub,
      Real.dist_eq]
  exact fixedFreeLine (Complex.continuous_re.comp continuous_symm_toRad)
    hi.continuous fun _ ↦ rfl

/-- Retract onto the rim and take the antipode. -/
theorem WheelWithoutHub.not_fixedPointProperty : ¬FixedPointProperty WheelWithoutHub := by
  intro h
  obtain ⟨z, hz⟩ := h.out _ (continuous_rim.comp continuous_direction.neg)
  have he : -direction z = direction z :=
    (direction_radius _ _).symm.trans (congrArg direction hz)
  exact (direction z).coe_ne_zero (neg_eq_self.mp (congrArg (fun y : Circle ↦ (y : ℂ)) he))

/-- The positive half-line has its ordinary topology. -/
theorem DeletedSequenceOfIntervals.not_fixedPointProperty :
    ¬ FixedPointProperty DeletedSequenceOfIntervals := by
  intro h
  let g := fun x : DeletedSequenceOfIntervals ↦ |toReal x| + 1
  have hg : Continuous g := continuous_toReal.abs.add continuous_const
  have hf : Continuous (toReal.symm ∘ g) :=
    continuous_iff_continuousAt.mpr fun x ↦
      (continuousAt_toReal_symm (x := g x) (by unfold g; positivity)).comp hg.continuousAt
  obtain ⟨x, hx⟩ := h.out _ hf
  exact ((le_abs_self (toReal x)).trans_lt (lt_add_one _)).ne' (congrArg toReal hx)

namespace InfiniteCage

private def shift (p : ℝ × ℝ × ℝ) : ℝ × ℝ × ℝ :=
  (p.1 / (p.1 + 1), p.2.1 + 2, p.2.2 * p.2.1 / ((p.1 + 1) ^ 2 * (p.2.1 + 2)))

private theorem shift_mem (p : InfiniteCage) : shift p ∈ cage := by
  obtain ⟨m, h⟩ := mem_iUnion.mp p.property
  refine mem_iUnion.mpr ⟨m + 1, ?_⟩
  rcases h with (h | h) | h
  · obtain ⟨hx, hy, hy', hz⟩ := mem_segA.mp h
    refine .inl (.inl (mem_segA.mpr ?_))
    simp only [shift, hx, Nat.cast_add, Nat.cast_one, hz, zero_mul, zero_div, and_true]
    refine ⟨?_, by linarith, by linarith⟩
    field_simp
    ring
  · obtain ⟨hx, hy, hy', hz⟩ := mem_segB.mp h
    refine .inl (.inr (mem_segB.mpr ?_))
    simp only [shift, hx, Nat.cast_add, Nat.cast_one, hz, zero_mul, zero_div]
    exact ⟨trivial, by linarith, by linarith, trivial⟩
  obtain ⟨hx, hx', hy, hz⟩ := mem_arcC.mp h
  refine .inr (mem_arcC.mpr ?_)
  simp only [shift, hy, hz, Nat.cast_add, Nat.cast_one]
  refine ⟨by positivity, ?_, by ring, ?_⟩
  · rw [le_div_iff₀ (by positivity)] at hx'
    field_simp
    linarith
  · field_simp
    ring

/-- A single continuous formula moves each piece to the next one. -/
theorem not_fixedPointProperty : ¬ FixedPointProperty InfiniteCage := by
  intro h
  have hn (p : InfiniteCage) : 0 ≤ p.val.1 ∧ 0 ≤ p.val.2.1 := by
    obtain ⟨m, hm⟩ := mem_iUnion.mp p.property
    rcases hm with (hm | hm) | hm
    · obtain ⟨hx, hy, -⟩ := mem_segA.mp hm
      exact ⟨hx.symm ▸ by positivity, hy⟩
    · obtain ⟨hx, hy, -⟩ := mem_segB.mp hm
      exact ⟨hx.ge, by linarith⟩
    obtain ⟨hx, _, hy, _⟩ := mem_arcC.mp hm
    exact ⟨hx, hy.symm ▸ by positivity⟩
  have hc : Continuous fun p : InfiniteCage ↦ shift p.val := by
    unfold shift
    fun_prop (disch := intro p; obtain ⟨hx, hy⟩ := hn p; positivity)
  obtain ⟨p, hp⟩ := h.out _ (hc.subtype_mk shift_mem)
  have he : p.val.2.1 + 2 = p.val.2.1 := congrArg (fun q : InfiniteCage ↦ q.val.2.1) hp
  linarith

end InfiniteCage

/-- Clamp to the first compact interval, then move strictly towards the missing endpoint. -/
theorem OpenLongRay.not_fixedPointProperty : ¬FixedPointProperty OpenLongRay := by
  intro h
  let b := (r 0).val
  obtain ⟨e⟩ := LongRay.nonempty_homeomorph_Icc (r 0).property
  let a : Icc (⊥ : LongRay) b := ⟨⊥, le_rfl, bot_le⟩
  let p (x : OpenLongRay) : Icc (⊥ : LongRay) b := ⟨min x.val b, bot_le, min_le_right _ _⟩
  have hp : Continuous p := (continuous_subtypeVal.min continuous_const).subtype_mk _
  have hne (x : OpenLongRay) : e (p x) ≠ e a := by
    intro he
    exact (lt_min x.property (r 0).property).ne'
      (congrArg Subtype.val (e.injective he))
  let g (x : OpenLongRay) : unitInterval :=
    ⟨((e (p x)).val + (e a).val) / 2, by
      obtain ⟨h₁, h₂⟩ := (e (p x)).property
      obtain ⟨h₃, h₄⟩ := (e a).property
      constructor <;> linarith⟩
  have hg : Continuous g := by unfold g; fun_prop
  have hpos (x) : ⊥ < (e.symm (g x)).val := by
    apply lt_of_le_of_ne bot_le
    intro he
    have he' : g x = e a := e.symm_apply_eq.mp (Subtype.ext he.symm)
    have ht : ((e (p x)).val + (e a).val) / 2 = (e a).val := congrArg Subtype.val he'
    exact hne x (Subtype.ext (by linarith))
  let F (x) : OpenLongRay := ⟨(e.symm (g x)).val, hpos x⟩
  have hF : Continuous F := (e.symm.continuous.comp hg).subtypeVal.subtype_mk _
  obtain ⟨x, hx⟩ := h.out _ hF
  have he : p (F x) = e.symm (g x) := Subtype.ext (min_eq_left (e.symm (g x)).property.2)
  rw [hx] at he
  have he' := e.eq_symm_apply.mp he
  have ht : (e (p x)).val = ((e (p x)).val + (e a).val) / 2 := congrArg Subtype.val he'
  exact hne x (Subtype.ext (by linarith))

end TopologyByExample
