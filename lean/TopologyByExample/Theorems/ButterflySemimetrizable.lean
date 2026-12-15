/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Develop

/-!
# The butterfly space is semimetrizable and monotonically normal

The balls `sball n p` form symmetric neighbourhood bases.  At a point `(x, 0)` of the axis the
ball of index `n` is the bow-tie of size `1 / (n + 1)`; at a point `q` off the axis it is the
set of points off the axis at distance below `1 / (n + 1)`, together with the axis points whose
bow-tie of that size contains `q`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatV2

open Butterfly

/-- The symmetric ball of index `n` about a point of the butterfly space. -/
def sball (n : ℕ) (p : Butterfly) : Set Butterfly :=
  {p' | (p.toPlane.2 = 0 ∧ p' ∈ wings p.toPlane.1 (1 / ((n : ℝ) + 1))) ∨
    (p'.toPlane.2 = 0 ∧ p ∈ wings p'.toPlane.1 (1 / ((n : ℝ) + 1))) ∨ p = p' ∨
    (0 < p.toPlane.2 ∧ 0 < p'.toPlane.2 ∧ dist p.toPlane p'.toPlane < 1 / ((n : ℝ) + 1))}

theorem sball_symm {n : ℕ} {p p' : Butterfly} (h : p' ∈ sball n p) : p ∈ sball n p' := by
  rcases h with h | h | h | h
  · exact Or.inr (Or.inl h)
  · exact Or.inl h
  · exact Or.inr (Or.inr (Or.inl h.symm))
  · exact Or.inr (Or.inr (Or.inr ⟨h.2.1, h.1, by rw [dist_comm]; exact h.2.2⟩))

theorem mem_sball_self (n : ℕ) (p : Butterfly) : p ∈ sball n p :=
  Or.inr (Or.inr (Or.inl rfl))

theorem inv_succ_pos (n : ℕ) : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity

theorem inv_succ_le_one (n : ℕ) : 1 / ((n : ℝ) + 1) ≤ 1 := by
  rw [div_le_one (by positivity)]
  linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

