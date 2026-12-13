/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Folding
public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Limit

/-!
# Crooked iterates for lifts of the doubling map

We prove the approximation step of P. Minc, *A hereditarily indecomposable tree-like
continuum without the fixed point property*, §2, for real lifts. The perturbation here is
the identity plus an odd periodic wave. Its swing fixes the number of iterates needed,
while its step size can still be chosen arbitrarily small. At each iteration, overlapping
small intervals have approximately nested images by the return property of the walk.
As soon as one interval is large, its image contains almost all of a neighbourhood of
that interval. This bounds the loss in propagating approximate nesting.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Metric Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

namespace Bend

variable {I J : Set ℝ} {r : ℝ} {f : ℝ → ℝ}

theorem near_common (ci : IsCompact I) (hz : (I ∩ J).Nonempty)
    (hi : diam I ≤ r) : Inside r I J := by
  obtain ⟨z,h₁,h₂⟩ := hz
  intro x hx
  refine ⟨z,h₂,?_⟩
  rw [← Real.dist_eq]
  exact (dist_le_diam_of_mem ci.isBounded hx h₁).trans hi

theorem spread_bound (ci : IsCompact I) (cj : IsCompact J)
    (hz : (I ∩ J).Nonempty) : diam (I ∪ J) ≤ diam I + diam J := by
  obtain ⟨z,h₁,h₂⟩ := hz
  apply diam_le_of_forall_dist_le (add_nonneg diam_nonneg diam_nonneg)
  rintro x (hx | hx) y (hy | hy)
  · exact le_add_of_le_of_nonneg (dist_le_diam_of_mem ci.isBounded hx hy) diam_nonneg
  · exact (dist_triangle _ z _).trans (add_le_add
      (dist_le_diam_of_mem ci.isBounded hx h₁) (dist_le_diam_of_mem cj.isBounded h₂ hy))
  · rw [dist_comm]
    exact (dist_triangle _ z _).trans (add_le_add
      (dist_le_diam_of_mem ci.isBounded hy h₁) (dist_le_diam_of_mem cj.isBounded h₂ hx))
  · exact le_add_of_nonneg_of_le diam_nonneg (dist_le_diam_of_mem cj.isBounded hx hy)

variable (p : Wave)

