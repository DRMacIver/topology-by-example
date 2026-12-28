/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.OpenProblems.Resolved.Halves
import Mathlib.Tactic

/-!
# The dyadic tower of a map to the circle

Let `T = ℝ / ℤ`. For a map `φ : Y → T` the tower of `φ` is the space of all pairs `(y, τ)`, where
`τ` is a sequence in `T` with `τ 0 = φ y` and `2 τ (n + 1) = τ n`. It is the pullback of the dyadic
solenoid. If `Y` is a connected compact strongly locally homogeneous space, then the tower is
homogeneous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.EvenCovers

variable {Y : Type*} [TopologicalSpace Y]

/-- The points of the base with a sequence of successive halves of the value. -/
def Tower (φ : C(Y, T)) : Set (Y × (ℕ → T)) :=
  {p | p.2 0 = φ p.1 ∧ ∀ n, 2 • p.2 (n + 1) = p.2 n}

variable {φ : C(Y, T)}

theorem two_smul_coe (r : ℝ) (n : ℕ) :
    2 • ((r / 2 ^ (n + 1) : ℝ) : T) = ((r / 2 ^ n : ℝ) : T) := by
  rw [← AddCircle.coe_nsmul]
  congr 1
  rw [nsmul_eq_mul, pow_succ]
  field_simp
  push_cast
  ring

theorem Tower.two_pow {p : Y × (ℕ → T)} (hp : p ∈ Tower φ) (n : ℕ) : 2 ^ n • p.2 n = φ p.1 := by
  induction n with
  | zero => rw [pow_zero, one_smul, hp.1]
  | succ n ih => rw [pow_succ, mul_smul, hp.2, ih]

/-- A real number over the value of the map gives a point of the tower. -/
theorem real_mem_tower {y : Y} {r : ℝ} (h : φ y = (r : T)) :
    (y, fun n ↦ ((r / 2 ^ n : ℝ) : T)) ∈ Tower φ := by
  refine ⟨?_, fun n ↦ two_smul_coe r n⟩
  change ((r / 2 ^ 0 : ℝ) : T) = φ y
  rw [pow_zero, div_one, h]

theorem exists_mem_tower (φ : C(Y, T)) (y : Y) : ∃ τ, (y, τ) ∈ Tower φ := by
  obtain ⟨r, hr⟩ := QuotientAddGroup.mk_surjective (φ y)
  exact ⟨_, real_mem_tower (r := r) hr.symm⟩

theorem isClosed_tower : IsClosed (Tower φ) := by
  rw [show Tower φ = {p | p.2 0 = φ p.1} ∩ ⋂ n, {p | 2 • p.2 (n + 1) = p.2 n} by
    ext; simp [Tower]]
  refine (isClosed_eq ?_ ?_).inter (isClosed_iInter fun n ↦ isClosed_eq ?_ ?_) <;> fun_prop

instance [CompactSpace Y] : CompactSpace (Tower φ) :=
  isCompact_iff_compactSpace.1 isClosed_tower.isCompact

/-! ### Homogeneity -/

