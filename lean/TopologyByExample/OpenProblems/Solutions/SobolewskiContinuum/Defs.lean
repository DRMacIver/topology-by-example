/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.Convex.Segment
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Compact
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A weakly chainable uniquely arcwise connected continuum: definitions

Shared definitions for a concrete model, inside `ℝ⁴`, of the continuum of M. Sobolewski
(*A weakly chainable uniquely arcwise connected continuum without the fixed point property*,
Fund. Math. 228 (2015), 81–86), which answers a question of D. P. Bellamy negatively.

Points of `ℝ⁴ = ℝ × ℝ × ℝ × ℝ` are written `(a, b, c, d)`. For `s : ℝ` the point
`pt s w = (α s, -cos (π s), ψ (α s) w, 0)` lies on the *line* (page) of index `w`, where
`α s = 1 + s / (1 + |s|)` maps `ℝ` onto `(0, 2)` and `ψ a = a (2 - a)`. The indices form the
compact set `W = {1, -1} ∪ {1 + 1/n, -1 - 1/n}`; the *accordion* pages are `acc k`
(`acc (2m) = 1 + 1/(m+1)`, `acc (2m+1) = -1 - 1/(m+1)`). Consecutive accordion pages are joined
by semicircular *bridges* `bridge k` at the parameter `sk k`; the two limit segments `segI`,
`segI'` sit at `a = 0` and `a = 2`; a polygonal 5-od `P` with centre `O` is attached at the five
points `A = pt 0 1`, `C = pt 0 (-1)`, `Q = pt 0 2`, `D = (0, -1, 0, 0)` and `B = (2, -1, 0, 0)`.

Sobolewski identifies pairs of points of different pages; here they are joined by bridges
instead (a departure from the paper; the resulting space is not claimed to be homeomorphic to
his). The parameter space `Kset = Sset × W` (with `Sset` the double `sin (1/x)`-curve
`{(a, b)}`) and the map `Fmap` describe the union of the pages and the limit segments as a
continuous image of a compact set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

/-- The ambient space `ℝ⁴`, with the product (sup) metric. -/
abbrev E4 := ℝ × ℝ × ℝ × ℝ

/-- The first coordinate of the page parametrisation: an increasing bijection `ℝ → (0, 2)`. -/
noncomputable def alpha (s : ℝ) : ℝ := 1 + s / (1 + |s|)

/-- The width factor `ψ a = a (2 - a)`, vanishing at the limit segments `a = 0, 2`. -/
def psi (a : ℝ) : ℝ := a * (2 - a)

/-- The point of parameter `s` on the page of index `w`. -/
noncomputable def pt (s w : ℝ) : E4 := (alpha s, -Real.cos (π * s), psi (alpha s) * w, 0)

/-- The accordion indices: `acc (2m) = 1 + 1/(m+1)`, `acc (2m+1) = -1 - 1/(m+1)`. -/
noncomputable def acc (k : ℕ) : ℝ :=
  if Even k then 1 + 1 / ((k / 2 : ℕ) + 1 : ℝ) else -1 - 1 / ((k / 2 : ℕ) + 1 : ℝ)

/-- The compact set of page indices. -/
noncomputable def W : Set ℝ := insert 1 (insert (-1) (range acc))

/-- The page (line) of index `w`. -/
noncomputable def line (w : ℝ) : Set E4 := range fun s ↦ pt s w

/-- The left limit segment `{0} × [-1, 1] × {0} × {0}`. -/
def segI : Set E4 := (fun b : ℝ ↦ ((0 : ℝ), b, (0 : ℝ), (0 : ℝ))) '' Icc (-1) 1

/-- The right limit segment `{2} × [-1, 1] × {0} × {0}`. -/
def segI' : Set E4 := (fun b : ℝ ↦ ((2 : ℝ), b, (0 : ℝ), (0 : ℝ))) '' Icc (-1) 1

/-- The parameter at which the bridge `k` joins the pages `acc k` and `acc (k + 1)`:
`2m + 1` for `k = 2m` and `-(2m + 3)` for `k = 2m + 1`. -/
noncomputable def sk (k : ℕ) : ℝ :=
  if Even k then 2 * ((k / 2 : ℕ) : ℝ) + 1 else -(2 * ((k / 2 : ℕ) : ℝ) + 3)

/-- The positive one of the two page indices joined by the bridge `k`. -/
noncomputable def wPlus (k : ℕ) : ℝ := if Even k then acc k else acc (k + 1)