theorem comparison (ci : IsCompact I) (hi : IsConnected I) (cj : IsCompact J)
    (hj : IsConnected J) (hz : (I ∩ J).Nonempty) (hr : p.t ≤ r)
    (h : Comparable r I J) : Comparable (5 * r) (p.move '' I) (p.move '' J) := by
  have inc {A B : Set ℝ} (cb : IsCompact B) (hb : IsConnected B) (hB : p.t ≤ diam B)
      (k : Inside r A B) : Inside (5 * r) (p.move '' A) (p.move '' B) := by
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨y,hy,he⟩ := k _ hx
    obtain ⟨z,hz,he'⟩ := p.enlarge hb cb hB hy he
    exact ⟨z,hz,he'.trans (by linarith [p.ht])⟩
  have promote {A B : Set ℝ} (k : Inside (5 * p.t) A B) : Inside (5 * r) A B := by
    intro x hx
    obtain ⟨y,hy,e⟩ := k x hx
    exact ⟨y,hy,e.trans (by linarith)⟩
  have hz' : (J ∩ I).Nonempty := by rwa [inter_comm]
  rcases le_total p.t (diam I) with ei | ei
  · rcases le_total p.t (diam J) with ej | ej
    · exact h.imp (inc cj hj ej) (inc ci hi ei)
    exact .inr (inc ci hi ei (near_common cj hz' (ej.trans hr)))
  rcases le_total p.t (diam J) with ej | ej
  · exact .inl (inc cj hj ej (near_common ci hz (ei.trans hr)))
  exact (p.bend ci hi cj hj hz (by linarith [spread_bound ci cj hz])).imp promote promote

theorem inside_lip {L : ℝ} (hL : 1 ≤ L) (hl : ∀ x y, |f x - f y| ≤ L * |x - y|)
    (h : Inside r I J) : Inside (L * r) (f '' I) (f '' J) := by
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨y,hy,he⟩ := h x hx
  exact ⟨_,mem_image_of_mem _ hy,(hl x y).trans
    (mul_le_mul_of_nonneg_left he (zero_le_one.trans hL))⟩

theorem propagate {L : ℝ} (hL : 1 ≤ L) (hl : ∀ x y, |f x - f y| ≤ L * |x - y|)
    (hf : Continuous f) (n : ℕ) (ci : IsCompact I) (hi : IsConnected I) (cj : IsCompact J)
    (hj : IsConnected J) (hz : (I ∩ J).Nonempty) (hr : p.t ≤ r) (h : Comparable r I J) :
    Comparable ((5 * L) ^ n * r) ((f ∘ p.move)^[n] '' I) ((f ∘ p.move)^[n] '' J) := by
  induction n generalizing I J r with
  | zero => simpa using h
  | succ n ih =>
    let g := f ∘ p.move
    have hg : Continuous g := hf.comp p.cont
    have h₁ := comparison p ci hi cj hj hz hr h
    have k : Comparable (L * (5 * r)) (g '' I) (g '' J) := by
      unfold g
      rw [image_comp, image_comp]
      exact h₁.imp (inside_lip hL hl) (inside_lip hL hl)
    obtain ⟨z,hz₁,hz₂⟩ := hz
    have kn := ih (ci.image hg) (hi.image _ hg.continuousOn) (cj.image hg)
      (hj.image _ hg.continuousOn)
      ⟨g z,mem_image_of_mem _ hz₁,mem_image_of_mem _ hz₂⟩
      (by linarith [le_mul_of_one_le_left (p.ht.le.trans hr) hL,p.ht]) k
    rw [iterate_succ, image_comp _ _ I, image_comp _ _ J, pow_succ, show
      (5 * L) ^ n * (5 * L) * r = (5 * L) ^ n * (L * (5 * r)) by ring]
    exact kn

theorem adjusted (hf : Stage f) : Stage (f ∘ p.move) := by
  obtain ⟨a,ha⟩ := hf.lip
  obtain ⟨b,hb⟩ := p.lip
  refine ⟨⟨_,ha.comp hb⟩, ?_, ?_, ?_⟩
  · intro x
    simp only [Function.comp_apply, p.odd, hf.odd]
  · intro k x
    simp only [Function.comp_apply, p.periodic, hf.period]
  intro I ci hi
  rw [image_comp]
  exact (mul_le_mul_of_nonneg_left (p.stretch ci hi) (by norm_num : (0 : ℝ) ≤ 3 / 2)).trans
    (hf.expands _ (ci.image p.cont) (hi.image _ p.cont.continuousOn))

theorem growth (hf : Stage f) (ci : IsCompact I) (hi : IsConnected I) (n : ℕ) :
    (3 / 2) ^ n * diam I ≤ diam (f^[n] '' I) := by
  induction n generalizing I with
  | zero => simp
  | succ n ih =>
    have hc := hf.lip.choose_spec.continuous
    rw [iterate_succ, image_comp, pow_succ, mul_assoc]
    exact (mul_le_mul_of_nonneg_left (hf.expands _ ci hi) (by positivity)).trans
      (ih (ci.image hc) (hi.image _ hc.continuousOn))

theorem bent {L μ : ℝ} (hL : 1 ≤ L) (hf : Stage f)
    (hl : ∀ x y, |f x - f y| ≤ L * |x - y|) (n : ℕ)
    (hμ : μ < (3 / 2) ^ n * (p.swing / 2)) :
    Bends ((f ∘ p.move)^[n + 1]) μ ((5 * L) ^ (n + 1) * p.t) := by
  intro I J ci hi cj hj hz e
  have cu := ci.union cj
  have hu := IsConnected.union hz hi hj
  have hs : diam (I ∪ J) ≤ p.t := by
    by_contra! h
    have h₁ := p.grow cu hu h.le
    have h₂ := hf.expands _ (cu.image p.cont) (hu.image _ p.cont.continuousOn)
    have h₃ := growth (adjusted p hf) (cu.image (hf.lip.choose_spec.continuous.comp p.cont))
      (hu.image _ (hf.lip.choose_spec.continuous.comp p.cont).continuousOn) n
    rw [iterate_succ, image_comp] at e
    have h₄ : p.swing / 2 ≤ diam ((f ∘ p.move) '' (I ∪ J)) := by
      rw [image_comp]
      linarith [diam_nonneg (s := p.move '' (I ∪ J))]
    exact hμ.not_ge ((mul_le_mul_of_nonneg_left h₄ (by positivity : 0 ≤ (3 / 2 : ℝ) ^ n)).trans
      (h₃.trans e))
  have hi' := (diam_mono (subset_union_left (s := I) (t := J)) cu.isBounded).trans hs
  exact propagate p hL hl hf.lip.choose_spec.continuous (n + 1) ci hi cj hj hz le_rfl
    (.inl (near_common ci hz hi'))

theorem wave_exists {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∃ p : Wave, p.swing = a ∧ p.t ≤ b := by
  obtain ⟨n,e⟩ := exists_nat_gt (a / b)
  have hn := (div_pos ha hb).trans e
  have ht := div_pos ha hn
  obtain ⟨q,hq⟩ := exists_nat_gt (64 / (a / n))
  have he := (div_lt_iff₀ ht).mp hq
  rw [mul_comm] at he
  refine ⟨⟨n,by exact_mod_cast hn,q,a / n,ht,he.le⟩, div_mul_cancel₀ _ hn.ne', ?_⟩
  change a / n ≤ b
  rw [div_le_iff₀ hn,mul_comm]
  exact ((div_lt_iff₀ hb).mp e).le

end Bend

/-- A perturbation as small as desired ensures crookedness of one iterate
for the prescribed image bound and tolerance. -/
theorem tune : Adjustment := by
  intro f hf μ δ η _ hδ hη
  obtain ⟨s,hs⟩ := hf.lip
  let L := max 1 (s : ℝ)
  have hL : 1 ≤ L := le_max_left _ _
  have hpos := zero_lt_one.trans_le hL
  have hl (x y : ℝ) : |f x - f y| ≤ L * |x - y| := by
    rw [← Real.dist_eq, ← Real.dist_eq]
    exact (hs.dist_le_mul _ _).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) dist_nonneg)
  let a := η / L
  have ha : 0 < a := div_pos hη hpos
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt (μ / (a / 2)) (by norm_num : 1 < (3 / 2 : ℝ))
  rw [div_lt_iff₀ (half_pos ha)] at hn
  obtain ⟨p,he,ht⟩ := Bend.wave_exists ha
    (show 0 < δ / (5 * L) ^ (n + 1) from div_pos hδ (by positivity))
  have hsize : (5 * L) ^ (n + 1) * p.t ≤ δ := by
    rw [mul_comm]
    exact (le_div_iff₀ (by positivity)).mp ht
  refine ⟨f ∘ p.move, n + 1, Bend.adjusted p hf, ?_, ?_⟩
  · intro x
    refine (hl _ _).trans ((mul_le_mul_of_nonneg_left (p.move_bound x) hpos.le).trans ?_)
    rw [he,← mul_div_assoc,show L * a = η from mul_div_cancel₀ η hpos.ne']
    linarith
  intro I J ci hi cj hj hz hm
  have h := Bend.bent p hL hf hl n (by rwa [he]) I J ci hi cj hj hz hm
  have relax {A B : Set ℝ} (e : Bend.Inside ((5 * L) ^ (n + 1) * p.t) A B) :
      Bend.Inside δ A B := by
    intro x hx
    obtain ⟨y,hy,k⟩ := e x hx
    exact ⟨y,hy,k.trans hsize⟩
  exact h.imp relax relax

/-- There exists a degree-two lift close to doubling with crooked iterates
at every scale. -/
theorem exists_scalar : Nonempty Scalar := makeScalar tune

end TopologyByExample.OpenProblems.Solutions.TbeOp0502
