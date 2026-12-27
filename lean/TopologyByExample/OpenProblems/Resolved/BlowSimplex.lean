/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowCW
public import TopologyByExample.Theorems.OrderRealizationCW
import Mathlib.Analysis.Convex.GaugeRescale

/-!
# The ball of a simplex of top dimension

In the realization of a finite order, a chain of the greatest possible length gives a closed
ball whose interior is embedded as an open set. The remaining chains give the cells outside.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Metric TopologyByExample.McCord TopologyByExample.McCord.Realization

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

/-- A homeomorphism matching the two balls. -/
theorem exists_ballCoordinates (n : ℕ) : ∃ h : E n ≃ₜ (Fin (2 * n) → ℝ),
    (∀ v, h v ∈ ball 0 1 ↔ v ∈ ball 0 1) ∧ ∀ v, h v ∈ sphere 0 1 ↔ v ∈ sphere 0 1 := by
  let e := realCoordinates n
  let S : Set (E n) := e ⁻¹' ball 0 1
  have ho : IsOpen S := isOpen_ball.preimage e.continuous
  have hc : Convex ℝ S := (convex_ball (0 : Fin (2 * n) → ℝ) 1).linear_preimage
    e.toLinearEquiv.toLinearMap
  have hn : (interior S).Nonempty := by
    rw [ho.interior_eq]
    exact ⟨0, by simp [S]⟩
  have hb : Bornology.IsBounded S := by
    have h1 := (e.symm.toContinuousLinearMap.lipschitzWith.isBounded_image
      (isBounded_ball (x := (0 : Fin (2 * n) → ℝ)) (r := 1)))
    refine h1.subset fun x hx ↦ ⟨e x, hx, e.symm_apply_apply x⟩
  obtain ⟨g, g1, -, g3⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall hc hn hb
  rw [ho.interior_eq] at g1
  have hf : frontier S = e ⁻¹' sphere 0 1 := by
    have := e.toHomeomorph.preimage_frontier (ball (0 : Fin (2 * n) → ℝ) 1)
    rw [frontier_ball _ one_ne_zero] at this
    exact this.symm
  refine ⟨g.symm.trans e.toHomeomorph, fun v ↦ ?_, fun v ↦ ?_⟩
  · rw [← g1]
    constructor
    · intro h
      exact ⟨g.symm v, h, g.apply_symm_apply v⟩
    · rintro ⟨x, hx, rfl⟩
      change e (g.symm (g x)) ∈ ball 0 1
      rw [g.symm_apply_apply]
      exact hx
  · rw [← g3, hf]
    constructor
    · intro h
      exact ⟨g.symm v, h, g.apply_symm_apply v⟩
    · rintro ⟨x, hx, rfl⟩
      change e (g.symm (g x)) ∈ sphere 0 1
      rw [g.symm_apply_apply]
      exact hx

/-- The chosen homeomorphism matching the two balls. -/
def ballCoordinates (n : ℕ) : E n ≃ₜ (Fin (2 * n) → ℝ) := (exists_ballCoordinates n).choose

theorem ballCoordinates_ball {n : ℕ} (v : E n) :
    ballCoordinates n v ∈ ball 0 1 ↔ v ∈ ball 0 1 := (exists_ballCoordinates n).choose_spec.1 v

theorem ballCoordinates_sphere {n : ℕ} (v : E n) :
    ballCoordinates n v ∈ sphere 0 1 ↔ v ∈ sphere 0 1 :=
  (exists_ballCoordinates n).choose_spec.2 v

variable {α : Type} [PartialOrder α] [Fintype α]

theorem mem_of_ball {n : ℕ} (s : Cell α n) {v : Fin n → ℝ} (hv : v ∈ ball 0 1) (a : α) :
    0 < (cellMap s v).val a ↔ a ∈ s.val := by
  have h : cellMap s v ∈ cellMap s '' ball 0 1 := ⟨v, hv, rfl⟩
  rw [image_ball] at h
  exact h a

theorem subset_of_sphere {n : ℕ} (s : Cell α n) {v : Fin n → ℝ} (hv : v ∈ sphere 0 1) :
    (∀ a, 0 < (cellMap s v).val a → a ∈ s.val) ∧ ∃ a ∈ s.val, ¬ 0 < (cellMap s v).val a := by
  have hfr := (symm_mem_iff (ballHomeo_frontier n)).2 hv
  rw [frontier, (isOpen_corner n).interior_eq] at hfr
  have hy := closure_corner_subset n hfr.1
  have e : (cellMap s v).val = affine s ((ballHomeo n).symm v) := point_val s hy
  rw [e]
  constructor
  · intro a ha
    by_contra h
    rw [affine_of_not_mem s _ h] at ha
    exact lt_irrefl _ ha
  · by_contra h
    push Not at h
    refine hfr.2 ⟨fun i ↦ ?_, ?_⟩
    · have := h _ (enum s i.succ).property
      rwa [affine_enum] at this
    · have := h _ (enum s 0).property
      rw [affine_enum] at this
      simpa [coeff] using this

