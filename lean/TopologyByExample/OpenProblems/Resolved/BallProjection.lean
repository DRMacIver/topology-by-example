/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# A zero-dimensional Polish space with no Ball-continuous selection

A compatible metric can make projection onto the real line send every
closed ball onto a closed ball of the same radius. The fibres then give a
continuous family in the Ball hyperspace, precluding a selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Filter Topology TopologicalSpace Metric
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.BallProjection

noncomputable section

private def q (i : ℕ) : ℝ := ((Denumerable.eqv ℚ).symm i : ℚ)
private def r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem rp (n : ℕ) : 0 < r n := by unfold r; positivity

private theorem ra : Antitone r := fun i j hij ↦ by
  unfold r
  exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hij)

private theorem small : Tendsto (fun n ↦ r n + r n) atTop (𝓝 0) := by
  have h : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  simpa using h.add h

private def allowed : Set (ℝ × (ℕ → ℕ)) := {p | ∀ n, dist p.1 (q (p.2 n)) < r n}

private abbrev X := ↥allowed

private def π (x : X) : ℝ := x.val.1
private def label (x : X) (n : ℕ) : ℕ := x.val.2 n
private def height (x : X) (n : ℕ) : ℝ := r n - dist (π x) (q (label x n))

private theorem height_pos (x : X) (n : ℕ) : 0 < height x n := sub_pos.mpr (x.property n)

private theorem height_le (x : X) (n : ℕ) : height x n ≤ r n :=
  sub_le_self _ dist_nonneg

private theorem π_cont : Continuous π := continuous_fst.comp continuous_subtypeVal

private theorem label_cont (n : ℕ) : Continuous fun x : X ↦ label x n :=
  (continuous_apply n).comp (continuous_snd.comp continuous_subtypeVal)

private theorem polish : PolishSpace X := by
  apply IsGδ.polishSpace
  have he : allowed = ⋂ n, {p : ℝ × (ℕ → ℕ) | dist p.1 (q (p.2 n)) < r n} := by
    ext p
    simp [allowed]
  rw [he]
  exact IsGδ.iInter fun n ↦ (isOpen_lt (continuous_fst.dist
    ((show Continuous q from continuous_of_discreteTopology).comp
      ((continuous_apply n).comp continuous_snd)))
    continuous_const).isGδ

private def cylinder (x : X) (n : ℕ) : Set X :=
  ⋂ i ∈ Iic n, {y : X | label y i = label x i}

private theorem cylinder_clopen (x : X) (n : ℕ) : IsClopen (cylinder x n) :=
  (finite_Iic n).isClopen_biInter fun i _ ↦
    (isClopen_discrete {label x i}).preimage (label_cont i)

private theorem cylinder_self (x : X) (n : ℕ) : x ∈ cylinder x n :=
  mem_iInter₂.mpr fun _ _ ↦ rfl

private theorem cylinder_dist {x y : X} {n : ℕ} (h : y ∈ cylinder x n) :
    dist (π y) (π x) ≤ r n + r n := by
  have he : label y n = label x n := mem_iInter₂.mp h n self_mem_Iic
  have hy : dist (π y) (q (label y n)) < r n := y.property n
  rw [he] at hy
  exact (dist_triangle_right _ _ (q (label x n))).trans (add_le_add hy.le (x.property n).le)

private theorem cylinder_basis {U : Set X} (h : IsOpen U) (x : X) (hx : x ∈ U) :
    ∃ n, cylinder x n ⊆ U := by
  by_contra! hn
  choose y hy hU using fun n ↦ not_subset.mp (hn n)
  have hπ : Tendsto (fun n ↦ π (y n)) atTop (𝓝 (π x)) :=
    tendsto_iff_dist_tendsto_zero.mpr (squeeze_zero (fun _ ↦ dist_nonneg)
      (fun n ↦ cylinder_dist (hy n)) small)
  have hl : Tendsto (fun n ↦ label (y n)) atTop (𝓝 (label x)) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    exact (eventually_ge_atTop i).mono fun n hn ↦
      Eq.symm (show label (y n) i = label x i from mem_iInter₂.mp (hy n) i hn)
  have ht : Tendsto y atTop (𝓝 x) := tendsto_subtype_rng.mpr (hπ.prodMk_nhds hl)
  obtain ⟨n, hm⟩ := (ht.eventually (h.eventually_mem hx)).exists
  exact hU n hm

