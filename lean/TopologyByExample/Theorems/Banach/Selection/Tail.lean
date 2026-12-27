/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Convex.Basic
public import Mathlib.Topology.Semicontinuity.Hemicontinuity

/-!
# Closed convex fields with arbitrarily accurate constant selections

Over a linearly ordered index set, impose tail support on a vector in
ℓ¹ and keep its total sum positive by a closed convex constraint on
the sum and one more scalar. The scalar can go to infinity while the
tail mass tends to zero. This supplies constant approximate selections,
but an exact selection cannot be eventually constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped lp

namespace TopologyByExample.Banach.TailSelection

variable {ι : Type*} [LinearOrder ι]

/-- A closed convex field of vectors supported in tails, with an extra
real coordinate allowing arbitrarily small positive mass. -/
def field (i : ι) : Set (ℝ × ℓ¹(ι, ℝ)) :=
  {p | (∀ j < i, p.2 j = 0) ∧ ∀ r : ℝ, 2 * r ≤ p.1 + r ^ 2 * lp.tsumCLM ℝ ι ℝ p.2}

/-- The fibres decrease along the index order. -/
theorem antitone_field : Antitone (field (ι := ι)) :=
  fun _ _ hij _ hp ↦ ⟨fun _ hj ↦ hp.1 _ (hj.trans_le hij), hp.2⟩

/-- On a space with open initial segments the tail field is lower hemicontinuous. -/
theorem lowerHemicontinuous_field [TopologicalSpace ι] (ho : ∀ i : ι, IsOpen (Iic i)) :
    LowerHemicontinuous (field (ι := ι)) := by
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
  intro U _
  rw [isOpen_iff_forall_mem_open]
  rintro i ⟨p, hp, hu⟩
  exact ⟨Iic i, fun _ hj ↦ ⟨p, antitone_field hj hp, hu⟩, ho i, le_rfl⟩

/-- The fibres are intersections of closed hyperplanes and half-spaces. -/
theorem isClosed_field (i : ι) : IsClosed (field i) := by
  change IsClosed ({p : ℝ × ℓ¹(ι, ℝ) | ∀ j < i, p.2 j = 0} ∩
    {p | ∀ r : ℝ, 2 * r ≤ p.1 + r ^ 2 * lp.tsumCLM ℝ ι ℝ p.2})
  simp only [ofPred_forall]
  refine IsClosed.inter (isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ ?_)
    (isClosed_iInter fun r ↦ ?_)
  · exact isClosed_eq
      ((lp.evalCLM ℝ (fun _ : ι ↦ ℝ) 1 j).continuous.comp continuous_snd) continuous_const
  · exact isClosed_le continuous_const (continuous_fst.add
      (continuous_const.mul ((lp.tsumCLM ℝ ι ℝ).continuous.comp continuous_snd)))

theorem convex_field (i : ι) : Convex ℝ (field i) := by
  intro p hp q hq a b ha hb hab
  constructor
  · intro j hj
    change a • p.2 j + b • q.2 j = 0
    rw [hp.1 j hj, hq.1 j hj, smul_zero, smul_zero, add_zero]
  · intro r
    let L := lp.tsumCLM ℝ ι ℝ
    change 2 * r ≤ a * p.1 + b * q.1 + r ^ 2 * L (a • p.2 + b • q.2)
    rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    calc
      _ = a * (2 * r) + b * (2 * r) := by rw [← add_mul, hab, one_mul]
      _ ≤ a * (p.1 + r ^ 2 * L p.2) + b * (q.1 + r ^ 2 * L q.2) :=
        add_le_add (mul_le_mul_of_nonneg_left (hp.2 r) ha)
          (mul_le_mul_of_nonneg_left (hq.2 r) hb)
      _ = _ := by ring

/-- One atom of mass `δ` is feasible with scalar `1 / δ`. -/
theorem single_mem_field (i : ι) {δ : ℝ} (hδ : 0 < δ) :
    (δ⁻¹, lp.single 1 i δ) ∈ field i := by
  constructor
  · intro j hj
    exact Pi.single_eq_of_ne hj.ne _
  · intro r
    have he : lp.tsumCLM ℝ ι ℝ (lp.single 1 i δ) = δ := by
      change ∑' j, (lp.single 1 i δ : ℓ¹(ι, ℝ)) j = δ
      rw [tsum_eq_single i]
      · exact Pi.single_eq_same _ _
      · exact fun j hj ↦ Pi.single_eq_of_ne hj _
    change 2 * r ≤ δ⁻¹ + r ^ 2 * lp.tsumCLM ℝ ι ℝ (lp.single 1 i δ)
    rw [he, ← mul_le_mul_iff_right₀ hδ, mul_add, mul_inv_cancel₀ hδ.ne']
    nlinarith [sq_nonneg (δ * r - 1)]

theorem nonempty_field (i : ι) : (field i).Nonempty :=
  ⟨_, single_mem_field i zero_lt_one⟩

/-- Every positive error allows a single constant approximation over
the entire index set. -/
theorem exists_constant_approximation {ε : ℝ} (hε : 0 < ε) :
    ∃ p : ℝ × ℓ¹(ι, ℝ), ∀ i, ∃ q ∈ field i, dist p q < ε := by
  refine ⟨((ε / 2)⁻¹, 0), fun i ↦ ⟨_, single_mem_field i (half_pos hε), ?_⟩⟩
  rw [Prod.dist_eq, dist_self, dist_zero_left, lp.norm_single zero_lt_one,
    Real.norm_eq_abs, abs_of_pos (half_pos hε)]
  exact max_lt hε (half_lt_self hε)

/-- No exact selection can be constant on a final segment. -/
theorem not_eventually_constant [NoMaxOrder ι] {g : ι → ℝ × ℓ¹(ι, ℝ)}
    (h : ∀ i, g i ∈ field i) (i : ι) (he : ∀ j ≥ i, g j = g i) : False := by
  have hz : (g i).2 = 0 := by
    ext j
    obtain ⟨k, hk⟩ := exists_gt (max i j)
    rw [← he k ((le_max_left _ _).trans hk.le)]
    exact (h k).1 j ((le_max_right _ _).trans_lt hk)
  have hb := (h i).2 ((g i).1 / 2 + 1)
  rw [hz, map_zero, mul_zero, add_zero] at hb
  linarith

end TopologyByExample.Banach.TailSelection