theorem cell_lower {n k : ℕ} (s : Cell α n) (t : Cell α k) {v : Fin n → ℝ} {w : Fin k → ℝ}
    (hv : v ∈ sphere 0 1) (hw : w ∈ ball 0 1) (h : cellMap s v = cellMap t w) : k < n := by
  obtain ⟨h1, a, ha, h2⟩ := subset_of_sphere s hv
  have h3 : t.val ⊂ s.val := by
    refine (Finset.ssubset_iff_of_subset fun x hx ↦ h1 x ?_).mpr ⟨a, ha, fun h' ↦ h2 ?_⟩
    · rw [h]; exact (mem_of_ball t hw x).mpr hx
    · rw [h]; exact (mem_of_ball t hw a).mpr h'
  have h4 := Finset.card_lt_card h3
  rw [s.property.2, t.property.2] at h4
  omega

theorem cell_same {n k : ℕ} (s : Cell α n) (t : Cell α k) {v : Fin n → ℝ} {w : Fin k → ℝ}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (h : cellMap s v = cellMap t w) : s.val = t.val :=
  Finset.ext fun a ↦ by rw [← mem_of_ball s hv, h, mem_of_ball t hw]

variable {m : ℕ} (s : Cell α (2 * (m + 1)))
  (hs : ∀ t : Finset α, IsChain (· ≤ ·) (t : Set α) → t.card ≤ 2 * (m + 1) + 1)

include hs in
theorem isOpen_top : IsOpen (cellMap s '' ball 0 1) := by
  have h : cellMap s '' ball 0 1 = ⋂ a ∈ s.val, {w : Realization α | 0 < w.val a} := by
    rw [image_ball]
    ext w
    simp only [mem_iInter, mem_ofPred_eq]
    refine ⟨fun h a ha ↦ (h a).mpr ha, fun h a ↦ ⟨fun ha ↦ ?_, h a⟩⟩
    have h1 : s.val ⊆ cwSupport w := fun a ha ↦ mem_cwSupport.mpr (h a ha)
    have h2 := Finset.eq_of_subset_of_card_le h1
      ((hs _ (cwSupport_isChain w)).trans s.property.2.ge)
    rw [h2]
    exact mem_cwSupport.mpr ha
  rw [h]
  exact isOpen_biInter_finset fun a _ ↦ isOpen_lt continuous_const (continuous_weight a)

theorem image_coordinates {X : Type} (f : (Fin (2 * m + 2) → ℝ) → X) :
    (fun v ↦ f (ballCoordinates (m + 1) v)) '' ball 0 1 = f '' ball 0 1 := by
  ext x
  constructor
  · rintro ⟨v, hv, rfl⟩
    exact ⟨_, (ballCoordinates_ball v).mpr hv, rfl⟩
  · rintro ⟨v, hv, rfl⟩
    refine ⟨(ballCoordinates (m + 1)).symm v, ?_, ?_⟩
    · rw [← ballCoordinates_ball, Homeomorph.apply_symm_apply]
      exact hv
    · dsimp only
      rw [Homeomorph.apply_symm_apply]

/-- The ball of a chain of the greatest length. -/
def simplexBall : Ball (Realization α) (m + 1) where
  map v := cellMap s (ballCoordinates (m + 1) v)
  cont := by
    refine (continuousOn_cellMap s).comp (ballCoordinates (m + 1)).continuous.continuousOn ?_
    intro v hv
    rcases (mem_closedBall.mp hv).lt_or_eq with h | h
    · exact ball_subset_closedBall ((ballCoordinates_ball v).mpr h)
    · exact sphere_subset_closedBall ((ballCoordinates_sphere v).mpr h)
  inj := by
    intro v hv w hw h
    exact (ballCoordinates (m + 1)).injective ((cellMap s).injOn
      ((ballCoordinates_ball v).mpr hv) ((ballCoordinates_ball w).mpr hw) h)
  isOpen_image := by
    rw [image_coordinates (cellMap s)]
    exact isOpen_top s hs
  sep := by
    intro u hu
    rw [image_coordinates (cellMap s)]
    rintro ⟨w, hw, h⟩
    exact lt_irrefl _ (cell_lower s s ((ballCoordinates_sphere u).mpr hu) hw h.symm)

theorem simplexBall_image : (simplexBall s hs).map '' ball 0 1 = cellMap s '' ball 0 1 :=
  image_coordinates (cellMap s)