/-- The ball at a point of the axis is the bow-tie. -/
theorem sball_axisPt (n : ℕ) (x : ℝ) :
    sball n (axisPt x) = insert (axisPt x) (wings x (1 / ((n : ℝ) + 1))) := by
  set ε := 1 / ((n : ℝ) + 1) with hε
  ext p
  simp only [sball, mem_ofPred_eq, mem_insert_iff, toPlane_axisPt]
  constructor
  · rintro (⟨-, h⟩ | ⟨h0, h⟩ | h | ⟨h, -⟩)
    · exact Or.inr h
    · by_cases hp : p = axisPt x
      · exact Or.inl hp
      · refine Or.inr ?_
        obtain ⟨h1, h2⟩ := h
        have ha : p = axisPt p.toPlane.1 := eq_axisPt h0
        have : 0 < |p.toPlane.1 - x| := by
          rcases (abs_nonneg (p.toPlane.1 - x)).eq_or_lt with h' | h'
          · exfalso
            apply hp
            have : p.toPlane.1 = x := sub_eq_zero.1 (abs_eq_zero.1 h'.symm)
            rw [ha, this]
          · exact h'
        simp only [toPlane_axisPt] at h1 h2
        refine ⟨by rwa [abs_sub_comm], ?_⟩
        rw [h0, ← abs_sub_comm]
        exact mul_pos (inv_succ_pos n) (by rwa [abs_sub_comm])
    · exact Or.inl h.symm
    · exact absurd h (lt_irrefl _)
  · rintro (rfl | h)
    · exact Or.inr (Or.inr (Or.inl rfl))
    · exact Or.inl ⟨by simp, h⟩

theorem sball_mem_nhds (n : ℕ) (p : Butterfly) : sball n p ∈ 𝓝 p := by
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    rw [sball_axisPt]
    exact (isOpen_insert_wings x (inv_succ_pos n)).mem_nhds (mem_insert _ _)
  · have hp : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    let V : Set (ℝ × ℝ) := {z | 0 < z.2 ∧ dist p.toPlane z < 1 / ((n : ℝ) + 1)}
    have hVo : IsOpen V := (isOpen_lt continuous_const continuous_snd).inter
      (isOpen_lt (continuous_const.dist continuous_id) continuous_const)
    have hVpos : ∀ q ∈ V, 0 < q.2 := fun q hq ↦ hq.1
    have hpV : p.toPlane ∈ V := ⟨hp, by simpa using inv_succ_pos n⟩
    refine mem_of_superset ((isOpen_preimage_toPlane hVo hVpos).mem_nhds hpV) fun p' hp' ↦ ?_
    exact Or.inr (Or.inr (Or.inr ⟨hp, hp'.1, hp'.2⟩))

theorem exists_sball_subset {p : Butterfly} {U : Set Butterfly} (hU : U ∈ 𝓝 p) :
    ∃ n, sball n p ⊆ U := by
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨ε, hε, hsub⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp hU
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨n, ?_⟩
    rw [sball_axisPt]
    exact (insert_subset_insert (wings_mono (by exact_mod_cast hn.le))).trans hsub
  · have hp : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    rw [nhds_of_pos hp] at hU
    obtain ⟨V, hV, hVU⟩ := mem_comap.mp hU
    obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hV
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    refine ⟨n, fun p' hp' ↦ hVU (hball ?_)⟩
    rcases hp' with ⟨h0, -⟩ | ⟨h0, h2⟩ | rfl | ⟨-, -, hd⟩
    · exact absurd h0 h
    · -- an axis point whose bow-tie contains `p`
      rw [Metric.mem_ball, dist_comm, Prod.dist_eq]
      have hε1 := inv_succ_le_one n
      refine lt_of_lt_of_le (max_lt ?_ ?_) hn.le
      · simpa [Real.dist_eq] using h2.1
      · have h0' : p'.toPlane.2 = 0 := h0
        have hy : p.toPlane.2 < 1 / ((n : ℝ) + 1) * |p.toPlane.1 - p'.toPlane.1| := h2.2
        have hx : |p.toPlane.1 - p'.toPlane.1| < 1 / ((n : ℝ) + 1) := h2.1
        rw [Real.dist_eq, h0', sub_zero, abs_of_nonneg p.snd_nonneg]
        nlinarith [inv_succ_pos n, abs_nonneg (p.toPlane.1 - p'.toPlane.1)]
    · exact Metric.mem_ball_self hr
    · exact Metric.mem_ball.mpr (lt_of_lt_of_le (by rwa [dist_comm]) hn.le)

/-- **The butterfly space is semimetrizable.** -/
theorem semi_butterfly : Develop.Semi Butterfly :=
  ⟨inferInstance, sball, fun _ _ _ h ↦ sball_symm h, fun p ↦
    ⟨fun U ↦ ⟨fun hU ↦ by simpa using exists_sball_subset hU,
      fun ⟨n, _, hn⟩ ↦ mem_of_superset (sball_mem_nhds n p) hn⟩⟩⟩

/-! ### Monotone normality -/

theorem exists_scale {p : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hp : p ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 ∧
      (p.toPlane.2 = 0 → insert (axisPt p.toPlane.1) (wings p.toPlane.1 ε) ⊆ U) ∧
      (0 < p.toPlane.2 →
        ε ≤ p.toPlane.2 ∧ ∀ z : Butterfly, dist z.toPlane p.toPlane < ε → z ∈ U) := by
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨ε, hε, hsub⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hp)
    refine ⟨min ε 1, lt_min hε one_pos, min_le_right _ _, fun _ ↦ ?_, fun h' ↦ ?_⟩
    · simp only [toPlane_axisPt]
      exact (insert_subset_insert (wings_mono (min_le_left _ _))).trans hsub
    · simp [toPlane_axisPt] at h'
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    have hU' := hU.mem_nhds hp
    rw [nhds_of_pos hpos] at hU'
    obtain ⟨V, hV, hVU⟩ := mem_comap.mp hU'
    obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hV
    refine ⟨min (min r p.toPlane.2) 1, lt_min (lt_min hr hpos) one_pos, min_le_right _ _,
      fun h' ↦ absurd h' h, fun _ ↦ ⟨(min_le_left _ _).trans (min_le_right _ _), fun z hz ↦ ?_⟩⟩
    exact hVU (hball (Metric.mem_ball.mpr (lt_of_lt_of_le hz
      ((min_le_left _ _).trans (min_le_left _ _)))))

open Classical in
/-- A chosen scale for a point of an open set. -/
noncomputable def sc (p : Butterfly) (U : Set Butterfly) : ℝ :=
  if h : IsOpen U ∧ p ∈ U then (exists_scale h.1 h.2).choose else 1

theorem sc_spec {p : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hp : p ∈ U) :
    0 < sc p U ∧ sc p U ≤ 1 ∧
      (p.toPlane.2 = 0 → insert (axisPt p.toPlane.1) (wings p.toPlane.1 (sc p U)) ⊆ U) ∧
      (0 < p.toPlane.2 → sc p U ≤ p.toPlane.2 ∧
        ∀ z : Butterfly, dist z.toPlane p.toPlane < sc p U → z ∈ U) := by
  have := (exists_scale hU hp).choose_spec
  simpa only [sc, hU, hp, and_self, dite_true] using this

/-- The monotone normality operator of the butterfly space. -/
noncomputable def mu (p : Butterfly) (U : Set Butterfly) : Set Butterfly :=
  if p.toPlane.2 = 0 then insert (axisPt p.toPlane.1) (wings p.toPlane.1 (sc p U / 4))
  else {z | dist z.toPlane p.toPlane < sc p U / 2}

theorem mu_open {p : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hp : p ∈ U) :
    IsOpen (mu p U) ∧ p ∈ mu p U := by
  obtain ⟨h0, h1, h2, h3⟩ := sc_spec hU hp
  unfold mu
  split_ifs with h
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    exact ⟨isOpen_insert_wings _ (by positivity), mem_insert _ _⟩
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    obtain ⟨h4, -⟩ := h3 hpos
    refine ⟨?_, by simpa using half_pos h0⟩
    have : {z : Butterfly | dist z.toPlane p.toPlane < sc p U / 2} =
        toPlane ⁻¹' Metric.ball p.toPlane (sc p U / 2) := rfl
    rw [this]
    refine isOpen_preimage_toPlane Metric.isOpen_ball fun q hq ↦ ?_
    have : |q.2 - p.toPlane.2| < sc p U / 2 := by
      have := (Prod.dist_eq (x := q) (y := p.toPlane)) ▸ Metric.mem_ball.mp hq
      exact lt_of_le_of_lt (le_max_right _ _) (by simpa [Real.dist_eq] using this)
    have := (abs_lt.mp this).1
    linarith

theorem mu_cross_axis_H {x : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hx : x ∈ U)
    (hx0 : x.toPlane.2 = 0) {q : Butterfly} {V : Set Butterfly} (hV : IsOpen V) (hq : q ∈ V)
    (hq0 : q.toPlane.2 ≠ 0) (hne : (mu x U ∩ mu q V).Nonempty) : q ∈ U := by
  obtain ⟨h0, h1, h2, -⟩ := sc_spec hU hx
  obtain ⟨g0, g1, -, g3⟩ := sc_spec hV hq
  have hepos : 0 < q.toPlane.2 := lt_of_le_of_ne q.snd_nonneg (Ne.symm hq0)
  obtain ⟨g4, -⟩ := g3 hepos
  obtain ⟨z, hz1, hz2⟩ := hne
  simp only [mu, hx0, hq0, ↓reduceIte] at hz1 hz2
  set ε := sc x U
  set r := sc q V
  obtain ⟨y, rfl⟩ : ∃ y, x = axisPt y := ⟨_, eq_axisPt hx0⟩
  simp only [toPlane_axisPt] at h2 hz1
  have hdist : dist z.toPlane q.toPlane < r / 2 := hz2
  rw [Prod.dist_eq, max_lt_iff] at hdist
  obtain ⟨hd1, hd2⟩ := hdist
  rw [Real.dist_eq] at hd1 hd2
  have hd2' := abs_lt.mp hd2
  have hz2pos : q.toPlane.2 / 2 < z.toPlane.2 := by linarith
  rcases hz1 with hz | hz
  · have := congrArg (fun p : Butterfly ↦ p.toPlane.2) hz
    simp only [toPlane_axisPt] at this
    linarith
  · obtain ⟨hw1, hw2⟩ := hz
    set τ := |z.toPlane.1 - y|
    set δ := ε / 4
    have hδ : δ ≤ 1 / 4 := by simp only [δ]; linarith
    have hδpos : 0 < δ := by positivity
    have hτpos : 0 < τ := by
      by_contra hτ
      have : τ = 0 := le_antisymm (not_lt.mp hτ) (abs_nonneg _)
      rw [this, mul_zero] at hw2
      linarith
    set e := q.toPlane.2
    have hρ : r / 2 ≤ e / 2 := by linarith
    have hc1 : |q.toPlane.1 - z.toPlane.1| < δ * τ := by
      rw [abs_sub_comm]; linarith
    have hc1' := abs_lt.mp hc1
    have hτ' := abs_lt.mp hw1
    have hup : |q.toPlane.1 - y| < ε := by
      have htri := abs_sub_le q.toPlane.1 z.toPlane.1 y
      have h5 : δ * τ < δ * δ := mul_lt_mul_of_pos_left hw1 hδpos
      have h6 : δ * δ ≤ δ * (1 / 4) := mul_le_mul_of_nonneg_left hδ hδpos.le
      have h4 : ε = 4 * δ := by simp only [δ]; ring
      rw [h4]
      linarith
    have hlow : τ / 2 ≤ |q.toPlane.1 - y| := by
      have := abs_sub_abs_le_abs_sub (z.toPlane.1 - y) (z.toPlane.1 - q.toPlane.1)
      have e1 : z.toPlane.1 - y - (z.toPlane.1 - q.toPlane.1) = q.toPlane.1 - y := by ring
      rw [e1, abs_sub_comm z.toPlane.1 q.toPlane.1] at this
      nlinarith [hc1]
    have hmem : q ∈ wings y ε := by
      refine ⟨hup, ?_⟩
      have : e < 2 * δ * τ := by
        have : z.toPlane.2 < δ * τ := hw2
        linarith
      have h4 : ε = 4 * δ := by simp only [δ]; ring
      rw [h4]
      nlinarith
    exact h2 trivial (Or.inr hmem)

theorem mu_cross_HH {x : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hx : x ∈ U)
    (hx0 : x.toPlane.2 ≠ 0) {y : Butterfly} {V : Set Butterfly} (hV : IsOpen V) (hy : y ∈ V)
    (hy0 : y.toPlane.2 ≠ 0) (hne : (mu x U ∩ mu y V).Nonempty) : x ∈ V ∨ y ∈ U := by
  obtain ⟨h0, h1, -, h3⟩ := sc_spec hU hx
  obtain ⟨g0, g1, -, g3⟩ := sc_spec hV hy
  have hxpos : 0 < x.toPlane.2 := lt_of_le_of_ne x.snd_nonneg (Ne.symm hx0)
  have hypos : 0 < y.toPlane.2 := lt_of_le_of_ne y.snd_nonneg (Ne.symm hy0)
  obtain ⟨-, h5⟩ := h3 hxpos
  obtain ⟨-, g5⟩ := g3 hypos
  obtain ⟨z, hz1, hz2⟩ := hne
  simp only [mu, hx0, hy0, ↓reduceIte] at hz1 hz2
  have hxy : dist y.toPlane x.toPlane < sc x U / 2 + sc y V / 2 := by
    calc dist y.toPlane x.toPlane ≤ dist y.toPlane z.toPlane + dist z.toPlane x.toPlane :=
          dist_triangle _ _ _
      _ < _ := by
        rw [dist_comm y.toPlane z.toPlane]
        have h1' : dist z.toPlane x.toPlane < sc x U / 2 := hz1
        have h2' : dist z.toPlane y.toPlane < sc y V / 2 := hz2
        linarith
  rcases le_total (sc y V) (sc x U) with h | h
  · exact Or.inr (h5 y (by linarith))
  · refine Or.inl (g5 x ?_)
    rw [dist_comm]
    linarith

theorem mu_cross_axis {x : Butterfly} {U : Set Butterfly} (hU : IsOpen U) (hx : x ∈ U)
    (hx0 : x.toPlane.2 = 0) {y : Butterfly} {V : Set Butterfly} (hV : IsOpen V) (hy : y ∈ V)
    (hy0 : y.toPlane.2 = 0) (hne : (mu x U ∩ mu y V).Nonempty) : x ∈ V ∨ y ∈ U := by
  obtain ⟨h0, h1, h2, -⟩ := sc_spec hU hx
  obtain ⟨g0, g1, g2, -⟩ := sc_spec hV hy
  obtain ⟨z, hz1, hz2⟩ := hne
  simp only [mu, hx0, hy0, ↓reduceIte] at hz1 hz2
  obtain ⟨a, rfl⟩ : ∃ a, x = axisPt a := ⟨_, eq_axisPt hx0⟩
  obtain ⟨b, rfl⟩ : ∃ b, y = axisPt b := ⟨_, eq_axisPt hy0⟩
  simp only [toPlane_axisPt] at h2 g2 hz1 hz2
  set ε := sc (axisPt a) U
  set η := sc (axisPt b) V
  have hza : |z.toPlane.1 - a| < ε / 4 := by
    rcases hz1 with rfl | hz
    · simpa [toPlane_axisPt] using (by positivity : (0 : ℝ) < ε / 4)
    · exact hz.1
  have hzb : |z.toPlane.1 - b| < η / 4 := by
    rcases hz2 with rfl | hz
    · simpa [toPlane_axisPt] using (by positivity : (0 : ℝ) < η / 4)
    · exact hz.1
  have hab : |b - a| < ε / 4 + η / 4 := by
    calc |b - a| ≤ |b - z.toPlane.1| + |z.toPlane.1 - a| := abs_sub_le _ _ _
      _ = |z.toPlane.1 - b| + |z.toPlane.1 - a| := by rw [abs_sub_comm b]
      _ < _ := by linarith
  rcases le_total η ε with h | h
  · refine Or.inr (h2 trivial ?_)
    by_cases hba : b = a
    · rw [hba]; exact Or.inl rfl
    · refine Or.inr ⟨?_, ?_⟩ <;> simp only [toPlane_axisPt]
      · linarith
      · have : 0 < |b - a| := abs_pos.mpr (sub_ne_zero.mpr hba)
        positivity
  · refine Or.inl (g2 trivial ?_)
    by_cases hba : a = b
    · rw [hba]; exact Or.inl rfl
    · refine Or.inr ⟨?_, ?_⟩ <;> simp only [toPlane_axisPt]
      · rw [abs_sub_comm]; linarith
      · have : 0 < |a - b| := abs_pos.mpr (sub_ne_zero.mpr hba)
        positivity

/-- **The butterfly space is monotonically normal.** -/
theorem monotonicallyNormal_butterfly : MonotonicallyNormalSpace Butterfly where
  operator := ⟨mu, fun _ _ hU hx ↦ mu_open hU hx, fun x U hU hx y V hV hy hne ↦ by
    by_cases hx0 : x.toPlane.2 = 0 <;> by_cases hy0 : y.toPlane.2 = 0
    · exact mu_cross_axis hU hx hx0 hV hy hy0 hne
    · exact Or.inr (mu_cross_axis_H hU hx hx0 hV hy hy0 hne)
    · rw [Set.inter_comm] at hne
      exact Or.inl (mu_cross_axis_H hV hy hy0 hU hx hx0 hne)
    · exact mu_cross_HH hU hx hx0 hV hy hy0 hne⟩

end TopologyByExample.SatV2