private theorem dim : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) ?_
  intro x U hx hu
  obtain ⟨n, hn⟩ := cylinder_basis hu x hx
  exact ⟨_, cylinder_clopen x n, cylinder_self x n, hn⟩

private def costs (x y : X) : Set ℝ :=
  insert (dist (π x) (π y)) {t | ∃ n, label x n ≠ label y n ∧
    (t = height x n ∨ t = height y n)}

private def ρ (x y : X) : ℝ := sSup (costs x y)

private theorem cost_le {x y : X} {t : ℝ} (h : t ∈ costs x y) : t ≤ ρ x y := by
  refine le_csSup ⟨max (dist (π x) (π y)) (r 0), ?_⟩ h
  rintro _ (rfl | ⟨n, -, rfl | rfl⟩)
  · exact le_max_left _ _
  · exact (height_le x n).trans ((ra (Nat.zero_le n)).trans (le_max_right _ _))
  · exact (height_le y n).trans ((ra (Nat.zero_le n)).trans (le_max_right _ _))

private theorem π_le (x y : X) : dist (π x) (π y) ≤ ρ x y := cost_le (Or.inl rfl)

private theorem label_le {x y : X} {n : ℕ} (h : label x n ≠ label y n) :
    height x n ≤ ρ x y ∧ height y n ≤ ρ x y :=
  ⟨cost_le (Or.inr ⟨n, h, Or.inl rfl⟩), cost_le (Or.inr ⟨n, h, Or.inr rfl⟩)⟩

private theorem ρ_le {x y : X} {d : ℝ} (h : dist (π x) (π y) ≤ d)
    (hl : ∀ n, label x n ≠ label y n → height x n ≤ d ∧ height y n ≤ d) : ρ x y ≤ d := by
  refine csSup_le ⟨_, Or.inl rfl⟩ ?_
  rintro _ (rfl | ⟨n, hn, rfl | rfl⟩)
  · exact h
  · exact (hl n hn).1
  · exact (hl n hn).2

private theorem ρ_nonneg (x y : X) : 0 ≤ ρ x y := dist_nonneg.trans (π_le _ _)

private theorem ρ_self (x : X) : ρ x x = 0 :=
  le_antisymm (ρ_le (dist_self _).le fun _ h ↦ (h rfl).elim) (ρ_nonneg _ _)

private theorem ρ_comm (x y : X) : ρ x y = ρ y x := by
  suffices ∀ x y, ρ x y ≤ ρ y x from le_antisymm (this x y) (this y x)
  intro a b
  exact ρ_le ((dist_comm _ _).le.trans (π_le b a)) fun _ h ↦ (label_le h.symm).symm

private theorem transfer {x y : X} {n : ℕ} (h : label x n = label y n) :
    height x n ≤ ρ x y + height y n := by
  unfold height
  rw [h]
  linarith [dist_triangle_left (π y) (q (label y n)) (π x), π_le x y,
    dist_comm (π y) (π x)]

private theorem ρ_triangle (x y z : X) : ρ x z ≤ ρ x y + ρ y z := by
  refine ρ_le ((dist_triangle _ (π y) _).trans (add_le_add (π_le x y) (π_le y z))) ?_
  intro n hn
  constructor
  · by_cases h : label x n = label y n
    · exact (transfer h).trans (by gcongr; exact (label_le (h ▸ hn : label y n ≠ label z n)).1)
    · exact (label_le h).1.trans (le_add_of_nonneg_right (ρ_nonneg _ _))
  · by_cases h : label y n = label z n
    · have he : label x n ≠ label y n := fun e ↦ hn (e.trans h)
      linarith [transfer h.symm, ρ_comm z y, (label_le he).2]
    · exact (label_le h).2.trans (le_add_of_nonneg_left (ρ_nonneg _ _))