/-- A point of the sphere which goes to a vertex. -/
theorem exists_vertex : ∃ u : sphere (0 : E (m + 1)) 1, ∃ a,
    ∀ x, 0 < ((simplexBall s hs).map u.val).val x ↔ x = a := by
  let y := ballHomeo (2 * (m + 1)) 0
  have hy : y ∈ sphere 0 1 := by
    rw [← ballHomeo_frontier]
    refine ⟨0, ⟨?_, ?_⟩, rfl⟩
    · obtain ⟨z, hz⟩ := corner_nonempty (2 * (m + 1))
      have hc := (convex_corner (2 * (m + 1))).closure
      refine mem_closure_of_tendsto (f := fun k : ℕ ↦ (1 / ((k : ℝ) + 1)) • z)
        (b := Filter.atTop) ?_ (Filter.Eventually.of_forall fun k ↦ ?_)
      · have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul_const z
        rwa [zero_smul] at this
      · have h1 : 0 < 1 / ((k : ℝ) + 1) := by positivity
        have h2 : 1 / ((k : ℝ) + 1) ≤ 1 := by
          rw [div_le_one (by positivity)]
          linarith [Nat.cast_nonneg (α := ℝ) k]
        refine ⟨fun i ↦ mul_pos h1 (hz.1 i), ?_⟩
        simp only [Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum]
        have h3 : 0 ≤ ∑ i, z i := Finset.sum_nonneg fun i _ ↦ (hz.1 i).le
        exact (mul_le_of_le_one_left h3 h2).trans_lt hz.2
    · rw [(isOpen_corner _).interior_eq]
      exact fun h ↦ lt_irrefl _ (h.1 ⟨0, by omega⟩)
  refine ⟨⟨(ballCoordinates (m + 1)).symm y, ?_⟩, enum s 0, fun x ↦ ?_⟩
  · rw [← ballCoordinates_sphere, Homeomorph.apply_symm_apply]
    exact hy
  have e : ((simplexBall s hs).map ((ballCoordinates (m + 1)).symm y)).val = affine s 0 := by
    change (cellMap s (ballCoordinates (m + 1) ((ballCoordinates (m + 1)).symm y))).val = _
    rw [Homeomorph.apply_symm_apply]
    change (point s ((ballHomeo (2 * (m + 1))).symm (ballHomeo (2 * (m + 1)) 0))).val = _
    rw [Homeomorph.symm_apply_apply, point_val s (zero_mem_closedCorner _)]
  dsimp only
  rw [e]
  constructor
  · intro h
    by_cases hx : x ∈ s.val
    · obtain ⟨j, hj⟩ := (enum s).surjective ⟨x, hx⟩
      have hj' : x = enum s j := (congrArg Subtype.val hj).symm
      subst hj'
      cases j using Fin.cases with
      | zero => rfl
      | succ j =>
        rw [affine_enum] at h
        simp [coeff] at h
    · rw [affine_of_not_mem s _ hx] at h
      exact absurd h (lt_irrefl _)
  · rintro rfl
    rw [affine_enum]
    simp [coeff]

/-- The remaining chains. -/
abbrev Rest : Type :=
  {t : Finset α // IsChain (· ≤ ·) (t : Set α) ∧ t.Nonempty ∧ t ≠ s.val}

/-- The cell of a remaining chain. -/
def restCell (t : Rest s) : Cell α (t.val.card - 1) :=
  ⟨t.val, t.property.1, by have := t.property.2.1.card_pos; omega⟩

/-- The remaining chains give the cells outside the ball. -/
def simplexOutside : Outside (simplexBall s hs) where
  s := (exists_vertex s hs).choose
  ι := Rest s
  finite := inferInstance
  d t := t.val.card - 1
  f t := cellMap (restCell s t)
  cont t := continuousOn_cellMap _
  inj t := (cellMap _).injOn
  same i j v w hv hw h := Subtype.ext (cell_same _ _ hv hw h)
  avoid t v hv := by
    rw [simplexBall_image]
    rintro ⟨w, hw, h⟩
    rcases (mem_closedBall.mp hv).lt_or_eq with h' | h'
    · exact t.property.2.2 (cell_same (restCell s t) s h' hw h.symm)
    · have h1 := cell_lower (restCell s t) s h' hw h.symm
      have h2 := hs _ t.property.1
      omega
  onto x hx := by
    rw [simplexBall_image] at hx
    have h1 := mem_image_cellOf x
    obtain ⟨v, hv, h⟩ := h1
    refine ⟨⟨cwSupport x, cwSupport_isChain x, cwSupport_nonempty x, fun e ↦ hx ?_⟩, v, hv, h⟩
    rw [image_ball]
    intro a
    rw [← e]
    exact mem_cwSupport.symm
  lower i j v w hv hw h := cell_lower _ _ hv hw h
  low u t w hw h := cell_lower s (restCell s t) ((ballCoordinates_sphere u.val).mpr u.property)
    hw h
  vertex t w hw h := by
    obtain ⟨a, ha⟩ := (exists_vertex s hs).choose_spec
    have h1 : t.val = {a} := Finset.ext fun x ↦ by
      rw [Finset.mem_singleton, ← ha x, h]
      exact (mem_of_ball (restCell s t) hw x).symm
    rw [h1, Finset.card_singleton]

theorem simplex_cw : CWComplexSpace (Space (simplexBall s hs)) :=
  have := t2Space (α := α)
  exists_cw (simplexOutside s hs)

end TopologyByExample.OpenProblems.Resolved.BlowUp