/-- The negative one of the two page indices joined by the bridge `k`. -/
noncomputable def wMinus (k : ℕ) : ℝ := if Even k then acc (k + 1) else acc k

/-- The point of angle `θ ∈ [0, π]` on the bridge `k`: a half circle in the `(c, d)`-plane from
`pt (sk k) (wPlus k)` (at `θ = 0`) to `pt (sk k) (wMinus k)` (at `θ = π`). -/
noncomputable def bridgePt (k : ℕ) (θ : ℝ) : E4 :=
  (alpha (sk k), -Real.cos (π * sk k),
    psi (alpha (sk k)) * ((wPlus k + wMinus k) / 2 + (wPlus k - wMinus k) / 2 * Real.cos θ),
    psi (alpha (sk k)) * ((wPlus k - wMinus k) / 2 * Real.sin θ))

/-- The bridge `k`. -/
noncomputable def bridge (k : ℕ) : Set E4 := bridgePt k '' Icc 0 π

/-- The centre of the 5-od. -/
def ptO : E4 := (1, -3, 0, 0)

/-- The arm of the 5-od ending at `A = pt 0 1 = (1, -1, 1, 0)`. -/
def armA : Set E4 :=
  segment ℝ ((1 : ℝ), (-1 : ℝ), (1 : ℝ), (0 : ℝ)) (1, -2, 1, 0) ∪ segment ℝ (1, -2, 1, 0) ptO

/-- The arm of the 5-od ending at `C = pt 0 (-1) = (1, -1, -1, 0)`. -/
def armC : Set E4 :=
  segment ℝ ((1 : ℝ), (-1 : ℝ), (-1 : ℝ), (0 : ℝ)) (1, -2, -1, 0) ∪ segment ℝ (1, -2, -1, 0) ptO

/-- The arm of the 5-od ending at `Q = pt 0 2 = (1, -1, 2, 0)`. -/
def armQ : Set E4 :=
  segment ℝ ((1 : ℝ), (-1 : ℝ), (2 : ℝ), (0 : ℝ)) (1, -2, 2, 0) ∪ segment ℝ (1, -2, 2, 0) ptO

/-- The arm of the 5-od ending at `D = (0, -1, 0, 0)`, the lower end of `segI`. -/
def armD : Set E4 :=
  segment ℝ ((0 : ℝ), (-1 : ℝ), (0 : ℝ), (0 : ℝ)) (0, -3, 0, 0) ∪ segment ℝ (0, -3, 0, 0) ptO

/-- The arm of the 5-od ending at `B = (2, -1, 0, 0)`, the lower end of `segI'`. -/
def armB : Set E4 :=
  segment ℝ ((2 : ℝ), (-1 : ℝ), (0 : ℝ), (0 : ℝ)) (2, -3, 0, 0) ∪ segment ℝ (2, -3, 0, 0) ptO

/-- The 5-od. -/
def fiveOd : Set E4 := armA ∪ armB ∪ armC ∪ armD ∪ armQ

/-- The continuum, as a subset of `ℝ⁴`. -/
noncomputable def Xset : Set E4 :=
  segI ∪ segI' ∪ (⋃ w ∈ W, line w) ∪ (⋃ k, bridge k) ∪ fiveOd

/-- The continuum, as a type. -/
abbrev SobX : Type := ↥Xset

/-- Pages of index in `W` lie in the continuum. -/
theorem line_subset_Xset {w : ℝ} (hw : w ∈ W) : line w ⊆ Xset := fun _ h ↦
  Or.inl (Or.inl (Or.inr (mem_iUnion₂.2 ⟨w, hw, h⟩)))

/-- Bridges lie in the continuum. -/
theorem bridge_subset_Xset (k : ℕ) : bridge k ⊆ Xset := fun _ h ↦
  Or.inl (Or.inr (mem_iUnion.2 ⟨k, h⟩))

/-- The 5-od lies in the continuum. -/
theorem fiveOd_subset_Xset : fiveOd ⊆ Xset := fun _ h ↦ Or.inr h

/-- The finite stages: the 5-od, both limit segments, the pages `±1`, the accordion pages
`acc 0, …, acc n` and the bridges `0, …, n - 1`. -/
noncomputable def stage (n : ℕ) : Set E4 :=
  fiveOd ∪ segI ∪ segI' ∪ line 1 ∪ line (-1) ∪ (⋃ k ≤ n, line (acc k)) ∪
    (⋃ k < n, bridge k)