private theorem ρ_eq (x y : X) (h : ρ x y = 0) : x = y := by
  apply Subtype.ext
  refine Prod.ext (dist_le_zero.mp ((π_le x y).trans h.le)) (funext fun n ↦ ?_)
  change label x n = label y n
  by_contra hh
  exact (height_pos x n).not_ge ((label_le hh).1.trans h.le)

private theorem compatible (U : Set X) :
    IsOpen U ↔ ∀ x ∈ U, ∃ ε > 0, ∀ y, ρ x y < ε → y ∈ U := by
  constructor
  · intro h x hx
    obtain ⟨n, hn⟩ := cylinder_basis h x hx
    obtain ⟨i, _, hi⟩ := (Finset.Iic n).exists_min_image (height x) ⟨n, Finset.mem_Iic.mpr le_rfl⟩
    refine ⟨_, height_pos x i, fun y hy ↦ hn (mem_iInter₂.mpr fun j hj ↦ ?_)⟩
    change label y j = label x j
    by_contra he
    exact hy.not_ge ((hi j (Finset.mem_Iic.mpr hj)).trans (label_le (Ne.symm he)).1)
  · intro h
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨ε, hε, hsub⟩ := h x hx
    obtain ⟨n, hn⟩ := (small.eventually (gt_mem_nhds hε)).exists
    refine mem_of_superset ((cylinder_clopen x n).isOpen.mem_nhds (cylinder_self x n))
      fun y hy ↦ hsub y (lt_of_le_of_lt ?_ hn)
    refine ρ_le ((dist_comm _ _).le.trans (cylinder_dist hy)) ?_
    intro i hi
    have hni : n ≤ i := le_of_not_gt fun hh ↦
      hi (Eq.symm (show label y i = label x i from mem_iInter₂.mp hy i hh.le))
    have hle := (ra hni).trans (le_add_of_nonneg_right (rp n).le)
    exact ⟨(height_le x _).trans hle, (height_le y _).trans hle⟩

@[instance_reducible] private def metric : MetricSpace X :=
  MetricSpace.ofDistTopology ρ ρ_self ρ_comm ρ_triangle compatible ρ_eq


private theorem fresh (t : ℝ) (n : ℕ) {d : ℝ} (hd : 0 < d) :
    ∃ j : ℕ, dist t (q j) < r n ∧ r n - dist t (q j) ≤ d := by
  obtain ⟨u, hu, hv⟩ := exists_rat_btwn
    (show max t (t + r n - d) < t + r n from
      max_lt (lt_add_of_pos_right t (rp n)) (sub_lt_self _ hd))
  have he : q (Denumerable.eqv ℚ u) = (u : ℝ) := by simp [q]
  obtain ⟨h₁, h₂⟩ := max_lt_iff.mp hu
  refine ⟨Denumerable.eqv ℚ u, ?_⟩
  rw [he, Real.dist_eq, abs_of_neg (sub_neg.mpr h₁)]
  constructor <;> linarith

private theorem onto : Surjective π := by
  intro t
  choose j hj _ using fun n ↦ fresh t n one_pos
  exact ⟨⟨(t, j), hj⟩, rfl⟩

private theorem lift (x : X) (t : ℝ) : ∃ y, π y = t ∧ ρ x y ≤ dist (π x) t := by
  by_cases he : π x = t
  · exact ⟨x, he, (ρ_self x).le.trans dist_nonneg⟩
  have hd := dist_pos.mpr he
  have h (n : ℕ) : ∃ j, dist t (q j) < r n ∧
      (label x n ≠ j → height x n ≤ dist (π x) t ∧ r n - dist t (q j) ≤ dist (π x) t) := by
    by_cases hc : dist t (q (label x n)) < r n
    · exact ⟨_, hc, fun h ↦ (h rfl).elim⟩
    obtain ⟨j, hj, hj'⟩ := fresh t n hd
    refine ⟨j, hj, fun _ ↦ ⟨?_, hj'⟩⟩
    unfold height
    linarith [dist_triangle_left t (q (label x n)) (π x), dist_comm t (π x)]
  choose j hj hj' using h
  let y : X := ⟨(t, j), hj⟩
  exact ⟨y, rfl, ρ_le le_rfl hj'⟩