/-- A homeomorphism of the base lifts to the tower if it changes the map by a real function. -/
theorem exists_homeomorph_of_real [CompactSpace Y] [T2Space Y] (h : Y ≃ₜ Y) (f : C(Y, ℝ))
    (hf : ∀ y, ((f y : ℝ) : T) = φ (h y) - φ y) (x x' : Tower φ) (hx : h x.val.1 = x'.val.1) :
    ∃ K : Tower φ ≃ₜ Tower φ, K x = x' := by
  let d (y : Y) (n : ℕ) : T := ((f y / 2 ^ n : ℝ) : T)
  have hd0 (y : Y) : d y 0 = φ (h y) - φ y := by
    change ((f y / 2 ^ 0 : ℝ) : T) = _
    rw [pow_zero, div_one, hf]
  have hd (y : Y) (n : ℕ) : 2 • d y (n + 1) = d y n := two_smul_coe _ n
  have hdc (n : ℕ) : Continuous fun y ↦ d y n :=
    (AddCircle.continuous_mk' 1).comp (by fun_prop)
  let w (n : ℕ) : T := x'.val.2 n - x.val.2 n - d x.val.1 n
  have hw0 : w 0 = 0 := by
    change x'.val.2 0 - x.val.2 0 - d x.val.1 0 = 0
    rw [x'.property.1, x.property.1, hd0, hx, sub_self]
  have hw (n : ℕ) : 2 • w (n + 1) = w n := by
    change 2 • (x'.val.2 (n + 1) - x.val.2 (n + 1) - d x.val.1 (n + 1)) = _
    rw [smul_sub, smul_sub, x'.property.2, x.property.2, hd]
  let K (p : Tower φ) : Tower φ := ⟨(h p.val.1, fun n ↦ p.val.2 n + d p.val.1 n + w n), by
    refine ⟨?_, fun n ↦ ?_⟩
    · change p.val.2 0 + d p.val.1 0 + w 0 = φ (h p.val.1)
      rw [hw0, hd0, p.property.1]
      abel
    · change 2 • (p.val.2 (n + 1) + d p.val.1 (n + 1) + w (n + 1)) = _
      rw [smul_add, smul_add, p.property.2, hd, hw]⟩
  have hK : Continuous K := by
    refine Continuous.subtype_mk ((by fun_prop : Continuous fun p : Tower φ ↦ h p.val.1).prodMk
      (continuous_pi fun n ↦ ?_)) _
    have := (hdc n).comp (by fun_prop : Continuous fun p : Tower φ ↦ p.val.1)
    exact ((by fun_prop : Continuous fun p : Tower φ ↦ p.val.2 n).add this).add continuous_const
  have hbij : Function.Bijective K := by
    constructor
    · intro p p' hpp
      have h1 := congrArg Subtype.val hpp
      have h2 : p.val.1 = p'.val.1 := h.injective (congrArg Prod.fst h1)
      refine Subtype.ext (Prod.ext h2 (funext fun n ↦ ?_))
      have h3 : p.val.2 n + d p.val.1 n + w n = p'.val.2 n + d p'.val.1 n + w n :=
        congrFun (congrArg Prod.snd h1) n
      rw [h2] at h3
      exact add_right_cancel (add_right_cancel h3)
    · intro p
      refine ⟨⟨(h.symm p.val.1, fun n ↦ p.val.2 n - w n - d (h.symm p.val.1) n), ?_, fun n ↦ ?_⟩,
        Subtype.ext (Prod.ext (h.apply_symm_apply _) (funext fun n ↦ ?_))⟩
      · change p.val.2 0 - w 0 - d (h.symm p.val.1) 0 = φ (h.symm p.val.1)
        rw [hw0, hd0, p.property.1, h.apply_symm_apply]
        abel
      · change 2 • (p.val.2 (n + 1) - w (n + 1) - d (h.symm p.val.1) (n + 1)) = _
        rw [smul_sub, smul_sub, p.property.2, hd, hw]
      · change p.val.2 n - w n - d (h.symm p.val.1) n + d (h.symm p.val.1) n + w n = p.val.2 n
        abel
  let e := (isHomeomorph_iff_continuous_bijective.2 ⟨hK, hbij⟩).homeomorph K
  refine ⟨e, Subtype.ext (Prod.ext hx (funext fun n ↦ ?_))⟩
  change x.val.2 n + d x.val.1 n + (x'.val.2 n - x.val.2 n - d x.val.1 n) = x'.val.2 n
  abel

/-- A continuous choice of small real numbers over small points of the circle. -/
theorem exists_real_root : ∃ δ > 0, ∃ r : T → ℝ, ContinuousOn r (Metric.ball 0 δ) ∧ r 0 = 0 ∧
    ∀ a ∈ Metric.ball (0 : T) δ, ((r a : ℝ) : T) = a := by
  obtain ⟨e, he, heq⟩ := AddCircle.isLocalHomeomorph_coe (1 : ℝ) 0
  have h0 : e 0 = 0 := by rw [← heq]; exact AddCircle.coe_zero 1
  have h1 : (0 : T) ∈ e.target := h0 ▸ e.map_source he
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.1 e.open_target 0 h1
  refine ⟨δ, hδ, e.symm, e.continuousOn_symm.mono hsub, ?_, fun a ha ↦ ?_⟩
  · nth_rw 1 [← h0]
    exact e.left_inv he
  · have := e.right_inv (hsub ha)
    rwa [← heq] at this

/-- The tower over a connected compact strongly locally homogeneous space is homogeneous. -/
theorem exists_homeomorph_tower [CompactSpace Y] [T2Space Y] [ConnectedSpace Y]
    [StronglyLocallyHomogeneousSpace Y] (x x' : Tower φ) :
    ∃ K : Tower φ ≃ₜ Tower φ, K x = x' := by
  obtain ⟨δ, hδ, r, hr, hr0, hr1⟩ := exists_real_root
  have hloc (y : Y) : ∃ U, IsOpen U ∧ y ∈ U ∧ ∀ x x' : Tower φ, x.val.1 ∈ U → x'.val.1 ∈ U →
      ∃ K : Tower φ ≃ₜ Tower φ, K x = x' := by
    let W : Set Y := φ ⁻¹' Metric.ball (φ y) (δ / 2)
    have hW : IsOpen W := Metric.isOpen_ball.preimage φ.continuous
    obtain ⟨U, hU, hyU, hUW, h⟩ := StronglyLocallyHomogeneousSpace.out y W hW
      (Metric.mem_ball_self (half_pos hδ))
    refine ⟨U, hU, hyU, fun x x' hx hx' ↦ ?_⟩
    obtain ⟨k, hk, hk'⟩ := h _ hx _ hx'
    have h1 (z : Y) : φ (k z) - φ z ∈ Metric.ball (0 : T) δ := by
      rw [mem_ball_zero_iff, ← dist_eq_norm]
      by_cases hz : z ∈ U
      · have h2 : k z ∈ U := by
          by_contra h3
          exact h3 ((k.injective (hk' _ h3)).symm ▸ hz)
        have h4 : dist (φ (k z)) (φ y) < δ / 2 := hUW h2
        have h5 : dist (φ z) (φ y) < δ / 2 := hUW hz
        linarith [dist_triangle_right (φ (k z)) (φ z) (φ y)]
      · rw [hk' z hz, dist_self]
        exact hδ
    refine exists_homeomorph_of_real k ⟨fun z ↦ r (φ (k z) - φ z), ?_⟩ (fun z ↦ hr1 _ (h1 z))
      x x' hk
    exact hr.comp_continuous (by fun_prop) h1
  let P : Set Y := {y | ∀ z : Tower φ, z.val.1 = y → ∃ K : Tower φ ≃ₜ Tower φ, K x = z}
  have hP : IsClopen P := by
    constructor
    · refine ⟨isOpen_iff_mem_nhds.2 fun y hy ↦ ?_⟩
      obtain ⟨U, hU, hyU, h⟩ := hloc y
      refine Filter.mem_of_superset (hU.mem_nhds hyU) fun z hz hzP ↦ hy fun p hp ↦ ?_
      obtain ⟨τ, hτ⟩ := exists_mem_tower φ z
      obtain ⟨K, hK⟩ := hzP ⟨_, hτ⟩ rfl
      obtain ⟨L, hL⟩ := h ⟨_, hτ⟩ p hz (hp ▸ hyU)
      exact ⟨K.trans L, (congrArg L hK).trans hL⟩
    · refine isOpen_iff_mem_nhds.2 fun y hy ↦ ?_
      obtain ⟨U, hU, hyU, h⟩ := hloc y
      refine Filter.mem_of_superset (hU.mem_nhds hyU) fun z hz p hp ↦ ?_
      obtain ⟨τ, hτ⟩ := exists_mem_tower φ y
      obtain ⟨K, hK⟩ := hy ⟨_, hτ⟩ rfl
      obtain ⟨L, hL⟩ := h ⟨_, hτ⟩ p hyU (hp ▸ hz)
      exact ⟨K.trans L, (congrArg L hK).trans hL⟩
  have h1 : x.val.1 ∈ P := by
    obtain ⟨U, -, hU, h⟩ := hloc x.val.1
    exact fun z hz ↦ h x z hU (hz ▸ hU)
  exact (hP.eq_univ ⟨_, h1⟩).symm.subset (mem_univ x'.val.1) x' rfl

end TopologyByExample.OpenProblems.Resolved.EvenCovers