/-- The height of the double `sin (1/x)`-curve over `a ∈ (0, 2)`. -/
noncomputable def sigma (a : ℝ) : ℝ := Real.cos (π / min a (2 - a))

/-- The double `sin (1/x)`-curve: `[0, 2] × [-1, 1]` points with `b = σ a` when `0 < a < 2`. -/
noncomputable def Sset : Set (ℝ × ℝ) :=
  {p | p.1 ∈ Icc (0 : ℝ) 2 ∧ p.2 ∈ Icc (-1 : ℝ) 1 ∧ (p.1 ∈ Ioo (0 : ℝ) 2 → p.2 = sigma p.1)}

/-- The parameter space `Sset × W`. -/
noncomputable def Kset : Set ((ℝ × ℝ) × ℝ) := Sset ×ˢ W

/-- The map from the parameter space onto the pages and the limit segments. -/
def Fmap (x : (ℝ × ℝ) × ℝ) : E4 := (x.1.1, x.1.2, psi x.1.1 * x.2, 0)

/-! ### Compactness of the parameter spaces -/

theorem tendsto_inv_succ : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

/-- The set `{0} ∪ {1/(n+1)}` is compact. -/
theorem isCompact_invSucc : IsCompact (insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1))) :=
  tendsto_inv_succ.isCompact_insert_range

theorem acc_even (m : ℕ) : acc (2 * m) = 1 + 1 / ((m : ℝ) + 1) := by
  simp [acc, Nat.mul_div_cancel_left m two_pos]

theorem acc_odd (m : ℕ) : acc (2 * m + 1) = -1 - 1 / ((m : ℝ) + 1) := by
  have h : (2 * m + 1) / 2 = m := by omega
  simp [acc, h, Nat.not_even_bit1]

theorem W_eq : W = (fun x ↦ 1 + x) '' insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) ∪
    (fun x ↦ -1 - x) '' insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) := by
  ext w
  change w = 1 ∨ w = -1 ∨ w ∈ range acc ↔ _
  simp only [mem_range, mem_union, mem_image, mem_insert_iff]
  constructor
  · rintro (rfl | rfl | ⟨k, rfl⟩)
    · exact Or.inl ⟨0, Or.inl rfl, by norm_num⟩
    · exact Or.inr ⟨0, Or.inl rfl, by norm_num⟩
    · obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
      · exact Or.inl ⟨_, Or.inr ⟨m, rfl⟩, (acc_even m).symm⟩
      · exact Or.inr ⟨_, Or.inr ⟨m, rfl⟩, (acc_odd m).symm⟩
  · rintro (⟨x, rfl | ⟨m, rfl⟩, rfl⟩ | ⟨x, rfl | ⟨m, rfl⟩, rfl⟩)
    · exact Or.inl (by norm_num)
    · exact Or.inr (Or.inr ⟨2 * m, acc_even m⟩)
    · exact Or.inr (Or.inl (by norm_num))
    · exact Or.inr (Or.inr ⟨2 * m + 1, acc_odd m⟩)

/-- The index set `W` is compact. -/
theorem isCompact_W : IsCompact W := by
  rw [W_eq]
  exact (isCompact_invSucc.image (continuous_const.add continuous_id)).union
    (isCompact_invSucc.image (continuous_const.sub continuous_id))

