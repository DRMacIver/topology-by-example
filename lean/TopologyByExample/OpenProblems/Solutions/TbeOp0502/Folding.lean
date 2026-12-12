/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Laps
public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Zigzag

/-!
# Folding the real line through a crooked walk

We fold the parameter periodically into the unit interval, then traverse a
symmetric crooked walk. A short interval contains a subinterval on which the
fold is isometric. A second restriction gives a full-speed piece in the walk.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Metric TopologyByExample.PseudoArcChains

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502.Bend

theorem fold_bound (t : ℝ) : saw 0 t ∈ Icc (0 : ℝ) 1 := by
  simpa only [width_zero] using saw_mem 0 t

theorem period (k : ℤ) (t : ℝ) : saw 0 (2 * k + t) = saw 0 t := by
  simpa only [width_zero, mul_one] using saw_period 0 k t

private theorem translate {x : ℝ} (k : ℤ) (hx : x ∈ Icc (0 : ℝ) 1) :
    saw 0 (2 * k + x) = x := by
  rw [period]
  apply saw_eq_self
  rwa [width_zero]

private theorem reflect {x : ℝ} (k : ℤ) (hx : x ∈ Icc (0 : ℝ) 1) :
    saw 0 (2 * k - x) = x := by
  rw [sub_eq_add_neg, period, saw_neg]
  apply saw_eq_self
  rwa [width_zero]

theorem mirror (t : ℝ) : saw 0 (1 - t) = 1 - saw 0 t := by
  have h := (saw_eq_iff (saw_mem 0 t)).mp rfl
  rw [width_zero] at h
  simp only [mul_one] at h
  have hm : 1 - saw 0 t ∈ Icc (0 : ℝ) 1 :=
    ⟨sub_nonneg.mpr (fold_bound t).2, sub_le_self _ (fold_bound t).1⟩
  obtain ⟨k,h | h⟩ := h
  · rw [show 1 - t = 2 * ((-k : ℤ) : ℝ) + (1 - saw 0 t) by push_cast; linarith]
    exact translate _ hm
  rw [show 1 - t = 2 * ((1 - k : ℤ) : ℝ) - (1 - saw 0 t) by push_cast; linarith]
  exact reflect _ hm

theorem lap {d : ℝ} (hd : 0 ≤ d) (hs : d ≤ 1 / 2) (t : ℝ) :
    ∃ u ∈ Icc (t - d) (t + d), |saw 0 u - saw 0 t| = d := by
  have h := (saw_eq_iff (saw_mem 0 t)).mp rfl
  rw [width_zero] at h
  simp only [mul_one] at h
  have aux : ∃ y ∈ Icc (0 : ℝ) 1, |y - saw 0 t| = d := by
    obtain ⟨ha,hb⟩ := fold_bound t
    rcases le_total (saw 0 t) (1 / 2) with a | a
    · refine ⟨saw 0 t + d, ⟨by linarith, by linarith⟩, ?_⟩
      rw [add_sub_cancel_left, abs_of_nonneg hd]
    refine ⟨saw 0 t - d, ⟨by linarith, by linarith⟩, ?_⟩
    rw [sub_right_comm, sub_self, zero_sub, abs_neg, abs_of_nonneg hd]
  obtain ⟨y,hy,e⟩ := aux
  obtain ⟨h₁,h₂⟩ := abs_le.mp e.le
  obtain ⟨k,h | h⟩ := h
  · refine ⟨2 * k + y, ⟨by linarith, by linarith⟩, ?_⟩
    rwa [translate k hy]
  refine ⟨2 * k - y, ⟨by linarith, by linarith⟩, ?_⟩
  rwa [reflect k hy]

theorem hit {y : ℝ} (hy : y ∈ Icc (0 : ℝ) 1) (t : ℝ) :
    ∃ u ∈ Icc t (t + 2), saw 0 u = y := by
  let k := ⌈(t - y) / 2⌉
  have a : (t - y) / 2 ≤ k := Int.le_ceil _
  have b : (k : ℝ) < (t - y) / 2 + 1 := Int.ceil_lt_add_one _
  exact ⟨2 * k + y, ⟨by linarith, by linarith⟩, translate k hy⟩

variable {n : ℕ} {w : CrookedWalk n}