private def fibre (t : ℝ) : VietorisHyperspace X :=
  ⟨π ⁻¹' {t}, isClosed_singleton.preimage π_cont, onto t⟩

local instance : MetricSpace X := metric

private theorem continuous_fibre :
    @Continuous ℝ (VietorisHyperspace X) _ (ballHyperTopology X) fibre := by
  apply continuous_generateFrom_iff.mpr
  rintro _ (⟨U, hu, rfl⟩ | ⟨U, -, ⟨m, c, R, -, he⟩, rfl⟩)
  · apply Metric.isOpen_iff.mpr
    rintro t ⟨x, hxt, hx⟩
    change π x = t at hxt
    obtain ⟨ε, hε, hsub⟩ := (compatible U).mp hu x hx
    refine ⟨ε, hε, fun s hs ↦ ?_⟩
    obtain ⟨y, hy, hd⟩ := lift x s
    rw [hxt, dist_comm] at hd
    exact ⟨y, hy, hsub y (hd.trans_lt hs)⟩
  · have H : (fibre ⁻¹' {F : VietorisHyperspace X | F.val ⊆ U}) =
        ⋂ i, {t : ℝ | R i < dist (π (c i)) t} := by
      ext t
      rw [mem_iInter]
      constructor
      · intro h i
        obtain ⟨y, hy, hd⟩ := lift (c i) t
        change R i < dist (π (c i)) t
        by_contra! hn
        have hyu : y ∈ Uᶜ := by
          rw [he]
          refine mem_iUnion.mpr ⟨i, ?_⟩
          change dist y (c i) ≤ R i
          rw [dist_comm]
          exact hd.trans hn
        exact hyu (h hy)
      · intro h y hy
        change π y = t at hy
        by_contra hn
        have hnu : y ∈ Uᶜ := hn
        rw [he] at hnu
        obtain ⟨i, hi⟩ := mem_iUnion.mp hnu
        have h' := π_le y (c i)
        rw [hy, dist_comm] at h'
        exact (h i).not_ge (h'.trans hi)
    rw [H]
    exact isOpen_iInter_of_finite fun _ ↦ isOpen_lt continuous_const
      (continuous_const.dist continuous_id)

/-- On a zero-dimensional Polish space a compatible metric may rule out every
continuous selection for the Ball topology. -/
public theorem op4090 : ¬ GutevZeroDimPolishEveryMetricBallSelection := by
  intro h
  obtain ⟨s, hs, hm⟩ := h X dim polish
  let f : ℝ → X := fun t ↦ s (fibre t)
  let : TopologicalSpace (VietorisHyperspace X) := ballHyperTopology X
  have hf : Continuous f := hs.comp continuous_fibre
  have hπ (t : ℝ) : π (f t) = t := hm (fibre t)
  have he : label (f 0) 0 = label (f 3) 0 :=
    ((label_cont 0).comp hf).isConst_of_preconnectedSpace 0 3
  have h₁ : dist (π (f 0)) (q (label (f 0) 0)) < r 0 := (f 0).property 0
  have h₂ : dist (π (f 3)) (q (label (f 3) 0)) < r 0 := (f 3).property 0
  rw [he, hπ] at h₁
  rw [hπ] at h₂
  have H := (dist_triangle_right _ _ _).trans_lt (add_lt_add h₁ h₂)
  norm_num [Real.dist_eq, r] at H

end

end TopologyByExample.OpenProblems.Resolved.BallProjection
