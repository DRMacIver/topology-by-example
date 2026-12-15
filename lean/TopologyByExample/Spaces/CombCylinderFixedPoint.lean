/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Fixed points on the comb cylinder and the rigid compact comb attachment

We approximate the identity on the comb by maps from the entire square into the comb.
Collapse the tail of the teeth onto the limit tooth. Around each remaining tooth, first
lower the image to the base, then move it along the base and finally raise it on the
new tooth. Taking the product with the identity on the interval gives approximate
retractions from the cube. Brouwer's theorem and compactness give a fixed point on the
comb cylinder, the product of the comb and the unit interval, and the rigid attachment
theorem carries this to the rigid compact comb attachment.

## Main results

* `TopologyByExample.CombSpace.combCylinder_fixedPointProperty`: every continuous self-map of
  the comb times the unit interval has a fixed point.
* `TopologyByExample.Spaces.RigidCompactCombAttachment.fixedPointProperty`: the rigid compact
  comb attachment has the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.CombSpace

/-- The square map will be `(x, y) ↦ (u x, v x * y)`. Its horizontal error is small, and
it preserves heights on the tail and on a specified finite set of other teeth. -/
private theorem flatten {ε : ℝ} (hε : 0 < ε) {s : Set ℝ} (hs : s.Finite)
    (ht : s ⊆ teeth ∩ Ioi (ε / 4)) :
    ∃ u v : ℝ → ℝ, Continuous u ∧ Continuous v ∧
      ∀ x ∈ Icc (0 : ℝ) 1, u x ∈ Icc (0 : ℝ) 1 ∧ v x ∈ Icc (0 : ℝ) 1 ∧
        |u x - x| < ε ∧ (v x = 0 ∨ u x ∈ teeth) ∧ (x ≤ ε / 4 ∨ x ∈ s → v x = 1) := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    -- All teeth up to ε / 4 slide to the limit tooth without losing height.
    -- The next two strips lower the height to zero and restore the horizontal coordinate.
    let D (x : ℝ) := 4 * x / ε
    refine ⟨fun x ↦ min x (max 0 (D x - 2)), fun x ↦ max 0 (min 1 (2 - D x)),
      by unfold D; fun_prop, by unfold D; fun_prop, ?_⟩
    intro x hx
    have hsmall : x ≤ ε / 4 → D x ≤ 1 := fun h ↦ (div_le_iff₀ hε).2 (by linarith)
    have hlarge : ε ≤ x → 4 ≤ D x := fun h ↦ (le_div_iff₀ hε).2 (by linarith)
    simp only [mem_Icc, abs_lt, notMem_empty, or_false] at hx ⊢
    have := zero_mem_teeth
    grind
  | @insert t s hts hs ih =>
    obtain ⟨u, v, hu, hv, h⟩ := ih ((subset_insert t s).trans ht)
    obtain ⟨htm, hta⟩ := ht (mem_insert t s)
    obtain ⟨ht0, ht1⟩ := teeth_subset_Icc htm
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp
      (hs.isClosed.isOpen_compl.inter isOpen_Ioi) t ⟨hts, hta⟩
    let δ := min r ε
    have hd : 0 < δ := lt_min hr hε
    -- Work in a small interval about t that misses the teeth already treated.
    -- In normalized distance D ≥ 3 the old map is unchanged. Moving inwards,
    -- D = 3 to 2 lowers the height to zero, D = 2 to 1 clamps the abscissa to t,
    -- and D = 1 to 0 raises the height on the new tooth.
    let D (x : ℝ) := 3 * |x - t| / δ
    let w (x : ℝ) := max 0 (D x - 1)
    refine ⟨fun x ↦ max (t - w x) (min (t + w x) (u x)),
      fun x ↦ max (1 - D x) (min (v x) (max 0 (D x - 2))),
      by unfold w D; fun_prop, by unfold D; fun_prop, ?_⟩
    intro x hx
    obtain ⟨hu', hv', he, htooth, hfix⟩ := h x hx
    have hD : 0 ≤ D x := by unfold D; positivity
    have hcenter : x = t → D x = 0 := by rintro rfl; simp [D]
    have hnear : D x < 3 → |x - t| < ε ∧ ¬ (x ≤ ε / 4 ∨ x ∈ s) := by
      intro hlt
      have hdist : |x - t| < δ := by linarith [(div_lt_iff₀ hd).1 hlt]
      obtain ⟨hxs, hx'⟩ := hball (show x ∈ Metric.ball t r by
        rw [Metric.mem_ball, Real.dist_eq]
        exact hdist.trans_le (min_le_left _ _))
      exact ⟨hdist.trans_le (min_le_right _ _), not_or.mpr ⟨not_le.mpr hx', hxs⟩⟩
    simp only [mem_Icc, abs_lt, mem_insert_iff, w] at hx hu' hv' he hnear ⊢
    by_cases hfar : 3 ≤ D x
    · grind
    · specialize hnear (not_le.mp hfar)
      grind

private theorem finite_large_teeth {ε : ℝ} (hε : 0 < ε) :
    (teeth ∩ Ioi (ε / 4)).Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds
      (show (0 : ℝ) < ε / 4 by positivity)))
  apply ((finite_Iio N).image (fun n : ℕ ↦ 1 / ((n : ℝ) + 1))).subset
  rintro x ⟨hx, hlarge⟩
  rcases hx with rfl | ⟨n, rfl⟩
  · exact absurd (show ε / 4 < 0 from hlarge) (by linarith)
  · exact ⟨n, lt_of_not_ge (fun hn ↦ (not_lt_of_ge (hN n hn).le) hlarge), rfl⟩

private abbrev Cylinder := CombSpace × unitInterval
private abbrev Cube := Fin 3 → unitInterval

private theorem bounds (p : CombSpace) :
    p.val.1 ∈ Icc (0 : ℝ) 1 ∧ p.val.2 ∈ Icc (0 : ℝ) 1 := by
  rcases p.property with ⟨hx, hy⟩ | ⟨hx, hy⟩
  · exact ⟨hx, (mem_singleton_iff.mp hy).symm ▸ left_mem_Icc.mpr zero_le_one⟩
  · exact ⟨teeth_subset_Icc hx, hy⟩

private def embed (p : Cylinder) : Cube :=
  ![⟨p.1.val.1, (bounds p.1).1⟩, ⟨p.1.val.2, (bounds p.1).2⟩, p.2]

private theorem continuous_embed : Continuous embed := by
  apply continuous_pi
  intro i
  fin_cases i
  · exact ((continuous_fst.comp continuous_subtypeVal).comp continuous_fst).subtype_mk _
  · exact ((continuous_snd.comp continuous_subtypeVal).comp continuous_fst).subtype_mk _
  · exact continuous_snd

private theorem approximate {ε : ℝ} (hε : 0 < ε) :
    ∃ r : Cube → Cylinder, Continuous r ∧ ∀ p, dist (r (embed p)) p < ε := by
  obtain ⟨u, v, hu, hv, h⟩ := flatten hε (finite_large_teeth hε) Subset.rfl
  have hmem (x y : unitInterval) : (u x, v x * y.val) ∈ comb := by
    obtain ⟨hx, hvx, _, ht, _⟩ := h x x.property
    rcases ht with h0 | ht
    · exact Or.inl ⟨hx, mem_singleton_iff.mpr (by simp [h0])⟩
    · exact Or.inr ⟨ht, mul_nonneg hvx.1 y.property.1,
        (mul_le_of_le_one_left y.property.1 hvx.2).trans y.property.2⟩
  let r : Cube → Cylinder := fun z ↦
    (⟨(u (z 0), v (z 0) * (z 1).val), hmem (z 0) (z 1)⟩, z 2)
  refine ⟨r, by unfold r; fun_prop, ?_⟩
  intro p
  obtain ⟨_, _, he, _, hfix⟩ := h _ (bounds p.1).1
  have hy : v p.1.val.1 * p.1.val.2 = p.1.val.2 := by
    rcases p.1.property with ⟨_, hy⟩ | ⟨hx, _⟩
    · rw [mem_singleton_iff.mp hy, mul_zero]
    · rcases le_or_gt p.1.val.1 (ε / 4) with hl | hl
      · rw [hfix (Or.inl hl), one_mul]
      · rw [hfix (Or.inr ⟨hx, hl⟩), one_mul]
  rw [Prod.dist_eq, Subtype.dist_eq, Prod.dist_eq]
  change max (max (dist (u p.1.val.1) p.1.val.1)
    (dist (v p.1.val.1 * p.1.val.2) p.1.val.2)) (dist p.2 p.2) < ε
  rw [hy, dist_self, dist_self, Real.dist_eq]
  exact max_lt (max_lt he hε) hε

/-- Every continuous self-map of the comb times the unit interval has a fixed point. -/
theorem combCylinder_fixedPointProperty : FixedPointProperty (CombSpace × unitInterval) := by
  refine ⟨fun f hf ↦ ?_⟩
  -- A positive minimum displacement would be contradicted by a cube fixed point
  -- for an approximation finer than that minimum.
  obtain ⟨p, _, hp⟩ := isCompact_univ.exists_isMinOn
    (show (univ : Set Cylinder).Nonempty from ⟨(origin, 0), mem_univ _⟩)
    (continuous_id.dist hf).continuousOn
  refine ⟨p, ?_⟩
  by_contra hne
  obtain ⟨r, hr, he⟩ := approximate (dist_pos.mpr (Ne.symm hne))
  obtain ⟨z, hz⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval 3).out
    (embed ∘ f ∘ r) (continuous_embed.comp (hf.comp hr))
  change embed (f (r z)) = z at hz
  have hlt := he (f (r z))
  rw [hz] at hlt
  exact hlt.not_ge (hp (mem_univ (r z)))

end TopologyByExample.CombSpace

namespace TopologyByExample.Spaces.RigidCompactCombAttachment

/-- The rigid compact comb attachment has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty Space := by
  let : FixedPointProperty (CombSpace × unitInterval) := CombSpace.combCylinder_fixedPointProperty
  exact RigidAttachment.fixedPointProperty (d := combProdDenseSeq)

end TopologyByExample.Spaces.RigidCompactCombAttachment