private theorem wiggle {x y : ℝ} (hr : Regular w) (hn : 0 < n)
    (hx : 0 ≤ x) (hy : y ≤ w.length) (h : x ≤ y) :
    ∃ a ∈ Icc x y, ∃ b ∈ Icc x y,
      min 1 (y - x) ≤ 2 * |w.realization a - w.realization b| := by
  obtain ⟨i, hi, hi₁, hi₂⟩ := cell (w.length_pos hn) (show x ∈ Icc (0 : ℝ) w.length
    from ⟨hx,h.trans hy⟩)
  by_cases h₁ : y ≤ i + 1
  · refine ⟨x, left_mem_Icc.mpr h, y, right_mem_Icc.mpr h, ?_⟩
    rw [speed hr i hi ⟨hi₁,hi₂⟩ ⟨hi₁.trans h,h₁⟩, abs_of_nonpos (sub_nonpos.mpr h)]
    linarith [min_le_right (1 : ℝ) (y - x)]
  have hle : i + 1 < w.length := by
    have : (↑(i + 1 : ℕ) : ℝ) < w.length := by push_cast; linarith
    exact_mod_cast this
  have hmid : (i : ℝ) + 1 ∈ Icc x y := ⟨hi₂,by linarith⟩
  by_cases h₂ : min 1 (y - x) ≤ 2 * (i + 1 - x)
  · refine ⟨i + 1,hmid,x,left_mem_Icc.mpr h,?_⟩
    rwa [speed hr i hi (right_mem_Icc.mpr (by linarith)) ⟨hi₁,hi₂⟩,
      abs_of_nonneg (sub_nonneg.mpr hi₂)]
  let z := min y ((i : ℝ) + 1 + 1)
  have hz : z ∈ Icc ((i : ℝ) + 1) (i + 1 + 1) :=
    ⟨le_min hmid.2 (by linarith), min_le_right _ _⟩
  refine ⟨z, ⟨hi₂.trans hz.1, min_le_left _ _⟩, i + 1, hmid, ?_⟩
  have he := speed hr (i+1) hle (x := z) (y := i + 1) (by push_cast; exact hz)
    (by push_cast; constructor <;> linarith)
  rw [he, abs_of_nonneg (sub_nonneg.mpr hz.1)]
  dsimp only [z]
  rcases min_choice y ((i : ℝ) + 1 + 1) with e | e <;> rw [e] <;>
    linarith [min_le_left (1 : ℝ) (y - x), min_le_right (1 : ℝ) (y - x)]

/-- Horizontal period is twice the reciprocal frequency, and vertical step size
is at least 64 reciprocal frequencies. -/
structure Wave where
  /-- The chosen traversal height. -/
  n : ℕ
  /-- A nonconstant traversal. -/
  hn : 0 < n
  /-- Reciprocal half-period. -/
  q : ℕ
  /-- The vertical step size. -/
  t : ℝ
  /-- Positive scale. -/
  ht : 0 < t
  /-- The short laps have sufficient slope. -/
  fast : 64 ≤ t * q

namespace Wave

variable (p : Wave)

/-- Total vertical swing. -/
def swing : ℝ := p.t * p.n

/-- Horizontal span of the walk before rescaling. -/
def len : ℝ := (crookedWalk p.n).length

theorem positive : 0 < (p.q : ℝ) := by
  by_contra! h
  linarith [mul_nonpos_of_nonneg_of_nonpos p.ht.le h, p.fast]

theorem long : 1 ≤ p.len := by
  unfold len
  exact_mod_cast (crookedWalk p.n).length_pos p.hn

/-- Parameter of the repeated traversal. -/
def phase (x : ℝ) : ℝ := p.len * saw 0 (p.q * x + 1 / 2)

/-- Periodic perturbation of the identity. -/
def move (x : ℝ) : ℝ :=
  x + p.t * ((crookedWalk p.n).realization (p.phase x) - p.n / 2)

theorem phase_mem (x : ℝ) : p.phase x ∈ Icc 0 p.len := by
  obtain ⟨a,b⟩ := fold_bound (p.q * x + 1 / 2)
  have h : 0 ≤ p.len := zero_le_one.trans p.long
  exact ⟨mul_nonneg h a, mul_le_of_le_one_right h b⟩

theorem phase_continuous : Continuous p.phase :=
  continuous_const.mul ((continuous_saw 0).comp ((continuous_const.mul continuous_id).add
    continuous_const))

theorem move_bound (x : ℝ) : |p.move x - x| ≤ p.swing / 2 := by
  obtain ⟨h,k⟩ := (crookedWalk p.n).realization_mem (p.phase x)
  rw [move, add_sub_cancel_left, abs_mul, abs_of_pos p.ht, swing]
  rw [mul_div_assoc]
  exact mul_le_mul_of_nonneg_left (abs_le.mpr ⟨by linarith, by linarith⟩) p.ht.le

theorem lip : ∃ s, LipschitzWith s p.move := by
  have hl := zero_le_one.trans p.long
  have ht := p.ht
  refine ⟨⟨1 + p.t * p.len * p.q, by positivity⟩, LipschitzWith.of_dist_le_mul ?_⟩
  intro x y
  have e₁ : |p.phase x - p.phase y| ≤ p.len * (p.q * |x - y|) := by
    rw [phase, phase, ← mul_sub, abs_mul, abs_of_nonneg hl]
    apply mul_le_mul_of_nonneg_left _ hl
    have h := saw_lipschitz 0 (p.q * x + 1 / 2) (p.q * y + 1 / 2)
    rwa [add_sub_add_right_eq_sub, ← mul_sub, abs_mul, abs_of_nonneg p.positive.le] at h
  let r := (crookedWalk p.n).realization
  have e₂ : |r (p.phase x) - r (p.phase y)| ≤ |p.phase x - p.phase y| := by
    simpa only [r, Real.dist_eq, NNReal.coe_one, one_mul] using
      (crookedWalk p.n).lipschitz_realization.dist_le_mul (p.phase x) (p.phase y)
  simp only [Real.dist_eq, move]
  change |x + p.t * (r (p.phase x) - p.n / 2) - (y + p.t * (r (p.phase y) - p.n / 2))| ≤
    (1 + p.t * p.len * p.q) * |x - y|
  rw [show x + p.t * (r (p.phase x) - p.n / 2) - (y + p.t * (r (p.phase y) - p.n / 2)) =
    x - y + p.t * (r (p.phase x) - r (p.phase y)) by ring]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_of_pos ht]
  linarith [mul_le_mul_of_nonneg_left (e₂.trans e₁) ht.le]

theorem cont : Continuous p.move := p.lip.choose_spec.continuous

theorem odd (x : ℝ) : p.move (-x) = -p.move x := by
  have h : p.phase (-x) = p.len - p.phase x := by
    rw [phase, phase, show p.q * -x + 1 / 2 = 1 - (p.q * x + 1 / 2) by ring, mirror]
    ring
  have e : (crookedWalk p.n).realization (p.len - p.phase x) +
      (crookedWalk p.n).realization (p.phase x) = p.n := symmetry (reg p.n) p.hn (p.phase_mem x)
  rw [move, move, h, eq_sub_of_add_eq e]
  ring

theorem periodic (k : ℤ) (x : ℝ) : p.move (2 * k + x) = 2 * k + p.move x := by
  have h : p.phase (2 * k + x) = p.phase x := by
    rw [phase, phase, show p.q * (2 * k + x) + 1 / 2 =
      2 * ((p.q * k : ℤ) : ℝ) + (p.q * x + 1 / 2) by push_cast; ring, period]
  rw [move, move, h, add_assoc]

private theorem small {I : Set ℝ} (hI : IsConnected I)
    {x y : ℝ} (hx : x ∈ I) (hy : y ∈ I) (hxy : x ≤ y) (hs : p.q * (y - x) ≤ 4) :
    y - x ≤ diam (p.move '' I) ∨ ¬ Bornology.IsBounded (p.move '' I) := by
  by_cases bounded : Bornology.IsBounded (p.move '' I)
  swap
  · exact .inr bounded
  left
  let m := (x + y) / 2
  let a := p.q * m + 1 / 2
  let d := p.q * (y - x) / 8
  have hd : 0 ≤ d := by unfold d; exact div_nonneg (mul_nonneg p.positive.le
    (sub_nonneg.mpr hxy)) (by norm_num)
  have hsmall : d ≤ 1 / 2 := by unfold d; linarith
  obtain ⟨u,⟨hu,hv⟩,he⟩ := lap hd hsmall a
  let z := (u - 1 / 2) / p.q
  have hz : p.q * z + 1 / 2 = u := by
    unfold z
    rw [mul_div_cancel₀ _ p.positive.ne']
    ring
  have q := p.positive
  have hmid : m ∈ Icc x y := by unfold m; constructor <;> linarith
  have hsub : z ∈ Icc x y := by
    dsimp [a,m,d] at hu hv
    constructor
    · apply le_of_mul_le_mul_left _ q
      linarith [mul_le_mul_of_nonneg_left hxy q.le]
    · apply le_of_mul_le_mul_left _ q
      linarith [mul_le_mul_of_nonneg_left hxy q.le]
  have hdiff : d ≤ |p.phase z - p.phase m| := by
    rw [phase, phase, hz, ← mul_sub, abs_mul, abs_of_nonneg (zero_le_one.trans p.long)]
    change d ≤ p.len * |saw 0 u - saw 0 a|
    rw [he]
    exact le_mul_of_one_le_left hd p.long
  let S := p.phase '' Icc x y
  have hs' : IsConnected S :=
    (isConnected_Icc hxy).image _ p.phase_continuous.continuousOn
  have hs'' : S ⊆ Icc 0 p.len := image_subset_iff.mpr fun v _ ↦ p.phase_mem v
  have pick : ∃ r ∈ S, ∃ s ∈ S, d ≤ s - r := by
    rcases le_total (p.phase z) (p.phase m) with h | h
    · rw [abs_of_nonpos (sub_nonpos.mpr h)] at hdiff
      exact ⟨_, mem_image_of_mem _ hsub, _, mem_image_of_mem _ hmid, by linarith⟩
    rw [abs_of_nonneg (sub_nonneg.mpr h)] at hdiff
    exact ⟨_, mem_image_of_mem _ hmid, _, mem_image_of_mem _ hsub, hdiff⟩
  obtain ⟨r,hr,s,hss,e⟩ := pick
  obtain ⟨b,hb,c,hc,k⟩ := wiggle (reg p.n) p.hn (hs'' hr).1 (hs'' hss).2 (by linarith : r ≤ s)
  have h₁ := hs'.isPreconnected.ordConnected.out hr hss
  obtain ⟨v,hv,rfl⟩ := h₁ hb
  obtain ⟨w,hw,rfl⟩ := h₁ hc
  have h₂ := hI.isPreconnected.ordConnected.out hx hy
  have h₃ := dist_le_diam_of_mem bounded (mem_image_of_mem p.move (h₂ hv))
    (mem_image_of_mem _ (h₂ hw))
  rw [Real.dist_eq, move, move] at h₃
  have h₄ := abs_le.mp h₃
  have h₅ : |v - w| ≤ y - x := abs_le.mpr ⟨by linarith [hv.1,hw.2],by linarith [hw.1,hv.2]⟩
  have h₆ := le_trans (le_min (hsmall.trans (by norm_num : (1:ℝ)/2 ≤ 1)) e) k
  have h₇ := mul_le_mul_of_nonneg_left h₆ p.ht.le
  have h₈ := mul_le_mul_of_nonneg_right p.fast (sub_nonneg.mpr hxy)
  dsimp only [d] at h₇
  rcases abs_cases ((crookedWalk p.n).realization (p.phase v) -
      (crookedWalk p.n).realization (p.phase w)) with hp | hp <;>
    rw [hp.1] at h₇ <;> linarith [h₄.1,h₄.2,(abs_le.mp h₅).1,(abs_le.mp h₅).2]

private theorem low (x : ℝ) : ∃ z ∈ Icc x (x + 2 / p.q),
    p.move z = z - p.swing / 2 := by
  obtain ⟨u,⟨ha,hb⟩,e⟩ := hit (show (0 : ℝ) ∈ Icc 0 1 from ⟨le_rfl,zero_le_one⟩)
    (p.q * x + 1 / 2)
  let z := (u - 1 / 2) / p.q
  have hz : p.q * z + 1 / 2 = u := by unfold z; rw [mul_div_cancel₀ _ p.positive.ne']; ring
  have hq := mul_div_cancel₀ (2 : ℝ) p.positive.ne'
  refine ⟨z, ⟨le_of_mul_le_mul_left (by linarith) p.positive,
    le_of_mul_le_mul_left (by linarith) p.positive⟩, ?_⟩
  have er : (crookedWalk p.n).realization 0 = 0 := by
    simpa [(crookedWalk p.n).start] using
      (crookedWalk p.n).realization_vertex 0 (Nat.zero_le _)
  rw [move, phase, hz, e, mul_zero, er, swing]
  ring

private theorem high (x : ℝ) : ∃ z ∈ Icc (x - 2 / p.q) x,
    p.move z = z + p.swing / 2 := by
  obtain ⟨z,⟨ha,hb⟩,e⟩ := p.low (-x)
  exact ⟨-z,⟨by linarith, by linarith⟩,by rw [p.odd,e]; ring⟩

theorem swing_le : p.t ≤ p.swing := le_mul_of_one_le_right p.ht.le
  (by exact_mod_cast p.hn)

theorem short : 4 / p.q ≤ p.t / 2 := by
  rw [div_le_iff₀ p.positive]
  linarith [p.fast]

private theorem spread {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I)
    {x y : ℝ} (hx : x ∈ I) (hy : y ∈ I) (h : 2 / p.q ≤ y - x) :
    y - x + p.swing / 2 ≤ diam (p.move '' I) := by
  obtain ⟨a,⟨ha,hb⟩,e⟩ := p.low x
  obtain ⟨b,⟨hc',hd⟩,e'⟩ := p.high y
  have hsub := hi.isPreconnected.ordConnected.out hx hy
  have h₀ := dist_le_diam_of_mem (hc.image p.cont).isBounded
    (mem_image_of_mem p.move (hsub (show b ∈ Icc x y from ⟨by linarith,hd⟩)))
    (mem_image_of_mem p.move (hsub (show a ∈ Icc x y from ⟨ha,by linarith⟩)))
  rw [Real.dist_eq,e,e'] at h₀
  have hq := p.short
  rw [show (4:ℝ) / p.q = 2 * (2 / p.q) by ring] at hq
  linarith [p.swing_le, (abs_le.mp h₀).2]

theorem extremes {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I) :
    ∃ x ∈ I, ∃ y ∈ I, x ≤ y ∧ diam I = y - x := by
  obtain ⟨x,hx⟩ := hc.exists_isLeast hi.nonempty
  obtain ⟨y,hy⟩ := hc.exists_isGreatest hi.nonempty
  have e := hx.2 hy.1
  refine ⟨x,hx.1,y,hy.1,e,le_antisymm (diam_le_of_forall_dist_le (sub_nonneg.mpr e) ?_) ?_⟩
  · intro a ha b hb
    rw [Real.dist_eq,abs_le]
    constructor <;> linarith [hx.2 ha,hx.2 hb,hy.2 ha,hy.2 hb]
  · have h := dist_le_diam_of_mem hc.isBounded hy.1 hx.1
    rwa [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr e)] at h

theorem stretch {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I) :
    diam I ≤ diam (p.move '' I) := by
  obtain ⟨x,hx,y,hy,h,e⟩ := extremes hc hi
  rw [e]
  rcases le_total (2 / (p.q : ℝ)) (y - x) with h' | h'
  · linarith [p.spread hc hi hx hy h', p.swing_le, p.ht]
  rw [le_div_iff₀ p.positive] at h'
  exact (p.small hi hx hy h (by linarith)).resolve_right (not_not.mpr (hc.image p.cont).isBounded)

theorem grow {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I) (hI : p.t ≤ diam I) :
    p.swing / 2 ≤ diam (p.move '' I) := by
  obtain ⟨x,hx,y,hy,h,e⟩ := extremes hc hi
  have h₁ := p.short
  rw [show (4:ℝ) / p.q = 2 * (2 / p.q) by ring] at h₁
  linarith [p.spread hc hi hx hy (by linarith [p.ht])]

theorem enlarge {I : Set ℝ} (hi : IsConnected I) (hc : IsCompact I) (hI : p.t ≤ diam I)
    {x : ℝ} (hx : x ∈ I) {y : ℝ} {r : ℝ} (h : |y - x| ≤ r) :
    ∃ z ∈ p.move '' I, |p.move y - z| ≤ r + p.t := by
  obtain ⟨a,ha⟩ := hc.exists_isLeast hi.nonempty
  obtain ⟨b,hb⟩ := hc.exists_isGreatest hi.nonempty
  obtain ⟨u,hu,v,hv,_,e⟩ := extremes hc hi
  have hq := p.short
  rw [show (4:ℝ) / p.q = 2 * (2 / p.q) by ring] at hq
  have hgap : 2 / p.q ≤ b - a := by linarith [p.ht, ha.2 hu, hb.2 hv]
  have hsub := hi.isPreconnected.ordConnected.out ha.1 hb.1
  obtain ⟨c,⟨h₁,h₂⟩,ec⟩ := p.low a
  obtain ⟨d,⟨h₃,h₄⟩,ed⟩ := p.high b
  have cm := mem_image_of_mem p.move (hsub (show c ∈ Icc a b from ⟨h₁,by linarith⟩))
  have dm := mem_image_of_mem p.move (hsub (show d ∈ Icc a b from ⟨by linarith,h₄⟩))
  obtain ⟨h₅,h₆⟩ := abs_le.mp (p.move_bound y)
  obtain ⟨h₇,h₈⟩ := abs_le.mp h
  by_cases low : p.move y < p.move c
  · exact ⟨_,cm,by rw [abs_of_neg (sub_neg.mpr low)]; linarith [ha.2 hx,p.ht]⟩
  by_cases high : p.move d < p.move y
  · exact ⟨_,dm,by rw [abs_of_pos (sub_pos.mpr high)]; linarith [hb.2 hx,p.ht]⟩
  have hinside := (hi.image _ p.cont.continuousOn).isPreconnected.ordConnected.out cm dm
  exact ⟨p.move y,hinside ⟨le_of_not_gt low, le_of_not_gt high⟩, by
    rw [sub_self,abs_zero]; linarith [p.ht]⟩

private theorem contained {I J : Set ℝ} (hc : IsCompact (I ∪ J))
    (hs : diam (I ∪ J) ≤ 2 * p.t)
    (he : Inside 3 ((crookedWalk p.n).realization '' (p.phase '' I))
      ((crookedWalk p.n).realization '' (p.phase '' J))) :
    Inside (5 * p.t) (p.move '' I) (p.move '' J) := by
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨_,⟨_,⟨y,hy,rfl⟩,rfl⟩,h⟩ :=
    he _ (mem_image_of_mem _ (mem_image_of_mem p.phase hx))
  have h₁ := (dist_le_diam_of_mem hc.isBounded (mem_union_left _ hx)
    (mem_union_right _ hy)).trans hs
  rw [Real.dist_eq] at h₁
  refine ⟨_,mem_image_of_mem _ hy,?_⟩
  rw [move, move, abs_le]
  constructor <;> linarith [(abs_le.mp h₁).1,(abs_le.mp h₁).2,
    mul_le_mul_of_nonneg_left (abs_le.mp h).1 p.ht.le,
    mul_le_mul_of_nonneg_left (abs_le.mp h).2 p.ht.le]

theorem bend {I J : Set ℝ} (ci : IsCompact I) (hi : IsConnected I)
    (cj : IsCompact J) (hj : IsConnected J) (hz : (I ∩ J).Nonempty)
    (hs : diam (I ∪ J) ≤ 2 * p.t) : Comparable (5 * p.t) (p.move '' I) (p.move '' J) := by
  obtain ⟨z,hz⟩ := hz
  have h := nested (w := crookedWalk p.n) (hi.image _ p.phase_continuous.continuousOn)
    (hj.image _ p.phase_continuous.continuousOn)
    (image_subset_iff.mpr fun x _ ↦ p.phase_mem x)
    (image_subset_iff.mpr fun x _ ↦ p.phase_mem x)
    ⟨p.phase z, mem_image_of_mem _ hz.1, mem_image_of_mem _ hz.2⟩
  exact h.imp (p.contained (ci.union cj) hs) (p.contained (cj.union ci) (by rwa [union_comm]))

end Wave
end TopologyByExample.OpenProblems.Solutions.TbeOp0502.Bend