/-- The double `sin (1/x)`-curve is closed. -/
theorem isClosed_Sset : IsClosed Sset := by
  have h1 : IsClosed {p : ℝ × ℝ | p.1 ∈ Icc (0 : ℝ) 2 ∧ p.2 ∈ Icc (-1 : ℝ) 1} :=
    (isClosed_Icc.preimage continuous_fst).inter (isClosed_Icc.preimage continuous_snd)
  have h2 : IsClosed {p : ℝ × ℝ | p.1 ∈ Ioo (0 : ℝ) 2 → p.2 = sigma p.1} := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    rintro p hp
    simp only [mem_compl_iff, mem_ofPred_eq, Classical.not_imp] at hp
    obtain ⟨hp1, hp2⟩ := hp
    have hm : 0 < min p.1 (2 - p.1) := lt_min hp1.1 (by linarith [hp1.2])
    have hmin : Continuous fun q : ℝ × ℝ ↦ min q.1 (2 - q.1) :=
      continuous_fst.min (continuous_const.sub continuous_fst)
    have hc : ContinuousAt (fun q : ℝ × ℝ ↦ q.2 - sigma q.1) p :=
      continuousAt_snd.sub (Real.continuous_cos.continuousAt.comp
        (continuousAt_const.div hmin.continuousAt hm.ne'))
    have hU : {q : ℝ × ℝ | q.1 ∈ Ioo (0 : ℝ) 2 ∧ q.2 - sigma q.1 ≠ 0} ∈ 𝓝 p :=
      inter_mem (continuousAt_fst.preimage_mem_nhds (isOpen_Ioo.mem_nhds hp1))
        (hc.preimage_mem_nhds (isOpen_ne.mem_nhds (sub_ne_zero.2 hp2)))
    filter_upwards [hU] with q hq
    simp only [mem_compl_iff, mem_ofPred_eq, Classical.not_imp]
    exact ⟨hq.1, sub_ne_zero.1 hq.2⟩
  have : Sset = {p : ℝ × ℝ | p.1 ∈ Icc (0 : ℝ) 2 ∧ p.2 ∈ Icc (-1 : ℝ) 1} ∩
      {p : ℝ × ℝ | p.1 ∈ Ioo (0 : ℝ) 2 → p.2 = sigma p.1} := by
    ext q; simp [Sset, and_assoc]
  rw [this]
  exact h1.inter h2

/-- The double `sin (1/x)`-curve is compact. -/
theorem isCompact_Sset : IsCompact Sset :=
  (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset isClosed_Sset
    fun _ hp ↦ ⟨hp.1, hp.2.1⟩

/-- The parameter space is compact. -/
theorem isCompact_Kset : IsCompact Kset := isCompact_Sset.prod isCompact_W

/-- The parametrisation of the pages is continuous. -/
theorem continuous_Fmap : Continuous Fmap := by
  unfold Fmap psi
  fun_prop

/-! ### The page parametrisation -/

/-- The inverse of `alpha` on `(0, 2)`. -/
noncomputable def sInv (a : ℝ) : ℝ := (a - 1) / (1 - |a - 1|)

theorem one_add_abs_pos (s : ℝ) : 0 < 1 + |s| := by positivity

theorem alpha_of_nonneg {s : ℝ} (hs : 0 ≤ s) : alpha s = 2 - 1 / (1 + s) := by
  have h : (1 + s) ≠ 0 := by linarith
  rw [alpha, abs_of_nonneg hs]; field_simp; ring

theorem alpha_of_nonpos {s : ℝ} (hs : s ≤ 0) : alpha s = 1 / (1 - s) := by
  have h : (1 - s) ≠ 0 := by linarith
  rw [alpha, abs_of_nonpos hs, ← sub_eq_add_neg]; field_simp; ring

theorem alpha_pos (s : ℝ) : 0 < alpha s := by
  rcases le_total 0 s with hs | hs
  · rw [alpha_of_nonneg hs]
    have : 1 / (1 + s) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
    linarith
  · rw [alpha_of_nonpos hs]; exact one_div_pos.2 (by linarith)

theorem alpha_lt_two (s : ℝ) : alpha s < 2 := by
  rcases le_total 0 s with hs | hs
  · rw [alpha_of_nonneg hs]; linarith [one_div_pos.2 (show (0 : ℝ) < 1 + s by linarith)]
  · rw [alpha_of_nonpos hs]
    have : 1 / (1 - s) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
    linarith

theorem alpha_mem_Ioo (s : ℝ) : alpha s ∈ Ioo (0 : ℝ) 2 := ⟨alpha_pos s, alpha_lt_two s⟩

theorem alpha_neg (s : ℝ) : alpha (-s) = 2 - alpha s := by
  simp only [alpha, abs_neg]; ring

theorem continuous_alpha : Continuous alpha := by
  unfold alpha
  exact continuous_const.add (continuous_id.div (continuous_const.add continuous_abs)
    fun s ↦ (one_add_abs_pos s).ne')

theorem alpha_sInv {a : ℝ} (ha : a ∈ Ioo (0 : ℝ) 2) : alpha (sInv a) = a := by
  have h1 : |a - 1| < 1 := abs_sub_lt_iff.2 ⟨by linarith [ha.2], by linarith [ha.1]⟩
  have h2 : 0 < 1 - |a - 1| := by linarith
  have h3 : |sInv a| = |a - 1| / (1 - |a - 1|) := by
    rw [sInv, abs_div, abs_of_pos h2]
  have h4 : 1 + |sInv a| = 1 / (1 - |a - 1|) := by
    rw [h3]; field_simp; ring
  rw [alpha, h4, sInv]; field_simp; ring

theorem sInv_alpha (s : ℝ) : sInv (alpha s) = s := by
  have h1 : alpha s - 1 = s / (1 + |s|) := by rw [alpha]; ring
  have hp := one_add_abs_pos s
  have h2 : |alpha s - 1| = |s| / (1 + |s|) := by rw [h1, abs_div, abs_of_pos hp]
  rw [sInv, h2, h1]
  field_simp
  ring

theorem alpha_injective : Function.Injective alpha := fun s t h ↦ by
  rw [← sInv_alpha s, h, sInv_alpha]

theorem psi_alpha_pos (s : ℝ) : 0 < psi (alpha s) :=
  mul_pos (alpha_pos s) (by linarith [alpha_lt_two s])

theorem psi_pos {a : ℝ} (ha : a ∈ Ioo (0 : ℝ) 2) : 0 < psi a :=
  mul_pos ha.1 (by linarith [ha.2])

/-- On the pages, the height is `σ` of the first coordinate. -/
theorem sigma_alpha (s : ℝ) : sigma (alpha s) = -Real.cos (π * s) := by
  rcases le_total 0 s with hs | hs
  · have hm : min (alpha s) (2 - alpha s) = 1 / (1 + s) := by
      rw [alpha_of_nonneg hs, min_eq_right]
      · ring
      · have : 1 / (1 + s) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
        linarith
    rw [sigma, hm, div_div_eq_mul_div, div_one, mul_add, mul_one, add_comm, Real.cos_add_pi]
  · have hm : min (alpha s) (2 - alpha s) = 1 / (1 - s) := by
      rw [alpha_of_nonpos hs, min_eq_left]
      have : 1 / (1 - s) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
      linarith
    rw [sigma, hm, div_div_eq_mul_div, div_one, mul_sub, mul_one, Real.cos_pi_sub]

theorem mem_Sset_alpha (s : ℝ) : (alpha s, -Real.cos (π * s)) ∈ Sset :=
  ⟨⟨(alpha_pos s).le, (alpha_lt_two s).le⟩,
    ⟨by linarith [Real.cos_le_one (π * s)], by linarith [Real.neg_one_le_cos (π * s)]⟩,
    fun _ ↦ (sigma_alpha s).symm⟩

theorem pt_eq_Fmap (s w : ℝ) : pt s w = Fmap ((alpha s, -Real.cos (π * s)), w) := rfl

theorem continuous_pt : Continuous fun p : ℝ × ℝ ↦ pt p.1 p.2 := by
  unfold pt psi
  have := continuous_alpha
  fun_prop

/-- The pages and the limit segments are the image of the parameter space. -/
theorem Fmap_image_Kset : Fmap '' Kset = segI ∪ segI' ∪ ⋃ w ∈ W, line w := by
  ext x
  constructor
  · rintro ⟨⟨⟨a, b⟩, w⟩, ⟨⟨ha, hb, hab⟩, hw⟩, rfl⟩
    rcases eq_or_lt_of_le ha.1 with h0 | h0
    · subst h0; left; left; exact ⟨b, hb, by simp [Fmap, psi]⟩
    rcases eq_or_lt_of_le ha.2 with h2 | h2
    · subst h2; left; right; exact ⟨b, hb, by simp [Fmap, psi]⟩
    right
    refine mem_iUnion₂.2 ⟨w, hw, sInv a, ?_⟩
    have hI : a ∈ Ioo (0 : ℝ) 2 := ⟨h0, h2⟩
    change pt (sInv a) w = Fmap ((a, b), w)
    have hb' : b = sigma a := hab hI
    rw [pt_eq_Fmap, ← sigma_alpha, alpha_sInv hI, hb']
  · rintro ((⟨b, hb, rfl⟩ | ⟨b, hb, rfl⟩) | hx)
    · refine ⟨((0, b), 1), ⟨⟨⟨le_rfl, by norm_num⟩, hb, fun h ↦ (lt_irrefl _ h.1).elim⟩,
        mem_insert _ _⟩, by simp [Fmap, psi]⟩
    · refine ⟨((2, b), 1), ⟨⟨⟨by norm_num, le_rfl⟩, hb, fun h ↦ (lt_irrefl _ h.2).elim⟩,
        mem_insert _ _⟩, by simp [Fmap, psi]⟩
    · obtain ⟨w, hw, s, rfl⟩ := mem_iUnion₂.1 hx
      exact ⟨((alpha s, -Real.cos (π * s)), w), ⟨mem_Sset_alpha s, hw⟩, rfl⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum
