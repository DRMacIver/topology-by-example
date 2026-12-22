/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.SobolewskiContinuum`

Consolidated from 10 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SobolewskiContinuum/Defs.lean
section _Consolidated_001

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
  simp only [acc, even_two, Even.mul_right, ↓reduceIte, Nat.mul_div_cancel_left m two_pos, one_div]

theorem acc_odd (m : ℕ) : acc (2 * m + 1) = -1 - 1 / ((m : ℝ) + 1) := by
  have h : (2 * m + 1) / 2 = m := by omega
  simp only [acc, Nat.not_even_bit1, ↓reduceIte, h, one_div]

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
    ext q; simp only [Sset, mem_Icc, mem_Ioo, and_imp, and_assoc, mem_ofPred_eq, mem_inter_iff]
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
    · subst h0; left; left; exact ⟨b, hb, by simp only [Fmap, psi, sub_zero, zero_mul]⟩
    rcases eq_or_lt_of_le ha.2 with h2 | h2
    · subst h2; left; right; exact ⟨b, hb, by simp only [Fmap, psi, sub_self, mul_zero, zero_mul]⟩
    right
    refine mem_iUnion₂.2 ⟨w, hw, sInv a, ?_⟩
    have hI : a ∈ Ioo (0 : ℝ) 2 := ⟨h0, h2⟩
    change pt (sInv a) w = Fmap ((a, b), w)
    have hb' : b = sigma a := hab hI
    rw [pt_eq_Fmap, ← sigma_alpha, alpha_sInv hI, hb']
  · rintro ((⟨b, hb, rfl⟩ | ⟨b, hb, rfl⟩) | hx)
    · refine ⟨((0, b), 1), ⟨⟨⟨le_rfl, by norm_num⟩, hb, fun h ↦ (lt_irrefl _ h.1).elim⟩,
        mem_insert _ _⟩, by simp only [Fmap, psi, sub_zero, zero_mul, mul_one]⟩
    · refine ⟨((2, b), 1), ⟨⟨⟨by norm_num, le_rfl⟩, hb, fun h ↦ (lt_irrefl _ h.2).elim⟩,
        mem_insert _ _⟩, by simp only [Fmap, psi, sub_self, mul_zero, mul_one]⟩
    · obtain ⟨w, hw, s, rfl⟩ := mem_iUnion₂.1 hx
      exact ⟨((alpha s, -Real.cos (π * s)), w), ⟨mem_Sset_alpha s, hw⟩, rfl⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_001

-- Source: SobolewskiContinuum/Basic.lean
section _Consolidated_002

/-!
# A weakly chainable uniquely arcwise connected continuum: the pieces

Basic facts about the concrete model, inside `ℝ⁴`, of the continuum of M. Sobolewski
(*A weakly chainable uniquely arcwise connected continuum without the fixed point property*,
Fund. Math. 228 (2015), 81–86; read in full): coordinates of the pages, the bridges
and the arms of the 5-od, the incidences between these pieces, compactness of the continuum and
closedness of the finite stages. The concrete model (pages joined by bridges instead of
Sobolewski's identifications) is the agents' own, and so are all the arguments here.

Auxiliary lemmas live in the namespace `SobolewskiContinuum.Uac`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

namespace Uac

/-! ### Accordion indices and bridge parameters -/

theorem acc_of_even {k : ℕ} (hk : Even k) : acc k = 1 + 1 / ((k / 2 : ℕ) + 1 : ℝ) := by
  simp only [acc, hk, ↓reduceIte, one_div]

theorem acc_of_odd {k : ℕ} (hk : ¬Even k) : acc k = -1 - 1 / ((k / 2 : ℕ) + 1 : ℝ) := by
  simp only [acc, hk, ↓reduceIte, one_div]

theorem inv_pos' (k : ℕ) : 0 < 1 / ((k / 2 : ℕ) + 1 : ℝ) := by positivity

theorem one_lt_acc {k : ℕ} (hk : Even k) : 1 < acc k := by
  rw [acc_of_even hk]; linarith [inv_pos' k]

theorem acc_lt_neg_one {k : ℕ} (hk : ¬Even k) : acc k < -1 := by
  rw [acc_of_odd hk]; linarith [inv_pos' k]

theorem abs_acc (k : ℕ) : |acc k| = 1 + 1 / ((k / 2 : ℕ) + 1 : ℝ) := by
  by_cases hk : Even k
  · rw [abs_of_pos (by linarith [one_lt_acc hk]), acc_of_even hk]
  · rw [abs_of_neg (by linarith [acc_lt_neg_one hk]), acc_of_odd hk]; ring

theorem one_lt_abs_acc (k : ℕ) : 1 < |acc k| := by
  rw [abs_acc]; linarith [inv_pos' k]

theorem acc_ne_one (k : ℕ) : acc k ≠ 1 := fun h ↦ by
  have := one_lt_abs_acc k; rw [h] at this; norm_num at this

theorem acc_ne_neg_one (k : ℕ) : acc k ≠ -1 := fun h ↦ by
  have := one_lt_abs_acc k; rw [h] at this; norm_num at this

theorem acc_zero : acc 0 = 2 := by norm_num [acc]

theorem acc_injective : Function.Injective acc := by
  intro k j h
  have hpar : (Even k ↔ Even j) := by
    constructor
    · intro hk; by_contra hj
      have := one_lt_acc hk; have := acc_lt_neg_one hj; linarith
    · intro hj; by_contra hk
      have := one_lt_acc hj; have := acc_lt_neg_one hk; linarith
  have habs := congrArg (fun x ↦ |x|) h
  simp only [abs_acc] at habs
  have h1 : ((k / 2 : ℕ) + 1 : ℝ) = ((j / 2 : ℕ) + 1 : ℝ) := by
    have hk := inv_pos' k; have hj := inv_pos' j
    have : 1 / ((k / 2 : ℕ) + 1 : ℝ) = 1 / ((j / 2 : ℕ) + 1 : ℝ) := by linarith
    rwa [one_div, one_div, inv_inj] at this
  have h2 : k / 2 = j / 2 := by exact_mod_cast (add_right_cancel h1)
  rcases Nat.even_or_odd k with hk | hk
  · have hj := hpar.1 hk
    rw [← Nat.two_mul_div_two_of_even hk, ← Nat.two_mul_div_two_of_even hj, h2]
  · have hj : ¬Even j := fun hj ↦ (Nat.not_even_iff_odd.2 hk) (hpar.2 hj)
    rw [Nat.not_even_iff_odd] at hj
    rw [← Nat.two_mul_div_two_add_one_of_odd hk, ← Nat.two_mul_div_two_add_one_of_odd hj, h2]

/-- Far accordion pages are close to the pages `±1`. -/
theorem eventually_abs_acc_lt {ε : ℝ} (hε : 0 < ε) : ∃ K, ∀ k ≥ K, |acc k| < 1 + ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨2 * n, fun k hk ↦ ?_⟩
  rw [abs_acc]
  have : (n : ℝ) ≤ (k / 2 : ℕ) := by exact_mod_cast (by omega : n ≤ k / 2)
  have : 1 / ((k / 2 : ℕ) + 1 : ℝ) ≤ 1 / ((n : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by linarith)
  linarith

theorem sk_of_even {k : ℕ} (hk : Even k) : sk k = k + 1 := by
  have h : 2 * (k / 2) = k := Nat.two_mul_div_two_of_even hk
  have h' : (2 * ((k / 2 : ℕ) : ℝ)) = k := by exact_mod_cast h
  simp only [sk, hk, ↓reduceIte, h']

theorem sk_of_odd {k : ℕ} (hk : ¬Even k) : sk k = -(k + 2) := by
  have h : 2 * (k / 2) + 1 = k := Nat.two_mul_div_two_add_one_of_odd (Nat.not_even_iff_odd.1 hk)
  have h' : (2 * ((k / 2 : ℕ) : ℝ)) + 1 = k := by exact_mod_cast h
  simp only [sk, hk, ↓reduceIte]
  linarith

theorem cos_pi_sk (k : ℕ) : Real.cos (π * sk k) = -1 := by
  by_cases hk : Even k
  · have ho : Odd (k + 1) := hk.add_one
    rw [sk_of_even hk, show π * ((k : ℝ) + 1) = ((k + 1 : ℕ) : ℝ) * π by push_cast; ring,
      Real.cos_nat_mul_pi, ho.neg_one_pow]
  · have ho : Odd (k + 2) := (Nat.not_even_iff_odd.1 hk).add_even even_two
    rw [sk_of_odd hk, show π * -((k : ℝ) + 2) = -(((k + 2 : ℕ) : ℝ) * π) by push_cast; ring,
      Real.cos_neg, Real.cos_nat_mul_pi, ho.neg_one_pow]

theorem alpha_sk_of_even {k : ℕ} (hk : Even k) : alpha (sk k) = 2 - 1 / ((k : ℝ) + 2) := by
  rw [sk_of_even hk, alpha_of_nonneg (by positivity)]; ring_nf

theorem alpha_sk_of_odd {k : ℕ} (hk : ¬Even k) : alpha (sk k) = 1 / ((k : ℝ) + 3) := by
  rw [sk_of_odd hk, alpha_of_nonpos (by linarith [(k.cast_nonneg : (0 : ℝ) ≤ k)])]; ring_nf

theorem alpha_sk_injective : Function.Injective fun k ↦ alpha (sk k) := by
  intro k j h
  simp only at h
  have hk0 : (0 : ℝ) ≤ k := k.cast_nonneg
  have hj0 : (0 : ℝ) ≤ j := j.cast_nonneg
  have key : ∀ k j : ℕ, Even k → ¬Even j → alpha (sk k) ≠ alpha (sk j) := by
    intro k j hk hj h
    rw [alpha_sk_of_even hk, alpha_sk_of_odd hj] at h
    have hk0 : (0 : ℝ) ≤ k := k.cast_nonneg
    have hj0 : (0 : ℝ) ≤ j := j.cast_nonneg
    have h1 : 1 / ((k : ℝ) + 2) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) (by linarith)
    have h2 : 1 / ((j : ℝ) + 3) ≤ 1 / 3 := one_div_le_one_div_of_le (by norm_num) (by linarith)
    linarith
  by_cases hk : Even k <;> by_cases hj : Even j
  · rw [alpha_sk_of_even hk, alpha_sk_of_even hj] at h
    have : 1 / ((k : ℝ) + 2) = 1 / ((j : ℝ) + 2) := by linarith
    rw [one_div, one_div, inv_inj] at this
    exact_mod_cast add_right_cancel this
  · exact (key k j hk hj h).elim
  · exact (key j k hj hk h.symm).elim
  · rw [alpha_sk_of_odd hk, alpha_sk_of_odd hj] at h
    rw [one_div, one_div, inv_inj] at h
    exact_mod_cast add_right_cancel h

/-- Far bridges are close to the limit segments. -/
theorem eventually_alpha_sk {δ : ℝ} (hδ : 0 < δ) :
    ∃ K, ∀ k ≥ K, alpha (sk k) ≤ δ ∨ 2 - δ ≤ alpha (sk k) := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n, fun k hk ↦ ?_⟩
  have hk' : (n : ℝ) ≤ k := by exact_mod_cast hk
  by_cases he : Even k
  · right; rw [alpha_sk_of_even he]
    have : 1 / ((k : ℝ) + 2) ≤ 1 / ((n : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    linarith
  · left; rw [alpha_sk_of_odd he]
    have : 1 / ((k : ℝ) + 3) ≤ 1 / ((n : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    linarith

theorem one_lt_wPlus (k : ℕ) : 1 < wPlus k := by
  by_cases hk : Even k
  · simp only [wPlus, hk, ↓reduceIte]; exact one_lt_acc hk
  · simp only [wPlus, hk, ↓reduceIte]; exact one_lt_acc (Nat.even_add_one.2 hk)

theorem wMinus_lt_neg_one (k : ℕ) : wMinus k < -1 := by
  by_cases hk : Even k
  · simp only [wMinus, hk, ↓reduceIte]
    exact acc_lt_neg_one (fun h ↦ (Nat.even_add_one.1 h) hk)
  · simp only [wMinus, hk, ↓reduceIte]; exact acc_lt_neg_one hk

/-- The two pages joined by the bridge `k` are `acc k` and `acc (k + 1)`. -/
theorem wPlus_wMinus (k : ℕ) :
    (wPlus k = acc k ∧ wMinus k = acc (k + 1)) ∨ (wPlus k = acc (k + 1) ∧ wMinus k = acc k) := by
  by_cases hk : Even k
  · left; simp only [wPlus, hk, ↓reduceIte, wMinus, and_self]
  · right; simp only [wPlus, hk, ↓reduceIte, wMinus, and_self]

/-! ### Pages -/

@[simp] theorem pt_fst (s w : ℝ) : (pt s w).1 = alpha s := rfl
@[simp] theorem pt_b (s w : ℝ) : (pt s w).2.1 = -Real.cos (π * s) := rfl
@[simp] theorem pt_c (s w : ℝ) : (pt s w).2.2.1 = psi (alpha s) * w := rfl
@[simp] theorem pt_d (s w : ℝ) : (pt s w).2.2.2 = 0 := rfl

theorem pt_inj {s w s' w' : ℝ} (h : pt s w = pt s' w') : s = s' ∧ w = w' := by
  have h1 : s = s' := alpha_injective (congrArg Prod.fst h)
  subst h1
  have h3 := congrArg (fun q : E4 ↦ q.2.2.1) h
  simp only [pt_c] at h3
  exact ⟨rfl, mul_left_cancel₀ (psi_alpha_pos s).ne' h3⟩

theorem mem_line {q : E4} {w : ℝ} : q ∈ line w ↔ ∃ s, pt s w = q := Iff.rfl

theorem pt_mem_line (s w : ℝ) : pt s w ∈ line w := ⟨s, rfl⟩

theorem line_disjoint {w w' : ℝ} (h : w ≠ w') : Disjoint (line w) (line w') := by
  rw [Set.disjoint_left]
  rintro _ ⟨s, rfl⟩ ⟨s', h'⟩
  exact h (pt_inj h').2.symm

/-- The page index of a point: `c / ψ(a)`. -/
noncomputable def omega (q : E4) : ℝ := q.2.2.1 / psi q.1

theorem omega_pt (s w : ℝ) : omega (pt s w) = w := by
  simp only [omega, pt_c, pt_fst]; field_simp [(psi_alpha_pos s).ne']

theorem fst_mem_Ioo_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : q.1 ∈ Ioo (0 : ℝ) 2 := by
  obtain ⟨s, rfl⟩ := h; exact alpha_mem_Ioo s

theorem b_eq_sigma_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : q.2.1 = sigma q.1 := by
  obtain ⟨s, rfl⟩ := h; simp only [pt_b, pt_fst, sigma_alpha]

theorem d_eq_zero_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : q.2.2.2 = 0 := by
  obtain ⟨s, rfl⟩ := h; rfl

theorem omega_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : omega q = w := by
  obtain ⟨s, rfl⟩ := h; exact omega_pt s w

theorem neg_one_le_b_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : -1 ≤ q.2.1 := by
  obtain ⟨s, rfl⟩ := h; simp only [pt_b]; linarith [Real.cos_le_one (π * s)]

/-- A point over `(0, 2)` with `b = σ(a)` and `d = 0` lies on the page of index `ω`. -/
theorem mem_line_omega {q : E4} (h1 : q.1 ∈ Ioo (0 : ℝ) 2) (h2 : q.2.1 = sigma q.1)
    (h3 : q.2.2.2 = 0) : q ∈ line (omega q) := by
  refine ⟨sInv q.1, ?_⟩
  obtain ⟨a, b, c, d⟩ := q
  simp only at h1 h2 h3
  have hp := psi_pos h1
  simp only [pt, omega, alpha_sInv h1, h2, h3, ← sigma_alpha (sInv a)]
  refine Prod.ext rfl (Prod.ext rfl (Prod.ext ?_ rfl))
  simp only
  field_simp

/-! ### Bridges -/

theorem bridgePt_zero (k : ℕ) : bridgePt k 0 = pt (sk k) (wPlus k) := by
  simp only [bridgePt, pt, Real.cos_zero, Real.sin_zero]
  refine Prod.ext rfl (Prod.ext rfl (Prod.ext ?_ ?_)) <;> simp only <;> ring

theorem bridgePt_pi (k : ℕ) : bridgePt k π = pt (sk k) (wMinus k) := by
  simp only [bridgePt, pt, Real.cos_pi, Real.sin_pi]
  refine Prod.ext rfl (Prod.ext rfl (Prod.ext ?_ ?_)) <;> simp only <;> ring

theorem continuous_bridgePt (k : ℕ) : Continuous (bridgePt k) := by
  unfold bridgePt; fun_prop

theorem isCompact_bridge (k : ℕ) : IsCompact (bridge k) :=
  isCompact_Icc.image (continuous_bridgePt k)

theorem fst_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) : q.1 = alpha (sk k) := by
  obtain ⟨θ, -, rfl⟩ := h; rfl

theorem b_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) : q.2.1 = 1 := by
  obtain ⟨θ, -, rfl⟩ := h; simp only [bridgePt, cos_pi_sk, neg_neg]

theorem b_eq_sigma_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) : q.2.1 = sigma q.1 := by
  rw [b_of_mem_bridge h, fst_of_mem_bridge h, sigma_alpha, cos_pi_sk]; norm_num

theorem half_diff_pos (k : ℕ) : 0 < (wPlus k - wMinus k) / 2 := by
  linarith [one_lt_wPlus k, wMinus_lt_neg_one k]

/-- A point of a bridge with `d = 0` is one of its two ends. -/
theorem eq_end_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) (hd : q.2.2.2 = 0) :
    q = pt (sk k) (wPlus k) ∨ q = pt (sk k) (wMinus k) := by
  obtain ⟨θ, hθ, rfl⟩ := h
  have hd' : psi (alpha (sk k)) * ((wPlus k - wMinus k) / 2 * Real.sin θ) = 0 := hd
  have hs : Real.sin θ = 0 := by
    rcases mul_eq_zero.1 hd' with h | h
    · exact absurd h (psi_alpha_pos _).ne'
    · rcases mul_eq_zero.1 h with h | h
      · exact absurd h (half_diff_pos k).ne'
      · exact h
  rcases eq_or_lt_of_le hθ.1 with h0 | h0
  · left; rw [← h0, bridgePt_zero]
  rcases eq_or_lt_of_le hθ.2 with hπ | hπ
  · right; rw [hπ, bridgePt_pi]
  exact absurd hs (Real.sin_pos_of_pos_of_lt_pi h0 hπ).ne'

theorem bridge_inter_line {q : E4} {k : ℕ} {w : ℝ} (h : q ∈ bridge k) (hl : q ∈ line w) :
    q = pt (sk k) w ∧ (w = wPlus k ∨ w = wMinus k) := by
  obtain ⟨s, rfl⟩ := hl
  rcases eq_end_of_mem_bridge h rfl with h' | h'
  · obtain ⟨rfl, rfl⟩ := pt_inj h'; exact ⟨rfl, Or.inl rfl⟩
  · obtain ⟨rfl, rfl⟩ := pt_inj h'; exact ⟨rfl, Or.inr rfl⟩

theorem bridge_disjoint {k j : ℕ} (h : k ≠ j) : Disjoint (bridge k) (bridge j) := by
  rw [Set.disjoint_left]
  intro q hk hj
  exact h (alpha_sk_injective ((fst_of_mem_bridge hk).symm.trans (fst_of_mem_bridge hj)))

theorem injOn_c_bridge (k : ℕ) : InjOn (fun q : E4 ↦ q.2.2.1) (bridge k) := by
  rintro _ ⟨θ, hθ, rfl⟩ _ ⟨θ', hθ', rfl⟩ h
  simp only [bridgePt] at h
  have hp := psi_alpha_pos (sk k)
  have hd := half_diff_pos k
  have hc : Real.cos θ = Real.cos θ' := by
    have := mul_left_cancel₀ hp.ne' h
    have := add_left_cancel this
    exact mul_left_cancel₀ hd.ne' this
  rw [Real.injOn_cos hθ hθ' hc]

/-! ### The 5-od -/

theorem mem_segment4 {x y q : E4} : q ∈ segment ℝ x y ↔ ∃ θ ∈ Icc (0 : ℝ) 1,
    q.1 = x.1 + θ * (y.1 - x.1) ∧ q.2.1 = x.2.1 + θ * (y.2.1 - x.2.1) ∧
      q.2.2.1 = x.2.2.1 + θ * (y.2.2.1 - x.2.2.1) ∧
        q.2.2.2 = x.2.2.2 + θ * (y.2.2.2 - x.2.2.2) := by
  rw [segment_eq_image', mem_image]
  constructor
  · rintro ⟨θ, hθ, rfl⟩
    exact ⟨θ, hθ, by simp, by simp, by simp, by simp⟩
  · rintro ⟨θ, hθ, h1, h2, h3, h4⟩
    refine ⟨θ, hθ, Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_))⟩ <;> simp [*]

/-- The profile of the arms ending at `A`, `C`, `Q`. -/
noncomputable def gA (b : ℝ) : ℝ := min 1 (b + 3)

theorem gA_nonneg {b : ℝ} (hb : -3 ≤ b) : 0 ≤ gA b := le_min zero_le_one (by linarith)

theorem gA_eq_zero {b : ℝ} (h : gA b = 0) : b = -3 := by
  unfold gA at h
  rcases min_cases (1 : ℝ) (b + 3) with ⟨h1, -⟩ | ⟨h1, -⟩ <;> rw [h1] at h <;> linarith

theorem gA_of_le {b : ℝ} (hb : -2 ≤ b) : gA b = 1 := min_eq_left (by linarith)

theorem gA_of_ge {b : ℝ} (hb : b ≤ -2) : gA b = b + 3 := min_eq_right (by linarith)

/-- Coordinate description of the arms ending at `A`, `C`, `Q`: `a = 1`, `c = m · gA b`. -/
def ArmP (m : ℝ) (q : E4) : Prop :=
  q.1 = 1 ∧ q.2.1 ∈ Icc (-3 : ℝ) (-1) ∧ q.2.2.1 = m * gA q.2.1 ∧ q.2.2.2 = 0

theorem arm_eq (m : ℝ) :
    segment ℝ ((1 : ℝ), (-1 : ℝ), m, (0 : ℝ)) (1, -2, m, 0) ∪ segment ℝ (1, -2, m, 0) ptO =
      {q | ArmP m q} := by
  ext q
  simp only [mem_union, mem_segment4, ptO, mem_ofPred_eq, ArmP, mem_Icc]
  constructor
  · rintro (⟨θ, hθ, h1, h2, h3, h4⟩ | ⟨θ, hθ, h1, h2, h3, h4⟩)
    · rw [h2, gA_of_le (by linarith [hθ.2])]
      exact ⟨by linarith, ⟨by linarith [hθ.2], by linarith [hθ.1]⟩, by linarith, by linarith⟩
    · rw [h2, gA_of_ge (by linarith [hθ.1])]
      exact ⟨by linarith, ⟨by linarith [hθ.2], by linarith [hθ.1]⟩, by rw [h3]; ring,
        by linarith⟩
  · rintro ⟨h1, ⟨hb1, hb2⟩, h3, h4⟩
    rcases le_total (-2) q.2.1 with hb | hb
    · left
      rw [gA_of_le hb] at h3
      exact ⟨-1 - q.2.1, ⟨by linarith, by linarith⟩, by linarith, by ring, by linarith,
        by linarith⟩
    · right
      rw [gA_of_ge hb] at h3
      exact ⟨-2 - q.2.1, ⟨by linarith, by linarith⟩, by linarith, by ring, by rw [h3]; ring,
        by linarith⟩

theorem armA_eq : armA = {q | ArmP 1 q} := arm_eq 1
theorem armC_eq : armC = {q | ArmP (-1) q} := arm_eq (-1)
theorem armQ_eq : armQ = {q | ArmP 2 q} := arm_eq 2

/-- Coordinate description of the arms ending at `D` (`e = 0`, `lo = 0`, `hi = 1`) and `B`
(`e = 2`, `lo = 1`, `hi = 2`). -/
def ArmH (e lo hi : ℝ) (q : E4) : Prop :=
  q.2.2.1 = 0 ∧ q.2.2.2 = 0 ∧
    ((q.1 = e ∧ q.2.1 ∈ Icc (-3 : ℝ) (-1)) ∨ (q.2.1 = -3 ∧ q.1 ∈ Icc lo hi))

theorem armD_eq : armD = {q | ArmH 0 0 1 q} := by
  ext q
  simp only [armD, mem_union, mem_segment4, ptO, mem_ofPred_eq, ArmH, mem_Icc]
  constructor
  · rintro (⟨θ, hθ, h1, h2, h3, h4⟩ | ⟨θ, hθ, h1, h2, h3, h4⟩)
    · exact ⟨by linarith, by linarith, Or.inl ⟨by linarith,
        ⟨by linarith [hθ.2], by linarith [hθ.1]⟩⟩⟩
    · exact ⟨by linarith, by linarith, Or.inr ⟨by linarith,
        ⟨by linarith [hθ.1], by linarith [hθ.2]⟩⟩⟩
  · rintro ⟨h3, h4, ⟨h1, hb1, hb2⟩ | ⟨h2, ha1, ha2⟩⟩
    · exact Or.inl ⟨(-1 - q.2.1) / 2, ⟨by linarith, by linarith⟩, by linarith, by ring,
        by linarith, by linarith⟩
    · exact Or.inr ⟨q.1, ⟨ha1, ha2⟩, by ring, by linarith, by linarith, by linarith⟩

theorem armB_eq : armB = {q | ArmH 2 1 2 q} := by
  ext q
  simp only [armB, mem_union, mem_segment4, ptO, mem_ofPred_eq, ArmH, mem_Icc]
  constructor
  · rintro (⟨θ, hθ, h1, h2, h3, h4⟩ | ⟨θ, hθ, h1, h2, h3, h4⟩)
    · exact ⟨by linarith, by linarith, Or.inl ⟨by linarith,
        ⟨by linarith [hθ.2], by linarith [hθ.1]⟩⟩⟩
    · exact ⟨by linarith, by linarith, Or.inr ⟨by linarith,
        ⟨by linarith [hθ.2], by linarith [hθ.1]⟩⟩⟩
  · rintro ⟨h3, h4, ⟨h1, hb1, hb2⟩ | ⟨h2, ha1, ha2⟩⟩
    · exact Or.inl ⟨(-1 - q.2.1) / 2, ⟨by linarith, by linarith⟩, by linarith, by ring,
        by linarith, by linarith⟩
    · exact Or.inr ⟨2 - q.1, ⟨by linarith, by linarith⟩, by ring, by linarith, by linarith,
        by linarith⟩

theorem b_le_of_armP {m : ℝ} {q : E4} (h : ArmP m q) : q.2.1 ≤ -1 := h.2.1.2
theorem b_le_of_armH {e lo hi : ℝ} {q : E4} (h : ArmH e lo hi q) : q.2.1 ≤ -1 := by
  rcases h.2.2 with h | h
  · exact h.2.2
  · linarith [h.1]

/-- The 5-od as a union of coordinate pieces. -/
theorem mem_fiveOd {q : E4} : q ∈ fiveOd ↔
    ArmP 1 q ∨ ArmH 2 1 2 q ∨ ArmP (-1) q ∨ ArmH 0 0 1 q ∨ ArmP 2 q := by
  simp only [fiveOd, armA_eq, armB_eq, armC_eq, armD_eq, armQ_eq, mem_union, mem_ofPred_eq]
  tauto

theorem b_le_of_mem_fiveOd {q : E4} (h : q ∈ fiveOd) : q.2.1 ≤ -1 := by
  rcases mem_fiveOd.1 h with h | h | h | h | h <;>
    first | exact b_le_of_armP h | exact b_le_of_armH h

theorem fst_mem_Icc_of_mem_fiveOd {q : E4} (h : q ∈ fiveOd) : q.1 ∈ Icc (0 : ℝ) 2 := by
  rcases mem_fiveOd.1 h with h | h | h | h | h
  · rw [h.1]; norm_num
  · rcases h.2.2 with h | h
    · rw [h.1]; norm_num
    · exact ⟨by linarith [h.2.1], h.2.2⟩
  · rw [h.1]; norm_num
  · rcases h.2.2 with h | h
    · rw [h.1]; norm_num
    · exact ⟨h.2.1, by linarith [h.2.2]⟩
  · rw [h.1]; norm_num

/-- Points of the 5-od at height `-1` are its five ends. -/
theorem eq_of_mem_fiveOd_b {q : E4} (h : q ∈ fiveOd) (hb : q.2.1 = -1) :
    q = (1, -1, 1, 0) ∨ q = (2, -1, 0, 0) ∨ q = (1, -1, -1, 0) ∨ q = (0, -1, 0, 0) ∨
      q = (1, -1, 2, 0) := by
  obtain ⟨a, b, c, d⟩ := q
  simp only at hb
  subst hb
  rcases mem_fiveOd.1 h with h | h | h | h | h
  · obtain ⟨h1, -, h3, h4⟩ := h
    simp only at h1 h3 h4
    rw [gA_of_le (by norm_num)] at h3
    left; simp only [h1, h3, mul_one, h4]
  · obtain ⟨h3, h4, ⟨h1, -⟩ | ⟨h2, -⟩⟩ := h
    · simp only at h1 h3 h4; right; left; simp only [h1, h3, h4]
    · norm_num at h2
  · obtain ⟨h1, -, h3, h4⟩ := h
    simp only at h1 h3 h4
    rw [gA_of_le (by norm_num)] at h3
    right; right; left; simp only [h1, h3, mul_one, h4]
  · obtain ⟨h3, h4, ⟨h1, -⟩ | ⟨h2, -⟩⟩ := h
    · simp only at h1 h3 h4; right; right; right; left; simp only [h1, h3, h4]
    · norm_num at h2
  · obtain ⟨h1, -, h3, h4⟩ := h
    simp only at h1 h3 h4
    rw [gA_of_le (by norm_num)] at h3
    right; right; right; right; simp only [h1, h3, mul_one, h4]

theorem psi_alpha_zero : psi (alpha 0) = 1 := by norm_num [alpha, psi]

theorem pt_zero (w : ℝ) : pt 0 w = (1, -1, w, 0) := by
  simp [pt, alpha, psi]; norm_num

/-- A page point in the 5-od is one of `A = pt 0 1`, `C = pt 0 (-1)`, `Q = pt 0 2`. -/
theorem pt_mem_fiveOd {s w : ℝ} (h : pt s w ∈ fiveOd) : s = 0 ∧ (w = 1 ∨ w = -1 ∨ w = 2) := by
  have hb : (pt s w).2.1 = -1 :=
    le_antisymm (b_le_of_mem_fiveOd h) (neg_one_le_b_of_mem_line (pt_mem_line s w))
  have ha := alpha_mem_Ioo s
  rcases eq_of_mem_fiveOd_b h hb with h' | h' | h' | h' | h' <;>
    have h1 := congrArg Prod.fst h' <;> have h3 := congrArg (fun q : E4 ↦ q.2.2.1) h' <;>
    simp only [pt_fst, pt_c] at h1 h3
  · have hs : s = 0 := alpha_injective (by rw [h1]; simp only [alpha, abs_zero, add_zero, div_one])
    subst hs; rw [psi_alpha_zero, one_mul] at h3; exact ⟨rfl, Or.inl h3⟩
  · linarith [ha.2]
  · have hs : s = 0 := alpha_injective (by rw [h1]; simp only [alpha, abs_zero, add_zero, div_one])
    subst hs; rw [psi_alpha_zero, one_mul] at h3; exact ⟨rfl, Or.inr (Or.inl h3)⟩
  · linarith [ha.1]
  · have hs : s = 0 := alpha_injective (by rw [h1]; simp only [alpha, abs_zero, add_zero, div_one])
    subst hs; rw [psi_alpha_zero, one_mul] at h3; exact ⟨rfl, Or.inr (Or.inr h3)⟩

theorem isCompact_segment4 (x y : E4) : IsCompact (segment ℝ x y) := by
  rw [segment_eq_image']; exact isCompact_Icc.image (by fun_prop)

theorem isCompact_arm (m : ℝ) : IsCompact {q | ArmP m q} := by
  rw [← arm_eq]; exact (isCompact_segment4 _ _).union (isCompact_segment4 _ _)

theorem isCompact_fiveOd : IsCompact fiveOd := by
  have h : ∀ x y z : E4, IsCompact (segment ℝ x y ∪ segment ℝ y z) :=
    fun _ _ _ ↦ (isCompact_segment4 _ _).union (isCompact_segment4 _ _)
  exact ((((h _ _ _).union (h _ _ _)).union (h _ _ _)).union (h _ _ _)).union (h _ _ _)

/-! ### Limit segments and closures of pages -/

theorem of_mem_segI {q : E4} (h : q ∈ segI) :
    q.1 = 0 ∧ q.2.1 ∈ Icc (-1 : ℝ) 1 ∧ q.2.2.1 = 0 ∧ q.2.2.2 = 0 := by
  obtain ⟨b, hb, rfl⟩ := h; exact ⟨rfl, hb, rfl, rfl⟩

theorem of_mem_segI' {q : E4} (h : q ∈ segI') :
    q.1 = 2 ∧ q.2.1 ∈ Icc (-1 : ℝ) 1 ∧ q.2.2.1 = 0 ∧ q.2.2.2 = 0 := by
  obtain ⟨b, hb, rfl⟩ := h; exact ⟨rfl, hb, rfl, rfl⟩

theorem isCompact_segI : IsCompact segI := isCompact_Icc.image (by fun_prop)
theorem isCompact_segI' : IsCompact segI' := isCompact_Icc.image (by fun_prop)

theorem Fmap_image_subset (V : Set ℝ) :
    Fmap '' (Sset ×ˢ V) ⊆ segI ∪ segI' ∪ ⋃ w ∈ V, line w := by
  rintro x ⟨⟨⟨a, b⟩, w⟩, ⟨⟨ha, hb, hab⟩, hw⟩, rfl⟩
  rcases eq_or_lt_of_le ha.1 with h0 | h0
  · subst h0; left; left; exact ⟨b, hb, by simp only [Fmap, psi, sub_zero, zero_mul]⟩
  rcases eq_or_lt_of_le ha.2 with h2 | h2
  · subst h2; left; right; exact ⟨b, hb, by simp only [Fmap, psi, sub_self, mul_zero, zero_mul]⟩
  right
  have hI : a ∈ Ioo (0 : ℝ) 2 := ⟨h0, h2⟩
  refine mem_iUnion₂.2 ⟨w, hw, sInv a, ?_⟩
  change pt (sInv a) w = Fmap ((a, b), w)
  rw [pt_eq_Fmap, ← sigma_alpha, alpha_sInv hI, show b = sigma a from hab hI]

theorem line_subset_Fmap_image (w : ℝ) : line w ⊆ Fmap '' (Sset ×ˢ {w}) := by
  rintro _ ⟨s, rfl⟩
  exact ⟨((alpha s, -Real.cos (π * s)), w), ⟨mem_Sset_alpha s, rfl⟩, rfl⟩

/-- The closure of a page adds at most the two limit segments. -/
theorem closure_line_subset (w : ℝ) : closure (line w) ⊆ line w ∪ segI ∪ segI' := by
  have hc : IsCompact (Fmap '' (Sset ×ˢ {w})) :=
    (isCompact_Sset.prod isCompact_singleton).image continuous_Fmap
  refine (closure_minimal (line_subset_Fmap_image w) hc.isClosed).trans ?_
  refine (Fmap_image_subset {w}).trans ?_
  rintro x ((h | h) | h)
  · exact Or.inl (Or.inr h)
  · exact Or.inr h
  · obtain ⟨w', hw', hx⟩ := mem_iUnion₂.1 h
    rw [mem_singleton_iff.1 hw'] at hx
    exact Or.inl (Or.inl hx)

/-- Adding a page to a closed set containing both limit segments keeps it closed. -/
theorem isClosed_union_line {T : Set E4} (hT : IsClosed T) (hI : segI ∪ segI' ⊆ T) (w : ℝ) :
    IsClosed (T ∪ line w) := by
  rw [← closure_subset_iff_isClosed, closure_union, hT.closure_eq]
  refine union_subset subset_union_left ((closure_line_subset w).trans ?_)
  rintro x ((h | h) | h)
  · exact Or.inr h
  · exact Or.inl (hI (Or.inl h))
  · exact Or.inl (hI (Or.inr h))

/-! ### Compactness of the continuum -/

/-- The parameters of the bridges with even index. -/
noncomputable def brE (m : ℕ) : ℝ × ℝ × ℝ :=
  (alpha (sk (2 * m)), wPlus (2 * m), wMinus (2 * m))

/-- The parameters of the bridges with odd index. -/
noncomputable def brO (m : ℕ) : ℝ × ℝ × ℝ :=
  (alpha (sk (2 * m + 1)), wPlus (2 * m + 1), wMinus (2 * m + 1))

theorem even_two_mul' (m : ℕ) : Even (2 * m) := even_two_mul m
theorem not_even_two_mul_add_one (m : ℕ) : ¬Even (2 * m + 1) := Nat.not_even_bit1 m

theorem tendsto_brE : Tendsto brE atTop (𝓝 (2, 1, -1)) := by
  have h1 : (fun m : ℕ ↦ alpha (sk (2 * m))) =
      fun m : ℕ ↦ 2 - (1 / 2) * (1 / ((m : ℝ) + 1)) := by
    funext m; rw [alpha_sk_of_even (even_two_mul' m)]; push_cast; field_simp
  have h2 : (fun m : ℕ ↦ wPlus (2 * m)) = fun m : ℕ ↦ 1 + 1 / ((m : ℝ) + 1) := by
    funext m; simp only [wPlus, even_two_mul' m, ↓reduceIte, acc_even, one_div]
  have h3 : (fun m : ℕ ↦ wMinus (2 * m)) = fun m : ℕ ↦ -1 - 1 / ((m : ℝ) + 1) := by
    funext m; simp only [wMinus, even_two_mul' m, ↓reduceIte, acc_odd, one_div]
  refine Tendsto.prodMk_nhds ?_ (Tendsto.prodMk_nhds ?_ ?_)
  · rw [h1]
    simpa using (tendsto_const_nhds (x := (2 : ℝ))).sub (tendsto_inv_succ.const_mul (1 / 2 : ℝ))
  · rw [h2]; simpa only [one_div, add_zero] using tendsto_inv_succ.const_add (1 : ℝ)
  · rw [h3]; simpa only [one_div,
      sub_zero] using (tendsto_const_nhds (x := (-1 : ℝ))).sub tendsto_inv_succ

theorem tendsto_brO : Tendsto brO atTop (𝓝 (0, 1, -1)) := by
  have hs : Tendsto (fun m : ℕ ↦ 1 / ((m : ℝ) + 1 + 1)) atTop (𝓝 0) := by
    have := tendsto_inv_succ.comp (tendsto_add_atTop_nat 1)
    refine this.congr fun m ↦ ?_
    simp only [one_div, Function.comp_apply, Nat.cast_add, Nat.cast_one]
  have h1 : (fun m : ℕ ↦ alpha (sk (2 * m + 1))) =
      fun m : ℕ ↦ (1 / 2) * (1 / ((m : ℝ) + 1 + 1)) := by
    funext m; rw [alpha_sk_of_odd (not_even_two_mul_add_one m)]; push_cast; field_simp; ring
  have h2 : (fun m : ℕ ↦ wPlus (2 * m + 1)) = fun m : ℕ ↦ 1 + 1 / ((m : ℝ) + 1 + 1) := by
    funext m
    have : 2 * m + 1 + 1 = 2 * (m + 1) := by ring
    simp only [wPlus, not_even_two_mul_add_one m, ↓reduceIte, this, acc_even]; push_cast; ring
  have h3 : (fun m : ℕ ↦ wMinus (2 * m + 1)) = fun m : ℕ ↦ -1 - 1 / ((m : ℝ) + 1) := by
    funext m; simp only [wMinus, not_even_two_mul_add_one m, ↓reduceIte, acc_odd, one_div]
  refine Tendsto.prodMk_nhds ?_ (Tendsto.prodMk_nhds ?_ ?_)
  · rw [h1]; simpa only [one_div, mul_zero] using hs.const_mul (1 / 2 : ℝ)
  · rw [h2]; simpa only [one_div, add_zero] using hs.const_add (1 : ℝ)
  · rw [h3]; simpa only [one_div,
      sub_zero] using (tendsto_const_nhds (x := (-1 : ℝ))).sub tendsto_inv_succ

/-- The parameter set of all bridges, with the two degenerate limits. -/
noncomputable def brSet : Set (ℝ × ℝ × ℝ) :=
  insert (2, 1, -1) (range brE) ∪ insert (0, 1, -1) (range brO)

theorem isCompact_brSet : IsCompact brSet :=
  tendsto_brE.isCompact_insert_range.union tendsto_brO.isCompact_insert_range

/-- The bridge map on parameters. -/
noncomputable def brMap (x : (ℝ × ℝ × ℝ) × ℝ) : E4 :=
  (x.1.1, 1, psi x.1.1 * ((x.1.2.1 + x.1.2.2) / 2 + (x.1.2.1 - x.1.2.2) / 2 * Real.cos x.2),
    psi x.1.1 * ((x.1.2.1 - x.1.2.2) / 2 * Real.sin x.2))

theorem continuous_brMap : Continuous brMap := by unfold brMap psi; fun_prop

theorem bridgePt_eq_brMap (k : ℕ) (θ : ℝ) :
    bridgePt k θ = brMap ((alpha (sk k), wPlus k, wMinus k), θ) := by
  simp only [bridgePt, brMap, cos_pi_sk, neg_neg]

theorem brMap_image_subset :
    brMap '' (brSet ×ˢ Icc 0 π) ⊆ (⋃ k, bridge k) ∪ segI ∪ segI' := by
  rintro _ ⟨⟨u, θ⟩, ⟨hu, hθ⟩, rfl⟩
  rcases hu with (rfl | ⟨m, rfl⟩) | (rfl | ⟨m, rfl⟩)
  · right; exact ⟨1, ⟨by norm_num, le_rfl⟩, by simp [brMap, psi]⟩
  · left; left; exact mem_iUnion.2 ⟨2 * m, θ, hθ, bridgePt_eq_brMap _ _⟩
  · left; right; exact ⟨1, ⟨by norm_num, le_rfl⟩, by simp [brMap, psi]⟩
  · left; left; exact mem_iUnion.2 ⟨2 * m + 1, θ, hθ, bridgePt_eq_brMap _ _⟩

theorem bridges_subset_brMap_image : (⋃ k, bridge k) ⊆ brMap '' (brSet ×ˢ Icc 0 π) := by
  intro x hx
  obtain ⟨k, θ, hθ, rfl⟩ := mem_iUnion.1 hx
  refine ⟨((alpha (sk k), wPlus k, wMinus k), θ), ⟨?_, hθ⟩, (bridgePt_eq_brMap k θ).symm⟩
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · exact Or.inl (Or.inr ⟨m, rfl⟩)
  · exact Or.inr (Or.inr ⟨m, rfl⟩)

theorem one_mem_W : (1 : ℝ) ∈ W := mem_insert _ _
theorem neg_one_mem_W : (-1 : ℝ) ∈ W := mem_insert_of_mem _ (mem_insert _ _)
theorem acc_mem_W (k : ℕ) : acc k ∈ W := mem_insert_of_mem _ (mem_insert_of_mem _ ⟨k, rfl⟩)

theorem countable_W : W.Countable :=
  ((countable_range acc).insert _).insert _

end Uac

open Uac

/-! ### Membership in the continuum -/

/-- The left limit segment lies in the continuum. -/
theorem segI_subset_Xset : segI ⊆ Xset := fun _ h ↦ Or.inl (Or.inl (Or.inl (Or.inl h)))

/-- The right limit segment lies in the continuum. -/
theorem segI'_subset_Xset : segI' ⊆ Xset := fun _ h ↦ Or.inl (Or.inl (Or.inl (Or.inr h)))

/-- The pieces of the continuum. -/
theorem mem_Xset {q : E4} : q ∈ Xset ↔ q ∈ segI ∨ q ∈ segI' ∨ (∃ w ∈ W, q ∈ line w) ∨
    (∃ k, q ∈ bridge k) ∨ q ∈ fiveOd := by
  simp only [Xset, mem_union, mem_iUnion, exists_prop, or_assoc]

/-- The continuum is compact. -/
theorem isCompact_Xset : IsCompact Xset := by
  have hK : IsCompact (Fmap '' Kset ∪ brMap '' (brSet ×ˢ Icc 0 π) ∪ fiveOd) :=
    ((isCompact_Kset.image continuous_Fmap).union
      ((isCompact_brSet.prod isCompact_Icc).image continuous_brMap)).union isCompact_fiveOd
  convert hK using 1
  apply Subset.antisymm
  · intro q hq
    rcases mem_Xset.1 hq with h | h | ⟨w, hw, h⟩ | ⟨k, h⟩ | h
    · exact Or.inl (Or.inl (Fmap_image_Kset ▸ Or.inl (Or.inl h)))
    · exact Or.inl (Or.inl (Fmap_image_Kset ▸ Or.inl (Or.inr h)))
    · exact Or.inl (Or.inl (Fmap_image_Kset ▸ Or.inr (mem_iUnion₂.2 ⟨w, hw, h⟩)))
    · exact Or.inl (Or.inr (bridges_subset_brMap_image (mem_iUnion.2 ⟨k, h⟩)))
    · exact Or.inr h
  · rintro q ((h | h) | h)
    · rw [Fmap_image_Kset] at h
      rcases h with (h | h) | h
      · exact segI_subset_Xset h
      · exact segI'_subset_Xset h
      · obtain ⟨w, hw, h⟩ := mem_iUnion₂.1 h
        exact line_subset_Xset hw h
    · rcases brMap_image_subset h with (h | h) | h
      · obtain ⟨k, h⟩ := mem_iUnion.1 h; exact bridge_subset_Xset k h
      · exact segI_subset_Xset h
      · exact segI'_subset_Xset h
    · exact fiveOd_subset_Xset h


end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_002

-- Source: SobolewskiContinuum/FpfPages.lean
section _Consolidated_003

/-!
# A fixed-point-free self-map of the Sobolewski continuum: the pages

This is the first part of the construction of a continuous self-map without fixed points of the
concrete model `Xset ⊆ ℝ⁴` of the continuum of M. Sobolewski (*A weakly chainable uniquely
arcwise connected continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86;
read in full). The mechanism follows the paper: the pages are
shifted along the accordion (`sh`), each page is mapped to the next one by the reflection
`s ↦ -f s` of the parameter, with `f` stretching `[0, 1]` onto `[0, 3]`, and the two limit
segments are exchanged. The concrete formulas, and the model itself, are the agents' own.

Here we define the map `G1 : ℝ⁴ → ℝ⁴` used on the pages and the limit segments, show that it
is continuous on their union `Fmap '' Kset`, that it maps that union into the continuum, and
that it has no fixed point there. The key tool is `continuousOn_image_of_isCompact`: a map is
continuous on the continuous image of a compact set as soon as its composite with the
parametrisation is continuous.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf

/-! ### Continuity on a compact image -/

/-- A map `G` is continuous on the image `F '' K` of a compact closed set under a continuous map
into a Hausdorff space as soon as `G ∘ F` agrees on `K` with a function continuous on `K`. -/
theorem continuousOn_image_of_isCompact {α β γ : Type*} [TopologicalSpace α]
    [TopologicalSpace β] [T2Space β] [TopologicalSpace γ] {K : Set α} (hK : IsCompact K)
    (hKc : IsClosed K) {F : α → β} (hF : Continuous F) {G : β → γ} {H : α → γ}
    (hH : ContinuousOn H K) (hGH : ∀ x ∈ K, G (F x) = H x) : ContinuousOn G (F '' K) := by
  rw [continuousOn_iff_isClosed]
  intro t ht
  refine ⟨F '' (K ∩ H ⁻¹' t), ?_, ?_⟩
  · exact ((hK.of_isClosed_subset (hH.preimage_isClosed_of_isClosed hKc ht)
      inter_subset_left).image hF).isClosed
  · ext y
    simp only [mem_inter_iff, mem_preimage, mem_image]
    constructor
    · rintro ⟨hy, x, hx, rfl⟩
      exact ⟨⟨x, ⟨hx, by rwa [← hGH x hx]⟩, rfl⟩, x, hx, rfl⟩
    · rintro ⟨⟨x, ⟨hx, hxt⟩, rfl⟩, hy⟩
      exact ⟨by rwa [hGH x hx], hy⟩

/-! ### Membership in the continuum -/

/-- The left limit segment lies in the continuum. -/
theorem mem_Xset_of_segI {y : E4} (h : y ∈ segI) : y ∈ Xset :=
  Or.inl (Or.inl (Or.inl (Or.inl h)))

/-- The right limit segment lies in the continuum. -/
theorem mem_Xset_of_segI' {y : E4} (h : y ∈ segI') : y ∈ Xset :=
  Or.inl (Or.inl (Or.inl (Or.inr h)))

/-- Each page of index in `W` lies in the continuum. -/
theorem mem_Xset_of_line {y : E4} {w : ℝ} (hw : w ∈ W) (h : y ∈ line w) : y ∈ Xset :=
  Or.inl (Or.inl (Or.inr (mem_iUnion₂.2 ⟨w, hw, h⟩)))

/-- Each bridge lies in the continuum. -/
theorem mem_Xset_of_bridge {y : E4} {k : ℕ} (h : y ∈ bridge k) : y ∈ Xset :=
  Or.inl (Or.inr (mem_iUnion.2 ⟨k, h⟩))

/-- The 5-od lies in the continuum. -/
theorem mem_Xset_of_fiveOd {y : E4} (h : y ∈ fiveOd) : y ∈ Xset := Or.inr h

/-! ### The page indices -/

/-- The value of `acc` at `2m + 2`. -/
theorem acc_succ_even (m : ℕ) : acc (2 * m + 2) = 1 + 1 / ((m : ℝ) + 1 + 1) := by
  rw [show 2 * m + 2 = 2 * (m + 1) by ring, acc_even]; push_cast; ring

private theorem W_cases {w : ℝ} (hw : w ∈ W) : 1 ≤ w ∨ w ≤ -1 := by
  rcases hw with rfl | rfl | ⟨k, rfl⟩
  · left; rfl
  · right; rfl
  · obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
    · left; rw [acc_even]; have : 0 < 1 / ((m : ℝ) + 1) := by positivity
      linarith
    · right; rw [acc_odd]; have : 0 < 1 / ((m : ℝ) + 1) := by positivity
      linarith

private theorem ne_zero_of_mem_W {w : ℝ} (hw : w ∈ W) : w ≠ 0 := by
  rcases W_cases hw with h | h <;> intro h0 <;> linarith

/-- The shift of the page indices: `sh 1 = -1`, `sh (-1) = 1`, `sh (acc k) = acc (k + 1)`. -/
noncomputable def sh (w : ℝ) : ℝ := if 0 < w then -w else 2 + 1 / w

private theorem continuousOn_sh : ContinuousOn sh {w | w ≠ 0} := by
  intro w hw
  refine ContinuousAt.continuousWithinAt ?_
  rcases lt_or_gt_of_ne (show w ≠ 0 from hw) with h | h
  · have he : (fun v : ℝ ↦ 2 + 1 / v) =ᶠ[𝓝 w] sh := by
      filter_upwards [Iio_mem_nhds h] with v hv
      simp only [one_div, sh, not_lt.2 (le_of_lt (show v < 0 from hv)), ↓reduceIte]
    exact (continuousAt_const.add (continuousAt_const.div continuousAt_id h.ne)).congr he
  · have he : (fun v : ℝ ↦ -v) =ᶠ[𝓝 w] sh := by
      filter_upwards [Ioi_mem_nhds h] with v hv
      simp only [sh, show (0 : ℝ) < v from hv, ↓reduceIte]
    exact continuousAt_id.neg.congr he

/-- The shift sends the page `1` to the page `-1`. -/
theorem sh_one : sh 1 = -1 := by simp only [sh, zero_lt_one, ↓reduceIte]

/-- The shift sends the page `-1` to the page `1`. -/
theorem sh_neg_one : sh (-1) = 1 := by norm_num [sh]

/-- The shift sends the page `2` to the page `-2`. -/
theorem sh_two : sh 2 = -2 := by norm_num [sh]

/-- The shift moves the accordion pages one step: `sh (acc k) = acc (k + 1)`. -/
theorem sh_acc (k : ℕ) : sh (acc k) = acc (k + 1) := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · have hp : 0 < 1 + 1 / ((m : ℝ) + 1) := by positivity
    rw [acc_even, acc_odd, sh, ite_eq_left hp]; ring
  · have hn : ¬ (0 < -1 - 1 / ((m : ℝ) + 1)) := by
      have : 0 < 1 / ((m : ℝ) + 1) := by positivity
      linarith
    rw [acc_odd, show 2 * m + 1 + 1 = 2 * m + 2 by ring, acc_succ_even, sh, ite_eq_right hn]
    have h1 : (m : ℝ) + 1 ≠ 0 := by positivity
    have h2 : (m : ℝ) + 1 + 1 ≠ 0 := by positivity
    have h3 : -1 - 1 / ((m : ℝ) + 1) ≠ 0 := by
      have : 0 < 1 / ((m : ℝ) + 1) := by positivity
      linarith
    have h5 : ((m : ℝ) + 2) ≠ 0 := by positivity
    have e : -1 - 1 / ((m : ℝ) + 1) = -(((m : ℝ) + 2) / ((m : ℝ) + 1)) := by
      field_simp; ring
    rw [e, div_neg, one_div_div]
    field_simp
    ring

private theorem sh_mem_W {w : ℝ} (hw : w ∈ W) : sh w ∈ W := by
  rcases hw with rfl | rfl | ⟨k, rfl⟩
  · rw [sh_one]; exact Or.inr (Or.inl rfl)
  · rw [sh_neg_one]; exact Or.inl rfl
  · rw [sh_acc]; exact Or.inr (Or.inr ⟨k + 1, rfl⟩)

private theorem sh_ne {w : ℝ} (hw : w ∈ W) : sh w ≠ w := by
  rcases W_cases hw with h | h
  · rw [sh, ite_eq_left (by linarith)]; intro h'; linarith
  · rw [sh, ite_eq_right (by linarith)]
    have : -1 ≤ 1 / w := by
      rw [le_div_iff_of_neg (by linarith)]; linarith
    intro h'; linarith

/-! ### The stretching of the parameter -/

/-- The parameter map: the identity on `s ≤ 0`, `3 s` on `[0, 1]` and `s + 2` on `s ≥ 1`. -/
noncomputable def fS (s : ℝ) : ℝ := if s ≤ 0 then s else if s ≤ 1 then 3 * s else s + 2

/-- The clamp of `a` to `[1, 3/2]`. -/
noncomputable def clampM (a : ℝ) : ℝ := max 1 (min a (3 / 2))

/-- The parameter `s` of the page point over `a`, for `a ∈ [1, 3/2]` (clamped outside). -/
noncomputable def sM (a : ℝ) : ℝ := (clampM a - 1) / (2 - clampM a)

/-- The clamp of `a` to `[3/2, 2]`. -/
noncomputable def clampN (a : ℝ) : ℝ := min (max a (3 / 2)) 2

/-- The first coordinate of the stretching `f` read on the first coordinate of the pages. -/
noncomputable def fhat1 (a : ℝ) : ℝ :=
  min a 1 + (alpha (3 * sM a) - 1) + ((8 - 3 * clampN a) / (5 - 2 * clampN a) - 7 / 4)

/-- The correction of the height on the stretched part of the pages. -/
noncomputable def hcorr (a : ℝ) : ℝ := Real.cos (π * sM a) - Real.cos (π * (3 * sM a))

/-- The map of the parameter space induced by the self-map. -/
noncomputable def phi (x : (ℝ × ℝ) × ℝ) : (ℝ × ℝ) × ℝ :=
  ((2 - fhat1 x.1.1, x.1.2 + hcorr x.1.1), sh x.2)

/-- The self-map on the pages and the limit segments. -/
noncomputable def G1 (y : E4) : E4 := Fmap (phi ((y.1, y.2.1), y.2.2.1 / psi y.1))

private theorem continuous_clampM : Continuous clampM := by unfold clampM; fun_prop

private theorem clampM_le (a : ℝ) : clampM a ≤ 3 / 2 := max_le (by norm_num) (min_le_right _ _)

private theorem continuous_sM : Continuous sM :=
  (continuous_clampM.sub continuous_const).div (continuous_const.sub continuous_clampM)
    fun a ↦ by linarith [clampM_le a]

private theorem continuous_fhat1 : Continuous fhat1 := by
  have hN : Continuous clampN := by unfold clampN; fun_prop
  have hd : ∀ a, 5 - 2 * clampN a ≠ 0 := fun a ↦ by
    have : clampN a ≤ 2 := min_le_right _ _
    linarith
  unfold fhat1
  refine ((continuous_id.min continuous_const).add
    ((continuous_alpha.comp (continuous_const.mul continuous_sM)).sub continuous_const)).add
    (((continuous_const.sub (continuous_const.mul hN)).div
      (continuous_const.sub (continuous_const.mul hN)) hd).sub continuous_const)

private theorem continuous_hcorr : Continuous hcorr := by
  have := continuous_sM
  unfold hcorr; fun_prop

/-- `alpha 0 = 1`. -/
theorem alpha_zero : alpha 0 = 1 := by simp only [alpha, abs_zero, add_zero, div_one]

private theorem alpha_three : alpha 3 = 7 / 4 := by norm_num [alpha]

private theorem cos_three_pi : Real.cos (π * 3) = -1 := by
  rw [show π * 3 = π + 2 * π by ring, Real.cos_add_two_pi, Real.cos_pi]

private theorem fhat1_zero : fhat1 0 = 0 := by
  norm_num [fhat1, sM, clampM, clampN, alpha_zero]

private theorem fhat1_two : fhat1 2 = 2 := by
  norm_num [fhat1, sM, clampM, clampN, alpha_three]

private theorem hcorr_zero : hcorr 0 = 0 := by norm_num [hcorr, sM, clampM]

private theorem hcorr_two : hcorr 2 = 0 := by
  norm_num [hcorr, sM, clampM, cos_three_pi]

private theorem Fmap_of_psi_eq_zero {a b v : ℝ} (h : psi a = 0) :
    Fmap ((a, b), v) = (a, b, 0, 0) := by
  simp only [Fmap, h, zero_mul]

/-- The first coordinate of the stretching on the pages. -/
theorem fhat1_alpha (s : ℝ) : fhat1 (alpha s) = alpha (fS s) := by
  rcases le_or_gt s 0 with hs | hs
  · have ha : alpha s ≤ 1 := by
      rw [alpha_of_nonpos hs, div_le_one (by linarith)]; linarith
    have hM : clampM (alpha s) = 1 := by
      simp only [clampM, show alpha s ≤ 3 / 2 by linarith, inf_of_le_left, ha, sup_of_le_left]
    have hN : clampN (alpha s) = 3 / 2 := by
      simp only [clampN, show alpha s ≤ 3 / 2 by linarith, sup_of_le_right, inf_eq_left]; norm_num
    simp only [fhat1, ha, inf_of_le_left, sM, hM, sub_self, zero_div, mul_zero, alpha_zero,
        add_zero, hN, fS, hs, ↓reduceIte, add_eq_left]
    norm_num
  rcases le_or_gt s 1 with hs1 | hs1
  · have h1 : 1 ≤ alpha s := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / (1 + s) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
      linarith
    have h2 : alpha s ≤ 3 / 2 := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / 2 ≤ 1 / (1 + s) := one_div_le_one_div_of_le (by linarith) (by linarith)
      linarith
    have hM : clampM (alpha s) = alpha s := by simp only [clampM, h2, inf_of_le_left, h1,
        sup_of_le_right]
    have hN : clampN (alpha s) = 3 / 2 := by simp [clampN, h2]; norm_num
    have hs' : sM (alpha s) = s := by
      rw [sM, hM, alpha_of_nonneg hs.le]
      have : (1 + s) ≠ 0 := by linarith
      field_simp; ring
    rw [fhat1, hs', hN, min_eq_right h1, fS, ite_eq_right (not_le.2 hs), ite_eq_left hs1]
    norm_num
  · have h2 : 3 / 2 ≤ alpha s := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / (1 + s) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) (by linarith)
      linarith
    have h3 : alpha s ≤ 2 := (alpha_lt_two s).le
    have hM : clampM (alpha s) = 3 / 2 := by norm_num [clampM, h2]
    have hN : clampN (alpha s) = alpha s := by simp only [clampN, h2, sup_of_le_left, h3,
        inf_of_le_left]
    have hs' : sM (alpha s) = 1 := by rw [sM, hM]; norm_num
    rw [fhat1, hs', hN, min_eq_right (show (1 : ℝ) ≤ alpha s by linarith), fS,
      ite_eq_right (not_le.2 hs),
      ite_eq_right (not_le.2 hs1), mul_one, alpha_three, alpha_of_nonneg hs.le,
      alpha_of_nonneg (by linarith : (0 : ℝ) ≤ s + 2)]
    have : (1 + s) ≠ 0 := by linarith
    have : (1 + (s + 2)) ≠ 0 := by linarith
    have : (3 + s) ≠ 0 := by linarith
    have : 5 - 2 * (2 - 1 / (1 + s)) ≠ 0 := by
      have : 0 < 1 / (1 + s) := one_div_pos.2 (by linarith)
      linarith
    have hu : (8 - 3 * (2 - 1 / (1 + s))) / (5 - 2 * (2 - 1 / (1 + s))) =
        2 - 1 / (1 + (s + 2)) := by
      rw [div_eq_iff this]
      field_simp
      ring
    rw [hu]; ring

/-- The height on the image page. -/
theorem height_alpha (s : ℝ) :
    -Real.cos (π * s) + hcorr (alpha s) = -Real.cos (π * -fS s) := by
  rcases le_or_gt s 0 with hs | hs
  · have ha : alpha s ≤ 1 := by
      rw [alpha_of_nonpos hs, div_le_one (by linarith)]; linarith
    have hM : clampM (alpha s) = 1 := by
      simp only [clampM, show alpha s ≤ 3 / 2 by linarith, inf_of_le_left, ha, sup_of_le_left]
    simp only [hcorr, sM, hM, sub_self, zero_div, mul_zero, cos_zero, add_zero, fS, hs, ↓reduceIte,
        mul_neg, cos_neg]
  rcases le_or_gt s 1 with hs1 | hs1
  · have h1 : 1 ≤ alpha s := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / (1 + s) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
      linarith
    have h2 : alpha s ≤ 3 / 2 := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / 2 ≤ 1 / (1 + s) := one_div_le_one_div_of_le (by linarith) (by linarith)
      linarith
    have hM : clampM (alpha s) = alpha s := by simp only [clampM, h2, inf_of_le_left, h1,
        sup_of_le_right]
    have hs' : sM (alpha s) = s := by
      rw [sM, hM, alpha_of_nonneg hs.le]
      have : (1 + s) ≠ 0 := by linarith
      field_simp; ring
    rw [hcorr, hs', fS, ite_eq_right (not_le.2 hs), ite_eq_left hs1, mul_neg, Real.cos_neg]
    ring
  · have h2 : 3 / 2 ≤ alpha s := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / (1 + s) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) (by linarith)
      linarith
    have hM : clampM (alpha s) = 3 / 2 := by norm_num [clampM, h2]
    have hs' : sM (alpha s) = 1 := by rw [sM, hM]; norm_num
    rw [hcorr, hs', fS, ite_eq_right (not_le.2 hs), ite_eq_right (not_le.2 hs1), mul_neg,
      Real.cos_neg,
      mul_one, mul_one, cos_three_pi, Real.cos_pi, show π * (s + 2) = π * s + 2 * π by ring,
      Real.cos_add_two_pi]
    ring

/-- On the pages, the self-map moves the point of parameter `s` on page `w` to the point of
parameter `-f s` on page `sh w`. -/
theorem G1_pt (s w : ℝ) : G1 (pt s w) = pt (-fS s) (sh w) := by
  have hψ := (psi_alpha_pos s).ne'
  have h1 : 2 - fhat1 (alpha s) = alpha (-fS s) := by rw [fhat1_alpha, alpha_neg]
  simp only [G1, pt, phi, Fmap]
  rw [mul_div_cancel_left₀ _ hψ, h1, height_alpha]

/-- The self-map sends the left limit segment to the right one. -/
theorem G1_left (b : ℝ) : G1 ((0 : ℝ), b, (0 : ℝ), (0 : ℝ)) = ((2 : ℝ), b, (0 : ℝ), (0 : ℝ)) := by
  simp only [G1, phi, fhat1_zero, hcorr_zero]
  rw [Fmap_of_psi_eq_zero (by norm_num [psi])]
  norm_num

/-- The self-map sends the right limit segment to the left one. -/
theorem G1_right (b : ℝ) : G1 ((2 : ℝ), b, (0 : ℝ), (0 : ℝ)) = ((0 : ℝ), b, (0 : ℝ), (0 : ℝ)) := by
  simp only [G1, phi, fhat1_two, hcorr_two]
  rw [Fmap_of_psi_eq_zero (by norm_num [psi])]
  norm_num

/-- The pages and the limit segments, as a compact subset of `ℝ⁴`. -/
noncomputable def pieceF : Set E4 := Fmap '' Kset

/-- The union of the pages and the limit segments is closed in `ℝ⁴`. -/
theorem isClosed_pieceF : IsClosed pieceF :=
  (isCompact_Kset.image continuous_Fmap).isClosed

/-- `G1` is continuous on the pages and the limit segments. -/
theorem continuousOn_G1 : ContinuousOn G1 pieceF := by
  refine continuousOn_image_of_isCompact isCompact_Kset isCompact_Kset.isClosed continuous_Fmap
    (H := Fmap ∘ phi) ?_ ?_
  · refine continuous_Fmap.comp_continuousOn ?_
    refine ContinuousOn.prodMk (Continuous.continuousOn ?_) ?_
    · exact (continuous_const.sub
        (continuous_fhat1.comp (continuous_fst.comp continuous_fst))).prodMk
        ((continuous_snd.comp continuous_fst).add (continuous_hcorr.comp
          (continuous_fst.comp continuous_fst)))
    · exact continuousOn_sh.comp continuous_snd.continuousOn
        fun x hx ↦ ne_zero_of_mem_W hx.2
  · rintro ⟨⟨a, b⟩, w⟩ ⟨⟨ha, -, -⟩, -⟩
    simp only [Function.comp_apply, G1, Fmap]
    rcases eq_or_lt_of_le ha.1 with h0 | h0
    · subst h0
      simp only [phi, fhat1_zero, psi]
      norm_num
    rcases eq_or_lt_of_le ha.2 with h2 | h2
    · subst h2
      simp only [phi, fhat1_two, psi]
      norm_num
    rw [mul_div_cancel_left₀ _ (psi_pos ⟨h0, h2⟩).ne']

/-- `G1` maps the pages and the limit segments into the continuum, without fixed points. -/
theorem G1_mem_ne {y : E4} (hy : y ∈ pieceF) : G1 y ∈ Xset ∧ G1 y ≠ y := by
  rw [pieceF, Fmap_image_Kset] at hy
  rcases hy with (⟨b, hb, rfl⟩ | ⟨b, hb, rfl⟩) | hy
  · rw [G1_left]
    exact ⟨mem_Xset_of_segI' ⟨b, hb, rfl⟩, by simp⟩
  · rw [G1_right]
    exact ⟨mem_Xset_of_segI ⟨b, hb, rfl⟩, by simp⟩
  · obtain ⟨w, hw, s, rfl⟩ := mem_iUnion₂.1 hy
    simp only
    rw [G1_pt]
    refine ⟨mem_Xset_of_line (sh_mem_W hw) ⟨_, rfl⟩, fun h ↦ sh_ne hw ?_⟩
    simp only [pt, Prod.mk.injEq] at h
    obtain ⟨h1, -, h3, -⟩ := h
    rw [h1] at h3
    exact mul_left_cancel₀ (psi_alpha_pos s).ne' h3

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf

end
end _Consolidated_003

-- Source: SobolewskiContinuum/SurjAux.lean
section _Consolidated_004

/-!
# A weakly chainable uniquely arcwise connected continuum: tools for the map onto `X`

Auxiliary functions for the continuous surjection from Sobolewski's chainable booklet onto the
agents' model `X` of his continuum (M. Sobolewski, *A weakly chainable uniquely arcwise connected
continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86, read in full). The
paper maps its booklet onto its continuum by a quotient map; here the continuum is the agents'
own concrete model in `ℝ⁴` with bridges, and the map onto it re-parametrises small windows of the
pages so that they run out along a bridge (or over the 5-od) and back. This file provides:

* the *stall* `stall c η`, a piecewise linear reparametrisation of `ℝ` that is the identity off
  `[c - η, c + η]` and constant `c` on `[c - η/3, c + η/3]`, and the *tent* `tent c η`, which is
  `0` off `(c - η/3, c + η/3)` and takes every value of `[0, 1]` there;
* `liftA g`, which transports a compactly supported function `g` of the page parameter `s` to a
  continuous function of the first coordinate `a = α s` (vanishing outside `(0, 2)`);
* elementary estimates: `α` is strictly increasing and `1`-Lipschitz, `ψ (α s) ≤ 2 / (1 + |s|)`,
  and the facts about `acc` needed for continuity (injectivity, isolation of the pages `≠ ±1`);
* a closed path `tour` through the 5-od, starting and ending at `Q`, with image the 5-od.

All of this is the agents' own construction.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj

/-! ### The stall and the tent -/

/-- The stall around `0` of half-width `η`: identity off `[-η, η]`, zero on `[-η/3, η/3]`. -/
noncomputable def stallF (η u : ℝ) : ℝ :=
  max 0 (min u ((3 * u - η) / 2)) + min 0 (max u ((3 * u + η) / 2))

/-- The stall around `c` of half-width `η`. -/
noncomputable def stall (c η s : ℝ) : ℝ := c + stallF η (s - c)

/-- The tent around `c` of half-width `η / 3` and height `1`. -/
noncomputable def tent (c η s : ℝ) : ℝ := max 0 (1 - 3 * |s - c| / η)

/-- The stall is continuous. -/
theorem continuous_stall (c η : ℝ) : Continuous (stall c η) := by
  unfold stall stallF; fun_prop

/-- The tent is continuous. -/
theorem continuous_tent (c η : ℝ) : Continuous (tent c η) := by
  unfold tent; fun_prop

/-- Off `[c - η, c + η]` the stall is the identity. -/
theorem stall_of_le {c η s : ℝ} (hη : 0 ≤ η) (h : η ≤ |s - c|) : stall c η s = s := by
  unfold stall stallF
  rcases le_total 0 (s - c) with hu | hu
  · rw [abs_of_nonneg hu] at h
    rw [min_eq_left (by linarith), max_eq_right hu, max_eq_right (by linarith),
      min_eq_left (by linarith)]
    ring
  · rw [abs_of_nonpos hu] at h
    rw [min_eq_right (by linarith), max_eq_left (by linarith), max_eq_left (by linarith),
      min_eq_right hu]
    ring

/-- On `[c - η/3, c + η/3]` the stall is constant `c`. -/
theorem stall_of_abs_le {c η s : ℝ} (h : |s - c| ≤ η / 3) : stall c η s = c := by
  unfold stall stallF
  have h1 := abs_le.1 h
  rw [min_eq_right (by linarith), max_eq_left (by linarith), max_eq_right (by linarith),
    min_eq_left (by linarith)]
  ring

/-- The stall moves points towards `c`. -/
theorem abs_stall_sub_le (c η s : ℝ) : |stall c η s - c| ≤ |s - c| := by
  unfold stall stallF
  rw [add_sub_cancel_left]
  set u := s - c
  rcases le_total 0 u with hu | hu
  · have h2 : min 0 (max u ((3 * u + η) / 2)) = 0 :=
      min_eq_left (le_trans hu (le_max_left _ _))
    rw [h2, add_zero, abs_of_nonneg hu, abs_le]
    exact ⟨by linarith [le_max_left 0 (min u ((3 * u - η) / 2))],
      max_le hu (min_le_left _ _)⟩
  · have h2 : max 0 (min u ((3 * u - η) / 2)) = 0 :=
      max_eq_left (le_trans (min_le_left _ _) hu)
    rw [h2, zero_add, abs_of_nonpos hu, abs_le]
    exact ⟨by linarith [le_min hu (le_max_left u ((3 * u + η) / 2))],
      by linarith [min_le_left 0 (max u ((3 * u + η) / 2))]⟩

/-- Every value is taken by the stall at a point outside the middle third of the window, and
either at the value itself or inside the window. -/
theorem stall_surj {η : ℝ} (hη : 0 < η) (c s' : ℝ) :
    ∃ s, stall c η s = s' ∧ η / 3 ≤ |s - c| ∧ (s = s' ∨ |s - c| ≤ η) := by
  by_cases h : η ≤ |s' - c|
  · exact ⟨s', stall_of_le hη.le h, by linarith, Or.inl rfl⟩
  rw [not_le] at h
  have h' := abs_lt.1 h
  rcases le_total 0 (s' - c) with hu | hu
  · refine ⟨c + (2 * (s' - c) + η) / 3, ?_, ?_, Or.inr ?_⟩
    · unfold stall stallF
      rw [add_sub_cancel_left, min_eq_right (by linarith), max_eq_right (by linarith),
        max_eq_right (by linarith), min_eq_left (by linarith)]
      ring
    · rw [add_sub_cancel_left, abs_of_nonneg (by linarith)]; linarith
    · rw [add_sub_cancel_left, abs_of_nonneg (by linarith)]; linarith
  · refine ⟨c + (2 * (s' - c) - η) / 3, ?_, ?_, Or.inr ?_⟩
    · unfold stall stallF
      rw [add_sub_cancel_left, min_eq_right (by linarith), max_eq_left (by linarith),
        max_eq_right (by linarith), min_eq_right (by linarith)]
      ring
    · rw [add_sub_cancel_left, abs_of_nonpos (by linarith)]; linarith
    · rw [add_sub_cancel_left, abs_of_nonpos (by linarith)]; linarith

/-- The tent is nonnegative. -/
theorem tent_nonneg (c η s : ℝ) : 0 ≤ tent c η s := le_max_left _ _

/-- The tent is at most `1`. -/
theorem tent_le_one {c η s : ℝ} (hη : 0 ≤ η) : tent c η s ≤ 1 :=
  max_le zero_le_one (by linarith [div_nonneg (mul_nonneg zero_le_three (abs_nonneg (s - c))) hη])

/-- The tent vanishes off the middle third of the window. -/
theorem tent_of_le {c η s : ℝ} (hη : 0 < η) (h : η / 3 ≤ |s - c|) : tent c η s = 0 := by
  refine max_eq_left ?_
  rw [sub_nonpos, le_div_iff₀ hη]
  linarith

/-- The tent takes the value `β ∈ [0, 1]` at `c + (1 - β) η / 3`. -/
theorem tent_eq {c η β : ℝ} (hη : 0 < η) (hβ : β ∈ Icc (0 : ℝ) 1) :
    tent c η (c + (1 - β) * η / 3) = β ∧ |c + (1 - β) * η / 3 - c| ≤ η / 3 := by
  obtain ⟨hβ0, hβ1⟩ := hβ
  have h : |c + (1 - β) * η / 3 - c| = (1 - β) * η / 3 := by
    rw [add_sub_cancel_left, abs_of_nonneg (by nlinarith)]
  refine ⟨?_, by rw [h]; nlinarith⟩
  rw [tent, h, show 3 * ((1 - β) * η / 3) / η = 1 - β by field_simp, sub_sub_cancel,
    max_eq_right hβ0]

/-! ### Estimates on the page parametrisation -/

/-- `α` is strictly increasing. -/
theorem alpha_strictMono : StrictMono alpha := by
  intro s t hst
  rcases le_total 0 s with hs | hs
  · rw [alpha_of_nonneg hs, alpha_of_nonneg (hs.trans hst.le)]
    have := one_div_lt_one_div_of_lt (by linarith : (0 : ℝ) < 1 + s) (by linarith : 1 + s < 1 + t)
    linarith
  · rcases le_total t 0 with ht | ht
    · rw [alpha_of_nonpos hs, alpha_of_nonpos ht]
      exact one_div_lt_one_div_of_lt (by linarith) (by linarith)
    · rw [alpha_of_nonpos hs, alpha_of_nonneg ht]
      rcases eq_or_lt_of_le hs with rfl | hs'
      · have : 0 < t := hst
        have := one_div_lt_one_div_of_lt (by linarith : (0 : ℝ) < 1) (by linarith : 1 < 1 + t)
        norm_num at this ⊢; linarith
      · have h1 : 1 / (1 - s) < 1 := by rw [div_lt_one (by linarith)]; linarith
        have h2 : 1 / (1 + t) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
        linarith

private theorem alpha_lip_aux {s t : ℝ} (hs : 0 ≤ s) (ht : t ≤ 0) :
    |alpha s - alpha t| ≤ |s - t| := by
  rw [alpha_of_nonneg hs, alpha_of_nonpos ht]
  have h1 : 1 / (1 + s) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
  have h2 : 1 / (1 - t) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
  have h3 : 1 - 1 / (1 + s) ≤ s := by
    have : 1 - 1 / (1 + s) = s / (1 + s) := by
      have : (1 + s) ≠ 0 := (by linarith : (0 : ℝ) < 1 + s).ne'
      field_simp; ring
    rw [this]; exact div_le_self hs (by linarith)
  have h4 : 1 - 1 / (1 - t) ≤ -t := by
    have : 1 - 1 / (1 - t) = -t / (1 - t) := by
      have : (1 - t) ≠ 0 := (by linarith : (0 : ℝ) < 1 - t).ne'
      field_simp; ring
    rw [this]; exact div_le_self (by linarith) (by linarith)
  rw [abs_of_nonneg (by linarith), abs_of_nonneg (by linarith)]
  linarith

/-- `α` is `1`-Lipschitz. -/
theorem abs_alpha_sub_le (s t : ℝ) : |alpha s - alpha t| ≤ |s - t| := by
  rcases le_total 0 s with hs | hs <;> rcases le_total 0 t with ht | ht
  · rw [alpha_of_nonneg hs, alpha_of_nonneg ht]
    have h1 : (1 + s) ≠ 0 := (by linarith : (0 : ℝ) < 1 + s).ne'
    have h2 : (1 + t) ≠ 0 := (by linarith : (0 : ℝ) < 1 + t).ne'
    have e : 2 - 1 / (1 + s) - (2 - 1 / (1 + t)) = (s - t) / ((1 + s) * (1 + t)) := by
      field_simp; ring
    rw [e, abs_div, abs_of_pos (show (0 : ℝ) < (1 + s) * (1 + t) by nlinarith)]
    exact div_le_self (abs_nonneg _) (by nlinarith)
  · exact alpha_lip_aux hs ht
  · rw [abs_sub_comm, abs_sub_comm s]; exact alpha_lip_aux ht hs
  · rw [alpha_of_nonpos hs, alpha_of_nonpos ht]
    have h1 : (1 - s) ≠ 0 := (by linarith : (0 : ℝ) < 1 - s).ne'
    have h2 : (1 - t) ≠ 0 := (by linarith : (0 : ℝ) < 1 - t).ne'
    have e : 1 / (1 - s) - 1 / (1 - t) = (s - t) / ((1 - s) * (1 - t)) := by
      field_simp; ring
    rw [e, abs_div, abs_of_pos (show (0 : ℝ) < (1 - s) * (1 - t) by nlinarith)]
    exact div_le_self (abs_nonneg _) (by nlinarith)

/-- The width factor along a page decays like `2 / (1 + |s|)`. -/
theorem psi_alpha_le (s : ℝ) : psi (alpha s) ≤ 2 / (1 + |s|) := by
  rcases le_total 0 s with hs | hs
  · rw [alpha_of_nonneg hs, abs_of_nonneg hs, psi]
    have h : 2 - (2 - 1 / (1 + s)) = 1 / (1 + s) := by ring
    rw [h, le_div_iff₀ (by linarith)]
    have h1 : 0 < 1 / (1 + s) := one_div_pos.2 (by linarith)
    have h2 : 1 / (1 + s) * (1 + s) = 1 := by
      have : (1 + s) ≠ 0 := (by linarith : (0 : ℝ) < 1 + s).ne'
      field_simp
    nlinarith
  · rw [alpha_of_nonpos hs, abs_of_nonpos hs, psi, ← sub_eq_add_neg]
    have h1 : 0 < 1 / (1 - s) := one_div_pos.2 (by linarith)
    have h2 : 1 / (1 - s) * (1 - s) = 1 := by
      have : (1 - s) ≠ 0 := (by linarith : (0 : ℝ) < 1 - s).ne'
      field_simp
    rw [le_div_iff₀ (by linarith)]
    nlinarith

/-- On `(0, 2)`, `sInv` is continuous. -/
theorem continuousOn_sInv : ContinuousOn sInv (Ioo 0 2) := by
  unfold sInv
  refine ContinuousOn.div (by fun_prop) (by fun_prop) fun a ha ↦ ?_
  have : |a - 1| < 1 := abs_sub_lt_iff.2 ⟨by linarith [ha.2], by linarith [ha.1]⟩
  linarith

/-! ### Transport to the first coordinate -/

/-- A function of the page parameter `s`, read as a function of the first coordinate `a = α s`
and extended by `0` outside `(0, 2)`. -/
noncomputable def liftA (g : ℝ → E4) (a : ℝ) : E4 :=
  if a ∈ Ioo (0 : ℝ) 2 then g (sInv a) else 0

/-- `liftA` of a continuous function vanishing for `|s| ≥ R` is continuous. -/
theorem continuous_liftA {g : ℝ → E4} (hg : Continuous g) (R : ℝ)
    (hR : ∀ s, R ≤ |s| → g s = 0) : Continuous (liftA g) := by
  rw [continuous_iff_continuousAt]
  intro a
  by_cases ha : a ∈ Ioo (0 : ℝ) 2
  · have hU : Ioo (0 : ℝ) 2 ∈ 𝓝 a := isOpen_Ioo.mem_nhds ha
    have heq : (fun a ↦ g (sInv a)) =ᶠ[𝓝 a] liftA g := by
      filter_upwards [hU] with b hb
      simp only [liftA, hb, ↓reduceIte]
    exact ContinuousAt.congr
      (hg.continuousAt.comp ((continuousOn_sInv a ha).continuousAt hU)) heq
  · have hR' : ∀ b, b ∉ Icc (alpha (-|R|)) (alpha |R|) → liftA g b = 0 := by
      intro b hb
      unfold liftA
      split_ifs with hb'
      · refine hR _ ?_
        have hb2 := alpha_sInv hb'
        simp only [mem_Icc, not_and_or, not_le] at hb
        rcases hb with hb | hb
        · rw [← hb2] at hb
          have := alpha_strictMono.lt_iff_lt.1 hb
          rw [abs_of_neg (by linarith [abs_nonneg R])]; linarith [le_abs_self R]
        · rw [← hb2] at hb
          have := alpha_strictMono.lt_iff_lt.1 hb
          rw [abs_of_pos (by linarith [abs_nonneg R])]; linarith [le_abs_self R]
      · rfl
    have hout : a ∉ Icc (alpha (-|R|)) (alpha |R|) := by
      intro h
      exact ha ⟨lt_of_lt_of_le (alpha_pos _) h.1, lt_of_le_of_lt h.2 (alpha_lt_two _)⟩
    have hev : liftA g =ᶠ[𝓝 a] fun _ ↦ 0 := by
      filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hout] with b hb
      exact hR' b hb
    exact continuousAt_const.congr hev.symm

/-- `liftA` is bounded by a bound of the function. -/
theorem norm_liftA_le {g : ℝ → E4} {r : ℝ} (hr : 0 ≤ r) (hg : ∀ s, ‖g s‖ ≤ r) (a : ℝ) :
    ‖liftA g a‖ ≤ r := by
  unfold liftA; split_ifs
  · exact hg _
  · simpa only [norm_zero] using hr

/-- `liftA` of `0`. -/
theorem liftA_zero (a : ℝ) : liftA (fun _ ↦ 0) a = 0 := by
  unfold liftA; split_ifs <;> rfl

/-! ### The accordion indices -/

/-- The accordion indices, in closed form. -/
theorem acc_eq (k : ℕ) : acc k =
    if Even k then 1 + 1 / (((k / 2 : ℕ) : ℝ) + 1) else -1 - 1 / (((k / 2 : ℕ) : ℝ) + 1) := rfl

private theorem inv_pos' (k : ℕ) : 0 < 1 / (((k / 2 : ℕ) : ℝ) + 1) := by positivity

private theorem inv_le_one' (k : ℕ) : 1 / (((k / 2 : ℕ) : ℝ) + 1) ≤ 1 := by
  rw [div_le_one (by positivity)]; linarith [(Nat.cast_nonneg (k / 2) : (0 : ℝ) ≤ _)]

/-- The absolute value of an accordion index. -/
theorem abs_acc (k : ℕ) : |acc k| = 1 + 1 / (((k / 2 : ℕ) : ℝ) + 1) := by
  have := inv_pos' k
  rw [acc_eq]; split_ifs
  · exact abs_of_pos (by linarith)
  · rw [abs_of_neg (by linarith)]; ring

/-- Accordion indices lie in `[-2, 2]`. -/
theorem abs_acc_le_two (k : ℕ) : |acc k| ≤ 2 := by
  rw [abs_acc]; linarith [inv_le_one' k]

/-- No accordion index is `1`. -/
theorem acc_ne_one (k : ℕ) : acc k ≠ 1 := fun h ↦ by
  have := abs_acc k; rw [h, abs_one] at this; linarith [inv_pos' k]

/-- No accordion index is `-1`. -/
theorem acc_ne_neg_one (k : ℕ) : acc k ≠ -1 := fun h ↦ by
  have := abs_acc k; rw [h, abs_neg, abs_one] at this; linarith [inv_pos' k]

/-- The first accordion index is `2`. -/
theorem acc_zero : acc 0 = 2 := by norm_num [acc]

/-- The sign of an accordion index is its parity. -/
theorem acc_pos_iff (k : ℕ) : 0 < acc k ↔ Even k := by
  have := inv_pos' k
  rw [acc_eq]; split_ifs with h
  · exact ⟨fun _ ↦ h, fun _ ↦ by linarith⟩
  · exact ⟨fun h' ↦ by linarith, fun h' ↦ (h h').elim⟩

/-- The accordion indexing is injective. -/
theorem acc_injective : Function.Injective acc := by
  intro i j h
  have hp : Even i ↔ Even j := by rw [← acc_pos_iff, ← acc_pos_iff, h]
  have ha := abs_acc i
  rw [h, abs_acc] at ha
  have h2 : ((i / 2 : ℕ) : ℝ) = ((j / 2 : ℕ) : ℝ) := by
    have h3 : 1 / (((j / 2 : ℕ) : ℝ) + 1) = 1 / (((i / 2 : ℕ) : ℝ) + 1) := by linarith
    rw [div_eq_div_iff (by positivity) (by positivity)] at h3
    linarith
  have h4 : i / 2 = j / 2 := by exact_mod_cast h2
  rcases Nat.even_or_odd i with hi | hi
  · have hj := hp.1 hi
    rw [Nat.even_iff] at hi hj; omega
  · have hj : Odd j := Nat.not_even_iff_odd.1 fun hj ↦ (Nat.not_even_iff_odd.2 hi) (hp.2 hj)
    rw [Nat.odd_iff] at hi hj; omega

private theorem gap (x y : ℕ) (hxy : x ≠ y) :
    1 / (((y : ℝ) + 1) * ((y : ℝ) + 2)) ≤ |1 / ((x : ℝ) + 1) - 1 / ((y : ℝ) + 1)| := by
  have hy0 : (0 : ℝ) ≤ y := Nat.cast_nonneg y
  have hx0 : (0 : ℝ) ≤ x := Nat.cast_nonneg x
  have e : 1 / ((y : ℝ) + 1) - 1 / ((y : ℝ) + 2) = 1 / (((y : ℝ) + 1) * ((y : ℝ) + 2)) := by
    field_simp; ring
  rcases Nat.lt_or_gt_of_ne hxy with h | h
  · have h' : (x : ℝ) + 1 ≤ y := by exact_mod_cast h
    have h1 : 1 / (y : ℝ) ≤ 1 / ((x : ℝ) + 1) := one_div_le_one_div_of_le (by linarith) h'
    have e2 : 1 / (y : ℝ) - 1 / ((y : ℝ) + 1) = 1 / ((y : ℝ) * ((y : ℝ) + 1)) := by
      have : (y : ℝ) ≠ 0 := by linarith
      field_simp; ring
    have h3 : 1 / (((y : ℝ) + 1) * ((y : ℝ) + 2)) ≤ 1 / ((y : ℝ) * ((y : ℝ) + 1)) :=
      one_div_le_one_div_of_le (by nlinarith) (by nlinarith)
    have h4 : 1 / ((y : ℝ) + 1) ≤ 1 / ((x : ℝ) + 1) :=
      one_div_le_one_div_of_le (by linarith) (by linarith)
    rw [abs_of_nonneg (by linarith)]
    linarith
  · have h' : (y : ℝ) + 1 ≤ x := by exact_mod_cast h
    have h1 : 1 / ((x : ℝ) + 1) ≤ 1 / ((y : ℝ) + 2) := one_div_le_one_div_of_le (by linarith)
      (by linarith)
    have h2 : 1 / ((y : ℝ) + 2) ≤ 1 / ((y : ℝ) + 1) := one_div_le_one_div_of_le (by linarith)
      (by linarith)
    rw [abs_of_nonpos (by linarith)]
    linarith

/-- The pages other than `±1` are isolated in `W`. -/
theorem acc_isolated (k₀ : ℕ) :
    ∃ r > 0, ∀ w ∈ W, |w - acc k₀| < r → w = acc k₀ := by
  set y : ℕ := k₀ / 2
  have hy0 : (0 : ℝ) ≤ y := Nat.cast_nonneg y
  refine ⟨1 / (((y : ℝ) + 1) * ((y : ℝ) + 2)), by positivity, ?_⟩
  have hr1 : 1 / (((y : ℝ) + 1) * ((y : ℝ) + 2)) ≤ 1 / ((y : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by nlinarith)
  have hr2 : 1 / ((y : ℝ) + 1) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
  intro w hw hlt
  have habs := (abs_abs_sub_abs_le_abs_sub w (acc k₀)).trans_lt hlt
  rw [abs_acc] at habs
  rcases hw with rfl | rfl | ⟨k, rfl⟩
  · rw [abs_one] at habs
    rw [show (1 : ℝ) - (1 + 1 / ((y : ℝ) + 1)) = -(1 / ((y : ℝ) + 1)) by ring, abs_neg,
      abs_of_pos (by positivity)] at habs
    linarith
  · rw [abs_neg, abs_one] at habs
    rw [show (1 : ℝ) - (1 + 1 / ((y : ℝ) + 1)) = -(1 / ((y : ℝ) + 1)) by ring, abs_neg,
      abs_of_pos (by positivity)] at habs
    linarith
  · rw [abs_acc] at habs
    have hk : k / 2 = y := by
      by_contra hne
      have := gap (k / 2) y hne
      rw [show (1 + 1 / (((k / 2 : ℕ) : ℝ) + 1)) - (1 + 1 / ((y : ℝ) + 1)) =
        1 / (((k / 2 : ℕ) : ℝ) + 1) - 1 / ((y : ℝ) + 1) by ring] at habs
      linarith
    have hpar : (Even k ↔ Even k₀) := by
      by_contra hne
      have h1 := abs_acc_le_two k
      have : 2 ≤ |acc k - acc k₀| := by
        have hk1 := abs_acc k; have hk2 := abs_acc k₀
        have := inv_pos' k; have := inv_pos' k₀
        rcases Nat.even_or_odd k with he | ho
        · have h0 : ¬ Even k₀ := fun h ↦ hne ⟨fun _ ↦ h, fun _ ↦ he⟩
          have hp := (acc_pos_iff k).2 he
          have hn : acc k₀ ≤ 0 := not_lt.1 fun h ↦ h0 ((acc_pos_iff k₀).1 h)
          rw [abs_of_pos hp] at hk1; rw [abs_of_nonpos hn] at hk2
          rw [abs_of_nonneg (by linarith)]; linarith
        · have h0 : Even k₀ := by
            by_contra h0
            exact hne ⟨fun h ↦ absurd h (Nat.not_even_iff_odd.2 ho), fun h ↦ absurd h h0⟩
          have hp := (acc_pos_iff k₀).2 h0
          have hn : acc k ≤ 0 := not_lt.1 fun h ↦ (Nat.not_even_iff_odd.2 ho) ((acc_pos_iff k).1 h)
          rw [abs_of_pos hp] at hk2; rw [abs_of_nonpos hn] at hk1
          rw [abs_of_nonpos (by linarith)]; linarith
      linarith
    congr 1
    rcases Nat.even_or_odd k with he | ho
    · have h0 := hpar.1 he
      rw [Nat.even_iff] at he h0; omega
    · have h0 : Odd k₀ := Nat.not_even_iff_odd.1 fun h ↦ (Nat.not_even_iff_odd.2 ho) (hpar.2 h)
      rw [Nat.odd_iff] at ho h0; omega

/-- Near `±1`, the first `N` accordion indices are avoided. -/
theorem eventually_ne_acc (N : ℕ) {w₀ : ℝ} (hw₀ : w₀ = 1 ∨ w₀ = -1) :
    ∀ᶠ w in 𝓝 w₀, ∀ k < N, w ≠ acc k := by
  have hfin : (acc '' Iio N).Finite := (finite_Iio N).image acc
  have hnot : w₀ ∉ acc '' Iio N := by
    rintro ⟨k, -, hk⟩
    rcases hw₀ with rfl | rfl
    · exact acc_ne_one k hk
    · exact acc_ne_neg_one k hk
  filter_upwards [hfin.isClosed.isOpen_compl.mem_nhds hnot] with w hw k hk hwk
  exact hw ⟨k, hk, hwk.symm⟩

/-- The bridge parameters grow linearly. -/
theorem abs_sk_ge (k : ℕ) : (k : ℝ) + 1 ≤ |sk k| := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · have h : 2 * m / 2 = m := by omega
    simp only [sk, even_two_mul, ite_true, h]
    rw [abs_of_nonneg (by positivity)]; push_cast; linarith
  · have h : (2 * m + 1) / 2 = m := by omega
    simp only [sk, Nat.not_even_bit1, ite_false, h]
    rw [abs_neg, abs_of_nonneg (by positivity)]; push_cast; linarith

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj

end
end _Consolidated_004

-- Source: SobolewskiContinuum/SurjTour.lean
section _Consolidated_005

/-!
# A weakly chainable uniquely arcwise connected continuum: a closed tour of the 5-od

A continuous closed path `tour : ℝ → ℝ⁴` which, on `[0, 10]`, starts and ends at
`Q = (1, -1, 2, 0)` and runs from `Q` to the centre `O`, out and back along each of the arms to
`A`, `C`, `D`, `B`, and back to `Q`; its image of `[0, 10]` is exactly the 5-od `fiveOd`. It is
used to cover the 5-od by a page of the chainable booklet in the map onto the agents' model of
Sobolewski's continuum (M. Sobolewski, Fund. Math. 228 (2015), 81–86, read in full).
The polygonal 5-od and this path are the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj

/-- Clamp to `[0, 1]`. -/
noncomputable def clamp01 (x : ℝ) : ℝ := max 0 (min 1 x)

/-- The displacement from `O` of the point of parameter `u ∈ [0, 1]` on the polygonal arm
`O → m → e`. -/
noncomputable def armV (m e : E4) (u : ℝ) : E4 :=
  clamp01 (2 * u) • (m - ptO) + clamp01 (2 * u - 1) • (e - m)

/-- The tent of half-width `1` around `c`. -/
noncomputable def tri (c t : ℝ) : ℝ := max 0 (1 - |t - c|)

/-- The parameter on the arm to `Q`: `1 - t` on `[0, 1]`, `t - 9` on `[9, 10]`. -/
noncomputable def triQ (t : ℝ) : ℝ := max 0 (1 - t) + max 0 (t - 9)

/-- The closed tour of the 5-od. -/
noncomputable def tour (t : ℝ) : E4 :=
  ptO + armV (1, -2, 2, 0) (1, -1, 2, 0) (triQ t) + armV (1, -2, 1, 0) (1, -1, 1, 0) (tri 2 t) +
    armV (1, -2, -1, 0) (1, -1, -1, 0) (tri 4 t) + armV (0, -3, 0, 0) (0, -1, 0, 0) (tri 6 t) +
    armV (2, -3, 0, 0) (2, -1, 0, 0) (tri 8 t)

/-- The tour is continuous. -/
theorem continuous_tour : Continuous tour := by
  unfold tour armV tri triQ clamp01; fun_prop

/-- The arm parametrisation starts at `O`. -/
theorem armV_zero (m e : E4) : armV m e 0 = 0 := by
  simp only [armV, clamp01, mul_zero, zero_le_one, inf_of_le_right, max_self, zero_smul, zero_sub,
      neg_le_self_iff, Left.neg_nonpos_iff, sup_of_le_left, add_zero]

/-- The arm parametrisation ends at the end point of the arm. -/
theorem arm_one (m e : E4) : ptO + armV m e 1 = e := by
  simp only [armV, clamp01]; norm_num

/-- The arm parametrisation lands in the arm. -/
theorem arm_mem {m e : E4} {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    ptO + armV m e u ∈ segment ℝ e m ∪ segment ℝ m ptO := by
  obtain ⟨h0, h1⟩ := hu
  rcases le_total u (1 / 2) with h | h
  · right
    have e1 : clamp01 (2 * u) = 2 * u := by
      rw [clamp01, min_eq_right (by linarith), max_eq_right (by linarith)]
    have e2 : clamp01 (2 * u - 1) = 0 := by
      rw [clamp01, min_eq_right (by linarith), max_eq_left (by linarith)]
    rw [segment_symm, segment_eq_image']
    exact ⟨2 * u, ⟨by linarith, by linarith⟩, by simp only [armV, e1, e2, zero_smul, add_zero]⟩
  · left
    have e1 : clamp01 (2 * u) = 1 := by
      rw [clamp01, min_eq_left (by linarith), max_eq_right (by linarith)]
    have e2 : clamp01 (2 * u - 1) = 2 * u - 1 := by
      rw [clamp01, min_eq_right (by linarith), max_eq_right (by linarith)]
    rw [segment_symm, segment_eq_image']
    refine ⟨2 * u - 1, ⟨by linarith, by linarith⟩, ?_⟩
    simp only [armV, e1, e2, one_smul]
    abel

/-- Every point of the arm is reached by the arm parametrisation. -/
theorem arm_surj {m e x : E4} (hx : x ∈ segment ℝ e m ∪ segment ℝ m ptO) :
    ∃ u ∈ Icc (0 : ℝ) 1, ptO + armV m e u = x := by
  rcases hx with hx | hx
  · rw [segment_symm, segment_eq_image'] at hx
    obtain ⟨θ, ⟨h0, h1⟩, rfl⟩ := hx
    refine ⟨(1 + θ) / 2, ⟨by linarith, by linarith⟩, ?_⟩
    have e1 : clamp01 (2 * ((1 + θ) / 2)) = 1 := by
      rw [clamp01, min_eq_left (by linarith), max_eq_right (by linarith)]
    have e2 : clamp01 (2 * ((1 + θ) / 2) - 1) = θ := by
      rw [clamp01, min_eq_right (by linarith), max_eq_right (by linarith)]; ring
    simp only [armV, e1, e2, one_smul]
    abel
  · rw [segment_symm, segment_eq_image'] at hx
    obtain ⟨θ, ⟨h0, h1⟩, rfl⟩ := hx
    refine ⟨θ / 2, ⟨by linarith, by linarith⟩, ?_⟩
    have e1 : clamp01 (2 * (θ / 2)) = θ := by
      rw [clamp01, min_eq_right (by linarith), max_eq_right (by linarith)]; ring
    have e2 : clamp01 (2 * (θ / 2) - 1) = 0 := by
      rw [clamp01, min_eq_right (by linarith), max_eq_left (by linarith)]
    simp only [armV, e1, e2, zero_smul, add_zero]

/-- The tent vanishes at distance at least `1` from its centre. -/
theorem tri_of_le {c t : ℝ} (h : 1 ≤ |t - c|) : tri c t = 0 :=
  max_eq_left (by linarith)

/-- The tent takes values in `[0, 1]`. -/
theorem tri_mem (c t : ℝ) : tri c t ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (by linarith [abs_nonneg (t - c)])⟩

/-- The rising side of the tent. -/
theorem tri_eq {c u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) : tri c (c - 1 + u) = u := by
  rw [tri, show c - 1 + u - c = -(1 - u) by ring, abs_neg, abs_of_nonneg (by linarith [hu.2]),
    sub_sub_cancel, max_eq_right hu.1]

/-- The parameter on the arm to `Q` vanishes on `[1, 9]`. -/
theorem triQ_of {t : ℝ} (h1 : 1 ≤ t) (h9 : t ≤ 9) : triQ t = 0 := by
  rw [triQ, max_eq_left (by linarith), max_eq_left (by linarith), add_zero]

private theorem one_le_abs_sub {t c : ℝ} (h : t + 1 ≤ c ∨ c + 1 ≤ t) : 1 ≤ |t - c| := by
  rcases h with h | h
  · rw [abs_sub_comm, abs_of_nonneg (by linarith)]; linarith
  · rw [abs_of_nonneg (by linarith)]; linarith

/-- On `[0, 1]` and `[9, 10]` the tour runs along the arm to `Q`. -/
theorem tour_eq_Q {t : ℝ} (h : t ≤ 1 ∨ 9 ≤ t) :
    tour t = ptO + armV (1, -2, 2, 0) (1, -1, 2, 0) (triQ t) := by
  have h2 : tri 2 t = 0 := tri_of_le (one_le_abs_sub (by rcases h with h | h <;> [left; right] <;>
    linarith))
  have h4 : tri 4 t = 0 := tri_of_le (one_le_abs_sub (by rcases h with h | h <;> [left; right] <;>
    linarith))
  have h6 : tri 6 t = 0 := tri_of_le (one_le_abs_sub (by rcases h with h | h <;> [left; right] <;>
    linarith))
  have h8 : tri 8 t = 0 := tri_of_le (one_le_abs_sub (by rcases h with h | h <;> [left; right] <;>
    linarith))
  simp only [tour, h2, armV_zero, add_zero, h4, h6, h8]

/-- On `[1, 3]` the tour runs out and back along the arm to `A`. -/
theorem tour_eq_A {t : ℝ} (h1 : 1 ≤ t) (h3 : t ≤ 3) :
    tour t = ptO + armV (1, -2, 1, 0) (1, -1, 1, 0) (tri 2 t) := by
  simp [tour, triQ_of h1 (by linarith),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 4 ∨ _)),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 6 ∨ _)),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 8 ∨ _)), armV_zero]

/-- On `[3, 5]` the tour runs out and back along the arm to `C`. -/
theorem tour_eq_C {t : ℝ} (h1 : 3 ≤ t) (h3 : t ≤ 5) :
    tour t = ptO + armV (1, -2, -1, 0) (1, -1, -1, 0) (tri 4 t) := by
  simp [tour, triQ_of (by linarith : 1 ≤ t) (by linarith),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 6 ∨ _)),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 8 ∨ _)),
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 2 + 1 ≤ t)), armV_zero]

/-- On `[5, 7]` the tour runs out and back along the arm to `D`. -/
theorem tour_eq_D {t : ℝ} (h1 : 5 ≤ t) (h3 : t ≤ 7) :
    tour t = ptO + armV (0, -3, 0, 0) (0, -1, 0, 0) (tri 6 t) := by
  simp [tour, triQ_of (by linarith : 1 ≤ t) (by linarith),
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 4 + 1 ≤ t)),
    tri_of_le (one_le_abs_sub (Or.inl (by linarith) : t + 1 ≤ 8 ∨ _)),
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 2 + 1 ≤ t)), armV_zero]

/-- On `[7, 9]` the tour runs out and back along the arm to `B`. -/
theorem tour_eq_B {t : ℝ} (h1 : 7 ≤ t) (h3 : t ≤ 9) :
    tour t = ptO + armV (2, -3, 0, 0) (2, -1, 0, 0) (tri 8 t) := by
  simp [tour, triQ_of (by linarith : 1 ≤ t) h3,
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 4 + 1 ≤ t)),
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 6 + 1 ≤ t)),
    tri_of_le (one_le_abs_sub (Or.inr (by linarith) : _ ∨ 2 + 1 ≤ t)), armV_zero]

/-- The tour starts at `Q`. -/
theorem tour_zero : tour 0 = (1, -1, 2, 0) := by
  rw [tour_eq_Q (Or.inl zero_le_one), show triQ 0 = 1 by norm_num [triQ], arm_one]

/-- The tour ends at `Q`. -/
theorem tour_ten : tour 10 = (1, -1, 2, 0) := by
  rw [tour_eq_Q (Or.inr (by norm_num)), show triQ 10 = 1 by norm_num [triQ], arm_one]

/-- On `[0, 10]` the tour stays in the 5-od. -/
theorem tour_mem {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 10) : tour t ∈ fiveOd := by
  obtain ⟨h0, h10⟩ := ht
  by_cases hQ : t ≤ 1 ∨ 9 ≤ t
  · rw [tour_eq_Q hQ]
    refine Or.inr (arm_mem ?_)
    rcases hQ with h | h
    · rw [triQ, max_eq_right (by linarith), max_eq_left (by linarith)]
      constructor <;> linarith
    · rw [triQ, max_eq_left (by linarith), max_eq_right (by linarith)]
      constructor <;> linarith
  push Not at hQ
  obtain ⟨h1, h9⟩ := hQ
  rcases le_total t 3 with h3 | h3
  · rw [tour_eq_A h1.le h3]; exact Or.inl (Or.inl (Or.inl (Or.inl (arm_mem (tri_mem _ _)))))
  rcases le_total t 5 with h5 | h5
  · rw [tour_eq_C h3 h5]; exact Or.inl (Or.inl (Or.inr (arm_mem (tri_mem _ _))))
  rcases le_total t 7 with h7 | h7
  · rw [tour_eq_D h5 h7]; exact Or.inl (Or.inr (arm_mem (tri_mem _ _)))
  · rw [tour_eq_B h7 h9.le]; exact Or.inl (Or.inl (Or.inl (Or.inr (arm_mem (tri_mem _ _)))))

/-- Every point of the 5-od is on the tour. -/
theorem tour_surj {x : E4} (hx : x ∈ fiveOd) : ∃ t ∈ Icc (0 : ℝ) 10, tour t = x := by
  rcases hx with ((((hx | hx) | hx) | hx) | hx)
  · obtain ⟨u, hu, rfl⟩ := arm_surj hx
    refine ⟨2 - 1 + u, ⟨by linarith [hu.1], by linarith [hu.2]⟩, ?_⟩
    rw [tour_eq_A (by linarith [hu.1]) (by linarith [hu.2]), tri_eq hu]
  · obtain ⟨u, hu, rfl⟩ := arm_surj hx
    refine ⟨8 - 1 + u, ⟨by linarith [hu.1], by linarith [hu.2]⟩, ?_⟩
    rw [tour_eq_B (by linarith [hu.1]) (by linarith [hu.2]), tri_eq hu]
  · obtain ⟨u, hu, rfl⟩ := arm_surj hx
    refine ⟨4 - 1 + u, ⟨by linarith [hu.1], by linarith [hu.2]⟩, ?_⟩
    rw [tour_eq_C (by linarith [hu.1]) (by linarith [hu.2]), tri_eq hu]
  · obtain ⟨u, hu, rfl⟩ := arm_surj hx
    refine ⟨6 - 1 + u, ⟨by linarith [hu.1], by linarith [hu.2]⟩, ?_⟩
    rw [tour_eq_D (by linarith [hu.1]) (by linarith [hu.2]), tri_eq hu]
  · obtain ⟨u, hu, rfl⟩ := arm_surj hx
    refine ⟨1 - u, ⟨by linarith [hu.2], by linarith [hu.1]⟩, ?_⟩
    rw [tour_eq_Q (Or.inl (by linarith [hu.1]))]
    congr 2
    rw [triQ, max_eq_right (by linarith [hu.1]), max_eq_left (by linarith [hu.1])]
    ring

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj

end
end _Consolidated_005

-- Source: SobolewskiContinuum/ZDefs.lean
section _Consolidated_006

/-!
# Sobolewski's chainable booklet `Z`: definitions

M. Sobolewski (*A weakly chainable uniquely arcwise connected continuum without the fixed point
property*, Fund. Math. 228 (2015), 81–86; read in full) proves that his continuum is
weakly chainable by mapping onto it an "accordion-like booklet" `Z`, the quotient of the
parameter space `S × W` (the double `sin (1/x)`-curve times the page indices) by the relation
that glues, at the limit segment `a = 0`, the pages `1 + 1/(2i - 1)` and `1 + 1/(2i)` and the
pages `-1 - 1/(2i)` and `-1 - 1/(2i + 1)`, and, at the limit segment `a = 2`, the pages `w` and
`-w`.

Here `Z` is realised concretely inside `ℝ⁴` (the agents' own model): `Zset` is the image of
`Kset = Sset × W` under
`Gz (a, b, w) = (a, b, (1 - a/2) pz w, (a/2) qz w)`, where `qz w = |w|` and `pz` is a continuous
function with `pz (±1) = ±1`, `pz (1 + 1/n) = 1 + 1/(2 ⌈n/2⌉)`, `pz (-2) = -2` and
`pz (-1 - 1/n) = -1 - 1/(2 ⌊n/2⌋)` for `n ≥ 2` (obtained from its values on `W` by the Tietze
extension theorem). We prove that `Gz` is continuous, describe its fibres (`Gz_eq_iff`, which is
exactly Sobolewski's relation), and show that `Gz : Kset → Zset` is a quotient map.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

/-! ### The page indices -/

/-- The positive page index `1 + 1/n`. -/
noncomputable def wP (n : ℕ) : ℝ := 1 + 1 / (n : ℝ)

/-- The negative page index `-1 - 1/n`. -/
noncomputable def wN (n : ℕ) : ℝ := -1 - 1 / (n : ℝ)

/-- `1` is a page index. -/
theorem one_mem_W : (1 : ℝ) ∈ W := mem_insert _ _

/-- `-1` is a page index. -/
theorem neg_one_mem_W : (-1 : ℝ) ∈ W := mem_insert_of_mem _ (mem_insert _ _)

/-- `1 + 1/n` is a page index for `n ≥ 1`. -/
theorem wP_mem_W {n : ℕ} (hn : 1 ≤ n) : wP n ∈ W := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  refine mem_insert_of_mem _ (mem_insert_of_mem _ ⟨2 * k, ?_⟩)
  rw [acc_even, wP]; push_cast; ring

/-- `-1 - 1/n` is a page index for `n ≥ 1`. -/
theorem wN_mem_W {n : ℕ} (hn : 1 ≤ n) : wN n ∈ W := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  refine mem_insert_of_mem _ (mem_insert_of_mem _ ⟨2 * k + 1, ?_⟩)
  rw [acc_odd, wN]; push_cast; ring

/-- Every page index is `1`, `-1`, `1 + 1/n` or `-1 - 1/n` with `n ≥ 1`. -/
theorem W_cases {w : ℝ} (hw : w ∈ W) :
    w = 1 ∨ w = -1 ∨ ∃ n : ℕ, 1 ≤ n ∧ (w = wP n ∨ w = wN n) := by
  simp only [W, mem_insert_iff, mem_range] at hw
  rcases hw with rfl | rfl | ⟨k, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · right; right
    obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
    · exact ⟨m + 1, by omega, Or.inl (by rw [acc_even, wP]; push_cast; ring)⟩
    · exact ⟨m + 1, by omega, Or.inr (by rw [acc_odd, wN]; push_cast; ring)⟩

/-- `1/n` is positive for `n ≥ 1`. -/
theorem inv_nat_pos {n : ℕ} (hn : 1 ≤ n) : 0 < 1 / (n : ℝ) :=
  one_div_pos.2 (by exact_mod_cast hn)

/-- `1/n ≤ 1` for `n ≥ 1`. -/
theorem inv_nat_le_one {n : ℕ} (hn : 1 ≤ n) : 1 / (n : ℝ) ≤ 1 := by
  rw [div_le_one (by exact_mod_cast hn)]; exact_mod_cast hn

/-- The absolute value of `1 + 1/n`. -/
theorem abs_wP (n : ℕ) : |wP n| = 1 + 1 / (n : ℝ) :=
  abs_of_pos (by unfold wP; positivity)

/-- The absolute value of `-1 - 1/n`. -/
theorem abs_wN (n : ℕ) : |wN n| = 1 + 1 / (n : ℝ) := by
  have : 0 ≤ 1 / (n : ℝ) := by positivity
  rw [wN, abs_of_neg (by linarith)]; ring

/-- `1 + 1/n` is positive. -/
theorem wP_pos (n : ℕ) : 0 < wP n := by unfold wP; positivity

/-- `-1 - 1/n` is negative. -/
theorem wN_neg (n : ℕ) : wN n < 0 := by
  have : 0 ≤ 1 / (n : ℝ) := by positivity
  unfold wN; linarith

/-- Page indices have absolute value in `[1, 2]`. -/
theorem abs_mem_of_mem_W {w : ℝ} (hw : w ∈ W) : 1 ≤ |w| ∧ |w| ≤ 2 := by
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · norm_num
  · norm_num
  · rw [abs_wP]; constructor <;> linarith [inv_nat_pos hn, inv_nat_le_one hn]
  · rw [abs_wN]; constructor <;> linarith [inv_nat_pos hn, inv_nat_le_one hn]

/-- Page indices are nonzero. -/
theorem ne_zero_of_mem_W {w : ℝ} (hw : w ∈ W) : w ≠ 0 := by
  rintro rfl; have := (abs_mem_of_mem_W hw).1; norm_num at this

/-- The index `n` of a page `±(1 + 1/n)`. -/
noncomputable def nIdx (w : ℝ) : ℕ := ⌊1 / (|w| - 1)⌋₊

/-- The index of the page `1 + 1/n` is `n`. -/
theorem nIdx_wP (n : ℕ) : nIdx (wP n) = n := by
  rw [nIdx, abs_wP, add_sub_cancel_left, one_div_one_div, Nat.floor_natCast]

/-- The index of the page `-1 - 1/n` is `n`. -/
theorem nIdx_wN (n : ℕ) : nIdx (wN n) = n := by
  rw [nIdx, abs_wN, add_sub_cancel_left, one_div_one_div, Nat.floor_natCast]

/-- The positive pages `1 + 1/n` are distinct. -/
theorem wP_injective {n n' : ℕ} (h : wP n = wP n') : n = n' := by
  rw [← nIdx_wP n, h, nIdx_wP]

/-- The negative pages `-1 - 1/n` are distinct. -/
theorem wN_injective {n n' : ℕ} (h : wN n = wN n') : n = n' := by
  rw [← nIdx_wN n, h, nIdx_wN]

/-- For `c > 1`, only finitely many page indices have absolute value at least `c`. -/
theorem finite_W_abs_ge {c : ℝ} (hc : 1 < c) : {w ∈ W | c ≤ |w|}.Finite := by
  set K := ⌊1 / (c - 1)⌋₊
  refine (((Set.finite_Iic K).image wP).union ((Set.finite_Iic K).image wN)).subset ?_
  rintro w ⟨hw, hcw⟩
  have key : ∀ n : ℕ, 1 ≤ n → c ≤ 1 + 1 / (n : ℝ) → n ∈ Iic K := by
    intro n hn h
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    refine Nat.le_floor ?_
    rw [le_div_iff₀ (by linarith)]
    have : (c - 1) ≤ 1 / (n : ℝ) := by linarith
    rw [le_div_iff₀ hn'] at this
    linarith
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · norm_num at hcw; linarith
  · norm_num at hcw; linarith
  · rw [abs_wP] at hcw; exact Or.inl ⟨n, key n hn hcw, rfl⟩
  · rw [abs_wN] at hcw; exact Or.inr ⟨n, key n hn hcw, rfl⟩

/-- The pages other than `±1` are isolated in `W`. -/
theorem W_isolated {w₀ : ℝ} (h : 1 < |w₀|) : ∀ᶠ w in 𝓝[W] w₀, w = w₀ := by
  set c := (1 + |w₀|) / 2
  have hc : 1 < c := by simp only [c]; linarith
  set F := {w ∈ W | c ≤ |w|} \ {w₀}
  have hF : IsClosed F := ((finite_W_abs_ge hc).sdiff).isClosed
  have hU : IsOpen ({w : ℝ | c < |w|} ∩ Fᶜ) :=
    (isOpen_lt continuous_const continuous_abs).inter hF.isOpen_compl
  have hw₀U : w₀ ∈ {w : ℝ | c < |w|} ∩ Fᶜ :=
    ⟨by simp only [mem_ofPred_eq, c]; linarith, fun h ↦ h.2 rfl⟩
  refine mem_nhdsWithin.2 ⟨_, hU, hw₀U, fun w ⟨⟨hcw, hwF⟩, hwW⟩ ↦ ?_⟩
  by_contra hne
  exact hwF ⟨⟨hwW, le_of_lt hcw⟩, hne⟩

/-! ### The function `pz` -/

/-- The value `pz0` on `W` (arbitrary off `W`): `pz0 (±1) = ±1`,
`pz0 (1 + 1/n) = 1 + 1/(2 ⌈n/2⌉)`, `pz0 (-1 - 1/n) = -1 - 1/max 1 (2 ⌊n/2⌋)`. -/
noncomputable def pz0 (w : ℝ) : ℝ :=
  if |w| ≤ 1 then w
  else if 0 < w then 1 + 1 / ((2 * ((nIdx w + 1) / 2) : ℕ) : ℝ)
  else -1 - 1 / ((max 1 (2 * (nIdx w / 2)) : ℕ) : ℝ)

/-- The value of `pz0` on the page `1 + 1/n`. -/
theorem pz0_wP {n : ℕ} (hn : 1 ≤ n) :
    pz0 (wP n) = 1 + 1 / ((2 * ((n + 1) / 2) : ℕ) : ℝ) := by
  have : ¬ |wP n| ≤ 1 := by rw [abs_wP]; linarith [inv_nat_pos hn]
  rw [pz0, ite_eq_right this, ite_eq_left (wP_pos n), nIdx_wP]

/-- The value of `pz0` on the page `-1 - 1/n`. -/
theorem pz0_wN {n : ℕ} (hn : 1 ≤ n) :
    pz0 (wN n) = -1 - 1 / ((max 1 (2 * (n / 2)) : ℕ) : ℝ) := by
  have : ¬ |wN n| ≤ 1 := by rw [abs_wN]; linarith [inv_nat_pos hn]
  rw [pz0, ite_eq_right this, ite_eq_right (not_lt.2 (wN_neg n).le), nIdx_wN]

/-- `pz0 1 = 1`. -/
theorem pz0_one : pz0 1 = 1 := by simp only [pz0, abs_one, Std.le_refl, ↓reduceIte]

/-- `pz0 (-1) = -1`. -/
theorem pz0_neg_one : pz0 (-1) = -1 := by simp only [pz0, abs_neg, abs_one, Std.le_refl, ↓reduceIte]

/-- On positive pages, `pz0` is within `|w| - 1` of `1`. -/
theorem pz0_bound_pos {w : ℝ} (hw : w ∈ W) (hpos : 0 < w) : |pz0 w - 1| ≤ |w| - 1 := by
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · simp only [pz0_one, sub_self, abs_zero, abs_one, Std.le_refl]
  · norm_num at hpos
  · rw [pz0_wP hn, abs_wP, add_sub_cancel_left, add_sub_cancel_left]
    have h1 : (n : ℝ) ≤ ((2 * ((n + 1) / 2) : ℕ) : ℝ) := by exact_mod_cast (by omega)
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    rw [abs_of_pos (one_div_pos.2 (by linarith))]
    exact one_div_le_one_div_of_le hn' h1
  · exact absurd hpos (not_lt.2 (wN_neg n).le)

/-- On negative pages, `pz0` is within `2 (|w| - 1)` of `-1`. -/
theorem pz0_bound_neg {w : ℝ} (hw : w ∈ W) (hneg : w < 0) :
    |pz0 w + 1| ≤ 2 * (|w| - 1) := by
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · norm_num at hneg
  · simp only [pz0_neg_one, neg_add_cancel, abs_zero, abs_neg, abs_one, sub_self, mul_zero,
      Std.le_refl]
  · exact absurd hneg (not_lt.2 (wP_pos n).le)
  · rw [pz0_wN hn, abs_wN, add_sub_cancel_left]
    have hk : (1 : ℝ) ≤ ((max 1 (2 * (n / 2)) : ℕ) : ℝ) := by exact_mod_cast le_max_left _ _
    have h1 : (n : ℝ) ≤ 2 * ((max 1 (2 * (n / 2)) : ℕ) : ℝ) := by
      exact_mod_cast (show n ≤ 2 * max 1 (2 * (n / 2)) by omega)
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    rw [show -1 - 1 / ((max 1 (2 * (n / 2)) : ℕ) : ℝ) + 1 =
      -(1 / ((max 1 (2 * (n / 2)) : ℕ) : ℝ)) by ring, abs_neg,
      abs_of_pos (one_div_pos.2 (by linarith)), div_le_iff₀ (by linarith)]
    rw [← mul_div_assoc, mul_one, div_mul_eq_mul_div, le_div_iff₀ hn']
    linarith

/-- `pz0` is continuous on `W`. -/
theorem continuousOn_pz0 : ContinuousOn pz0 W := by
  intro w₀ hw₀
  rcases lt_or_ge 1 |w₀| with h | h
  · exact tendsto_const_nhds.congr' ((W_isolated h).mono fun w hw ↦ by rw [hw])
  · have hw₀' : w₀ = 1 ∨ w₀ = -1 := by
      rcases W_cases hw₀ with h1 | h1 | ⟨n, hn, rfl | rfl⟩
      · exact Or.inl h1
      · exact Or.inr h1
      · rw [abs_wP] at h; linarith [inv_nat_pos hn]
      · rw [abs_wN] at h; linarith [inv_nat_pos hn]
    rw [Metric.continuousWithinAt_iff]
    intro ε hε
    refine ⟨min 1 (ε / 2), by positivity, fun {w} hw hd ↦ ?_⟩
    rw [Real.dist_eq] at hd ⊢
    have hd1 := lt_of_lt_of_le hd (min_le_left _ _)
    have hd2 := lt_of_lt_of_le hd (min_le_right _ _)
    rcases hw₀' with rfl | rfl
    · have hpos : 0 < w := by linarith [(abs_lt.1 hd1).1]
      have := pz0_bound_pos hw hpos
      rw [abs_of_pos hpos] at this
      rw [pz0_one]
      linarith [le_abs_self (w - 1)]
    · have hneg : w < 0 := by linarith [(abs_lt.1 hd1).2]
      have := pz0_bound_neg hw hneg
      rw [abs_of_neg hneg] at this
      rw [pz0_neg_one, sub_neg_eq_add]
      rw [sub_neg_eq_add] at hd2
      linarith [neg_abs_le (w + 1)]

/-- `pz0` has a continuous extension from `W` to `ℝ` (Tietze). -/
theorem exists_pz : ∃ g : C(ℝ, ℝ), ∀ w ∈ W, g w = pz0 w := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq isCompact_W.isClosed
    ⟨W.domRestrict pz0, continuousOn_iff_continuous_domRestrict.1 continuousOn_pz0⟩
  exact ⟨g, fun w hw ↦ DFunLike.congr_fun hg ⟨w, hw⟩⟩

/-- A continuous function `ℝ → ℝ` which on `W` takes the values `pz (±1) = ±1`,
`pz (1 + 1/n) = 1 + 1/(2 ⌈n/2⌉)`, `pz (-2) = -2` and `pz (-1 - 1/n) = -1 - 1/(2 ⌊n/2⌋)`
(`n ≥ 2`). -/
noncomputable def pz : ℝ → ℝ := ⇑(Classical.choose exists_pz)

/-- The second page coordinate `qz w = |w|`. -/
noncomputable def qz (w : ℝ) : ℝ := |w|

/-- `pz` is continuous. -/
theorem continuous_pz : Continuous pz := (Classical.choose exists_pz).continuous

/-- `qz` is continuous. -/
theorem continuous_qz : Continuous qz := continuous_abs

/-- On `W`, `pz` agrees with `pz0`. -/
theorem pz_eq_pz0 {w : ℝ} (hw : w ∈ W) : pz w = pz0 w := Classical.choose_spec exists_pz w hw

/-- `pz 1 = 1`. -/
theorem pz_one : pz 1 = 1 := by rw [pz_eq_pz0 one_mem_W, pz0_one]

/-- `pz (-1) = -1`. -/
theorem pz_neg_one : pz (-1) = -1 := by rw [pz_eq_pz0 neg_one_mem_W, pz0_neg_one]

/-- The value of `pz` on the page `1 + 1/n`: `1 + 1/(2 ⌈n/2⌉)`. -/
theorem pz_wP {n : ℕ} (hn : 1 ≤ n) : pz (wP n) = 1 + 1 / ((2 * ((n + 1) / 2) : ℕ) : ℝ) := by
  rw [pz_eq_pz0 (wP_mem_W hn), pz0_wP hn]

/-- The value of `pz` on the page `-1 - 1/n`: `-1 - 1/max 1 (2 ⌊n/2⌋)`. -/
theorem pz_wN {n : ℕ} (hn : 1 ≤ n) :
    pz (wN n) = -1 - 1 / ((max 1 (2 * (n / 2)) : ℕ) : ℝ) := by
  rw [pz_eq_pz0 (wN_mem_W hn), pz0_wN hn]

/-- The pages `1 + 1/(2i+1)` and `1 + 1/(2i+2)` have the same `pz`. -/
theorem pz_wP_pair (i : ℕ) : pz (wP (2 * i + 1)) = pz (wP (2 * i + 2)) := by
  rw [pz_wP (by omega), pz_wP (by omega), show (2 * i + 1 + 1) / 2 = (2 * i + 2 + 1) / 2 by omega]

/-- The pages `-1 - 1/(2i+2)` and `-1 - 1/(2i+3)` have the same `pz`. -/
theorem pz_wN_pair (i : ℕ) : pz (wN (2 * i + 2)) = pz (wN (2 * i + 3)) := by
  rw [pz_wN (by omega), pz_wN (by omega), show (2 * i + 2) / 2 = (2 * i + 3) / 2 by omega]

/-- On positive pages, `pz` is within `|w| - 1` of `1`. -/
theorem pz_bound_pos {w : ℝ} (hw : w ∈ W) (hpos : 0 < w) : |pz w - 1| ≤ |w| - 1 := by
  rw [pz_eq_pz0 hw]; exact pz0_bound_pos hw hpos

/-- On negative pages, `pz` is within `2 (|w| - 1)` of `-1`. -/
theorem pz_bound_neg {w : ℝ} (hw : w ∈ W) (hneg : w < 0) : |pz w + 1| ≤ 2 * (|w| - 1) := by
  rw [pz_eq_pz0 hw]; exact pz0_bound_neg hw hneg

/-- `pz (1 + 1/n) > 1`. -/
theorem pz_wP_gt_one {n : ℕ} (hn : 1 ≤ n) : 1 < pz (wP n) := by
  rw [pz_wP hn]
  have : (0 : ℝ) < ((2 * ((n + 1) / 2) : ℕ) : ℝ) := by exact_mod_cast (by omega)
  have := one_div_pos.2 this
  linarith

/-- `pz (-1 - 1/n) < -1`. -/
theorem pz_wN_lt_neg_one {n : ℕ} (hn : 1 ≤ n) : pz (wN n) < -1 := by
  rw [pz_wN hn]
  have : (0 : ℝ) < ((max 1 (2 * (n / 2)) : ℕ) : ℝ) :=
    by exact_mod_cast (lt_of_lt_of_le one_pos (le_max_left _ _))
  have := one_div_pos.2 this
  linarith

/-- `pz` is positive on positive pages. -/
theorem pz_pos {w : ℝ} (hw : w ∈ W) (hpos : 0 < w) : 0 < pz w := by
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · rw [pz_one]; norm_num
  · norm_num at hpos
  · linarith [pz_wP_gt_one hn]
  · exact absurd hpos (not_lt.2 (wN_neg n).le)

/-- `pz` is negative on negative pages. -/
theorem pz_neg {w : ℝ} (hw : w ∈ W) (hneg : w < 0) : pz w < 0 := by
  have h1 := pz_bound_neg hw hneg
  have h2 := (abs_mem_of_mem_W hw).2
  have h3 := (abs_mem_of_mem_W hw).1
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · norm_num at hneg
  · rw [pz_neg_one]; norm_num
  · exact absurd hneg (not_lt.2 (wP_pos n).le)
  · rw [pz_wN hn]
    have : (0 : ℝ) < 1 / ((max 1 (2 * (n / 2)) : ℕ) : ℝ) :=
      one_div_pos.2 (by exact_mod_cast (lt_of_lt_of_le one_pos (le_max_left _ _)))
    linarith

/-- `|pz w| ≤ 2` on `W`. -/
theorem abs_pz_le_two {w : ℝ} (hw : w ∈ W) : |pz w| ≤ 2 := by
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · rw [pz_one]; norm_num
  · rw [pz_neg_one]; norm_num
  · have hk : (1 : ℝ) ≤ ((2 * ((n + 1) / 2) : ℕ) : ℝ) := by exact_mod_cast (by omega)
    have := inv_nat_le_one (n := 2 * ((n + 1) / 2)) (by omega)
    have := pz_wP_gt_one hn
    rw [abs_of_pos (by linarith), pz_wP hn]
    linarith
  · have := inv_nat_le_one (n := max 1 (2 * (n / 2))) (le_max_left _ _)
    have := pz_wN_lt_neg_one hn
    rw [abs_of_neg (by linarith), pz_wN hn]
    linarith

/-- On `W`, `pz` and `qz` together determine the page. -/
theorem eq_of_pz_eq_of_qz_eq {w w' : ℝ} (hw : w ∈ W) (hw' : w' ∈ W) (hp : pz w = pz w')
    (hq : qz w = qz w') : w = w' := by
  rcases abs_eq_abs.1 hq with h | h
  · exact h
  · exfalso
    rcases lt_or_gt_of_ne (ne_zero_of_mem_W hw') with h' | h'
    · have := pz_neg hw' h'; have := pz_pos hw (by linarith); linarith
    · have := pz_pos hw' h'; have := pz_neg hw (by linarith); linarith

private theorem nat_of_one_add_inv_eq {k k' : ℕ} (h : 1 + 1 / (k : ℝ) = 1 + 1 / (k' : ℝ)) :
    k = k' := by
  have : 1 / (k : ℝ) = 1 / (k' : ℝ) := by linarith
  rw [one_div, one_div, inv_inj] at this
  exact_mod_cast this

private theorem nat_of_neg_one_sub_inv_eq {k k' : ℕ}
    (h : -1 - 1 / (k : ℝ) = -1 - 1 / (k' : ℝ)) : k = k' := by
  have : 1 / (k : ℝ) = 1 / (k' : ℝ) := by linarith
  rw [one_div, one_div, inv_inj] at this
  exact_mod_cast this

/-- The fibres of `pz` on `W`: two pages with the same `pz` are equal or one of the gluing
pairs `{1 + 1/(2i+1), 1 + 1/(2i+2)}`, `{-1 - 1/(2i+2), -1 - 1/(2i+3)}`. -/
theorem eq_or_pair_of_pz_eq {w w' : ℝ} (hw : w ∈ W) (hw' : w' ∈ W) (h : pz w = pz w') :
    w = w' ∨ ∃ i : ℕ,
      (w = wP (2 * i + 1) ∧ w' = wP (2 * i + 2)) ∨ (w = wP (2 * i + 2) ∧ w' = wP (2 * i + 1)) ∨
      (w = wN (2 * i + 2) ∧ w' = wN (2 * i + 3)) ∨ (w = wN (2 * i + 3) ∧ w' = wN (2 * i + 2)) := by
  have sgn : ∀ {u v : ℝ}, u ∈ W → v ∈ W → 0 < u → v < 0 → pz u ≠ pz v :=
    fun hu hv hu' hv' he ↦ by linarith [pz_pos hu hu', pz_neg hv hv']
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩ <;>
    rcases W_cases hw' with rfl | rfl | ⟨n', hn', rfl | rfl⟩
  all_goals try first
    | exact Or.inl rfl
    | exact absurd h (sgn hw hw' one_pos neg_one_lt_zero)
    | exact absurd h.symm (sgn hw' hw one_pos neg_one_lt_zero)
    | exact absurd h (sgn hw hw' (wP_pos _) neg_one_lt_zero)
    | exact absurd h (sgn hw hw' one_pos (wN_neg _))
    | exact absurd h (sgn hw hw' (wP_pos _) (wN_neg _))
    | exact absurd h.symm (sgn hw' hw (wP_pos _) neg_one_lt_zero)
    | exact absurd h.symm (sgn hw' hw one_pos (wN_neg _))
    | exact absurd h.symm (sgn hw' hw (wP_pos _) (wN_neg _))
  · rw [pz_one] at h; linarith [pz_wP_gt_one hn']
  · rw [pz_neg_one] at h; linarith [pz_wN_lt_neg_one hn']
  · rw [pz_one] at h; linarith [pz_wP_gt_one hn]
  · rw [pz_wP hn, pz_wP hn'] at h
    have h2 := nat_of_one_add_inv_eq h
    rcases (by omega : n = n' ∨ (n = 2 * (n / 2) + 1 ∧ n' = 2 * (n / 2) + 2) ∨
        (n = 2 * (n' / 2) + 2 ∧ n' = 2 * (n' / 2) + 1)) with h3 | ⟨h3, h4⟩ | ⟨h3, h4⟩
    · exact Or.inl (by rw [h3])
    · exact Or.inr ⟨n / 2, Or.inl ⟨by rw [← h3], by rw [← h4]⟩⟩
    · exact Or.inr ⟨n' / 2, Or.inr (Or.inl ⟨by rw [← h3], by rw [← h4]⟩)⟩
  · rw [pz_neg_one] at h; linarith [pz_wN_lt_neg_one hn]
  · rw [pz_wN hn, pz_wN hn'] at h
    have h2 := nat_of_neg_one_sub_inv_eq h
    rcases (by omega : n = n' ∨ (n = 2 * (n / 2 - 1) + 2 ∧ n' = 2 * (n / 2 - 1) + 3) ∨
        (n = 2 * (n' / 2 - 1) + 3 ∧ n' = 2 * (n' / 2 - 1) + 2)) with h3 | ⟨h3, h4⟩ | ⟨h3, h4⟩
    · exact Or.inl (by rw [h3])
    · exact Or.inr ⟨n / 2 - 1, Or.inr (Or.inr (Or.inl ⟨by rw [← h3], by rw [← h4]⟩))⟩
    · exact Or.inr ⟨n' / 2 - 1, Or.inr (Or.inr (Or.inr ⟨by rw [← h3], by rw [← h4]⟩))⟩

/-! ### The booklet `Z` -/

/-- The map from the parameter space onto Sobolewski's chainable booklet:
`Gz (a, b, w) = (a, b, (1 - a/2) pz w, (a/2) qz w)`. -/
noncomputable def Gz (x : (ℝ × ℝ) × ℝ) : E4 :=
  (x.1.1, x.1.2, (1 - x.1.1 / 2) * pz x.2, (x.1.1 / 2) * qz x.2)

/-- Sobolewski's chainable booklet, as a subset of `ℝ⁴`. -/
noncomputable def Zset : Set E4 := Gz '' Kset

/-- Sobolewski's chainable booklet, as a type (with the sup metric of `ℝ⁴`). -/
abbrev ZSpace : Type := ↥Zset

/-- The booklet map is continuous. -/
theorem continuous_Gz : Continuous Gz := by
  unfold Gz
  have := continuous_pz
  have := continuous_qz
  fun_prop

/-- The fibres of the booklet map on the parameter space: two parameters have the same image
iff they are equal, or they lie over the same point of the segment `a = 0` on pages with the
same `pz`, or over the same point of the segment `a = 2` on pages with the same `qz`. -/
theorem Gz_eq_iff {x y : (ℝ × ℝ) × ℝ} (hx : x ∈ Kset) (hy : y ∈ Kset) :
    Gz x = Gz y ↔ x = y ∨ (x.1 = y.1 ∧ x.1.1 = 0 ∧ pz x.2 = pz y.2) ∨
      (x.1 = y.1 ∧ x.1.1 = 2 ∧ qz x.2 = qz y.2) := by
  obtain ⟨⟨a, b⟩, w⟩ := x
  obtain ⟨⟨a', b'⟩, w'⟩ := y
  simp only [Gz, Prod.mk.injEq]
  constructor
  · rintro ⟨rfl, rfl, hc, hd⟩
    by_cases h0 : a = 0
    · subst h0; right; left; simpa only [and_self, true_and, zero_div, sub_zero, one_mul] using hc
    by_cases h2 : a = 2
    · subst h2; right; right; simpa only [and_self, true_and, ne_eq, OfNat.ofNat_ne_zero,
        not_false_eq_true, div_self, one_mul] using hd
    left
    have ha := hx.1.1
    have hc' : pz w = pz w' :=
      mul_left_cancel₀ (by intro h; apply h2; linarith) hc
    have hd' : qz w = qz w' := mul_left_cancel₀ (by intro h; apply h0; linarith) hd
    exact ⟨⟨rfl, rfl⟩, eq_of_pz_eq_of_qz_eq hx.2 hy.2 hc' hd'⟩
  · rintro (⟨⟨rfl, rfl⟩, rfl⟩ | ⟨⟨rfl, rfl⟩, rfl, hp⟩ | ⟨⟨rfl, rfl⟩, rfl, hq⟩)
    · exact ⟨rfl, rfl, rfl, rfl⟩
    · exact ⟨rfl, rfl, by rw [hp], by simp only [zero_div, zero_mul]⟩
    · exact ⟨rfl, rfl, by simp, by rw [hq]⟩

/-- The booklet map, as a map from the parameter space onto `Z`. -/
noncomputable def GzK (x : Kset) : ZSpace := ⟨Gz x, mem_image_of_mem Gz x.property⟩

/-- The booklet map `Kset → Z` is continuous. -/
theorem continuous_GzK : Continuous GzK :=
  (continuous_Gz.comp continuous_subtypeVal).subtype_mk _

/-- The booklet map `Kset → Z` is surjective. -/
theorem surjective_GzK : Function.Surjective GzK := by
  rintro ⟨z, x, hx, rfl⟩
  exact ⟨⟨x, hx⟩, rfl⟩

/-- The parameter space is compact. -/
instance : CompactSpace Kset := isCompact_iff_compactSpace.1 isCompact_Kset

/-- The booklet is compact. -/
theorem isCompact_Zset : IsCompact Zset := isCompact_Kset.image continuous_Gz

/-- The booklet is compact. -/
instance : CompactSpace ZSpace := isCompact_iff_compactSpace.1 isCompact_Zset

/-- The booklet map `Kset → Z` is a quotient map. -/
theorem isQuotientMap_GzK : Topology.IsQuotientMap GzK :=
  .of_surjective_continuous surjective_GzK continuous_GzK

/-- Points of the left limit segment belong to the double `sin (1/x)`-curve. -/
theorem mem_Sset_zero {b : ℝ} (hb : b ∈ Icc (-1 : ℝ) 1) : ((0 : ℝ), b) ∈ Sset :=
  ⟨⟨le_rfl, by norm_num⟩, hb, fun h ↦ (lt_irrefl _ h.1).elim⟩

/-- Points of the right limit segment belong to the double `sin (1/x)`-curve. -/
theorem mem_Sset_two {b : ℝ} (hb : b ∈ Icc (-1 : ℝ) 1) : ((2 : ℝ), b) ∈ Sset :=
  ⟨⟨by norm_num, le_rfl⟩, hb, fun h ↦ (lt_irrefl _ h.2).elim⟩

/-- The booklet has at least two points. -/
instance : Nontrivial ZSpace := by
  refine ⟨⟨GzK ⟨((0, -1), 1), mem_Sset_zero (by norm_num), one_mem_W⟩,
    GzK ⟨((0, 1), 1), mem_Sset_zero (by norm_num), one_mem_W⟩, fun h ↦ ?_⟩⟩
  have := congrArg (fun z : ZSpace ↦ z.val.2.1) h
  simp only [GzK, Gz, zero_div, sub_zero, one_mul, zero_mul] at this
  linarith

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_006

-- Source: SobolewskiContinuum/Stages.lean
section _Consolidated_007

/-!
# A weakly chainable uniquely arcwise connected continuum: stages and incidences

For the concrete model, inside `ℝ⁴`, of the continuum of M. Sobolewski
(*A weakly chainable uniquely arcwise connected continuum without the fixed point property*,
Fund. Math. 228 (2015), 81–86; read in full): the finite stages exhaust the
continuum and are closed; the intersections of the pieces glued at each step of the
construction of the stages are single points; the usual coordinates are injective on each
piece. The model and the arguments are the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

namespace Uac

/-! ### Stages -/

/-- The stages lie in the continuum. -/
theorem stage_subset_Xset (n : ℕ) : stage n ⊆ Xset := by
  intro q hq
  simp only [stage, mem_union, mem_iUnion, exists_prop] at hq
  rcases hq with (((((h | h) | h) | h) | h) | ⟨k, -, h⟩) | ⟨k, -, h⟩
  · exact fiveOd_subset_Xset h
  · exact segI_subset_Xset h
  · exact segI'_subset_Xset h
  · exact line_subset_Xset one_mem_W h
  · exact line_subset_Xset neg_one_mem_W h
  · exact line_subset_Xset (acc_mem_W k) h
  · exact bridge_subset_Xset k h

theorem stage_zero : stage 0 = fiveOd ∪ segI ∪ segI' ∪ line 1 ∪ line (-1) ∪ line 2 := by
  ext q
  simp only [stage, nonpos_iff_eq_zero, iUnion_iUnion_eq_left, acc_zero, not_lt_zero,
      iUnion_of_empty, iUnion_empty, empty_subset, sup_of_le_left, mem_union]

theorem exists_le_succ' {P : ℕ → Prop} {n : ℕ} :
    (∃ i ≤ n + 1, P i) ↔ (∃ i ≤ n, P i) ∨ P (n + 1) := by
  constructor
  · rintro ⟨i, hi, h⟩
    rcases Nat.lt_or_eq_of_le hi with hi | rfl
    · exact Or.inl ⟨i, by omega, h⟩
    · exact Or.inr h
  · rintro (⟨i, hi, h⟩ | h)
    · exact ⟨i, by omega, h⟩
    · exact ⟨n + 1, le_rfl, h⟩

theorem exists_lt_succ' {P : ℕ → Prop} {n : ℕ} :
    (∃ i < n + 1, P i) ↔ (∃ i < n, P i) ∨ P n := by
  constructor
  · rintro ⟨i, hi, h⟩
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hi | rfl
    · exact Or.inl ⟨i, hi, h⟩
    · exact Or.inr h
  · rintro (⟨i, hi, h⟩ | h)
    · exact ⟨i, by omega, h⟩
    · exact ⟨n, by omega, h⟩

theorem stage_succ (n : ℕ) : stage (n + 1) = stage n ∪ bridge n ∪ line (acc (n + 1)) := by
  ext q
  simp only [stage, mem_union, mem_iUnion, exists_prop, exists_le_succ', exists_lt_succ']
  generalize (∃ i ≤ n, q ∈ line (acc i)) = A
  generalize (∃ i < n, q ∈ bridge i) = B
  tauto

theorem stage_mono : Monotone stage := by
  refine monotone_nat_of_le_succ fun n ↦ ?_
  rw [stage_succ]
  exact subset_union_left.trans subset_union_left

theorem segI_subset_stage (n : ℕ) : segI ∪ segI' ⊆ stage n := by
  rintro q (h | h) <;> simp only [stage, mem_union] <;> tauto

theorem fiveOd_subset_stage (n : ℕ) : fiveOd ⊆ stage n := by
  intro q h; simp only [stage, mem_union]; tauto

theorem line_one_subset_stage (n : ℕ) : line 1 ∪ line (-1) ⊆ stage n := by
  rintro q (h | h) <;> simp only [stage, mem_union] <;> tauto

theorem line_acc_subset_stage {k n : ℕ} (h : k ≤ n) : line (acc k) ⊆ stage n := by
  intro q hq; simp only [stage, mem_union, mem_iUnion, exists_prop]
  exact Or.inl (Or.inr ⟨k, h, hq⟩)

theorem bridge_subset_stage {k n : ℕ} (h : k < n) : bridge k ⊆ stage n := by
  intro q hq; simp only [stage, mem_union, mem_iUnion, exists_prop]
  exact Or.inr ⟨k, h, hq⟩

/-- The continuum is the union of the stages. -/
theorem Xset_eq_iUnion_stage : Xset = ⋃ n, stage n := by
  apply Subset.antisymm
  · intro q hq
    rcases mem_Xset.1 hq with h | h | ⟨w, hw, h⟩ | ⟨k, h⟩ | h
    · exact mem_iUnion.2 ⟨0, segI_subset_stage 0 (Or.inl h)⟩
    · exact mem_iUnion.2 ⟨0, segI_subset_stage 0 (Or.inr h)⟩
    · rcases hw with rfl | rfl | ⟨k, rfl⟩
      · exact mem_iUnion.2 ⟨0, line_one_subset_stage 0 (Or.inl h)⟩
      · exact mem_iUnion.2 ⟨0, line_one_subset_stage 0 (Or.inr h)⟩
      · exact mem_iUnion.2 ⟨k, line_acc_subset_stage le_rfl h⟩
    · exact mem_iUnion.2 ⟨k + 1, bridge_subset_stage (Nat.lt_succ_self k) h⟩
    · exact mem_iUnion.2 ⟨0, fiveOd_subset_stage 0 h⟩
  · exact iUnion_subset stage_subset_Xset

theorem isClosed_stage (n : ℕ) : IsClosed (stage n) := by
  induction n with
  | zero =>
    rw [stage_zero]
    have h0 : IsClosed (fiveOd ∪ segI ∪ segI') :=
      ((isCompact_fiveOd.union isCompact_segI).union isCompact_segI').isClosed
    have hI : ∀ T : Set E4, fiveOd ∪ segI ∪ segI' ⊆ T → segI ∪ segI' ⊆ T := fun T hT ↦
      union_subset (fun _ h ↦ hT (Or.inl (Or.inr h))) (fun _ h ↦ hT (Or.inr h))
    have h1 := isClosed_union_line h0 (hI _ subset_rfl) 1
    have h2 := isClosed_union_line h1 (hI _ subset_union_left) (-1)
    exact isClosed_union_line h2 (hI _ (subset_union_left.trans subset_union_left)) 2
  | succ n ih =>
    rw [stage_succ]
    exact isClosed_union_line (ih.union (isCompact_bridge n).isClosed)
      ((segI_subset_stage n).trans subset_union_left) _

/-! ### Incidences used by the gluings -/

theorem armP_ptO (m : ℝ) : ArmP m ptO := by
  refine ⟨rfl, ⟨le_rfl, by norm_num [ptO]⟩, ?_, rfl⟩
  simp only [ptO, gA, neg_add_cancel, zero_le_one, inf_of_le_right, mul_zero]

theorem armH_ptO {e lo hi : ℝ} (hlo : lo ≤ 1) (hhi : 1 ≤ hi) : ArmH e lo hi ptO :=
  ⟨rfl, rfl, Or.inr ⟨rfl, hlo, hhi⟩⟩

theorem eq_ptO_of_armP_armP {m m' : ℝ} (hm : m ≠ m') {q : E4} (h : ArmP m q) (h' : ArmP m' q) :
    q = ptO := by
  obtain ⟨a, b, c, d⟩ := q
  obtain ⟨h1, -, h3, h4⟩ := h
  obtain ⟨-, -, h3', -⟩ := h'
  simp only at h1 h3 h4 h3'
  have hg : gA b = 0 := by
    have : (m - m') * gA b = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hm)
  have hb := gA_eq_zero hg
  simp only [ptO, h1, h3, hg, h4, mul_zero]
  rw [hb]

theorem eq_ptO_of_armP_armH {m e lo hi : ℝ} (hm : m ≠ 0) {q : E4} (h : ArmP m q)
    (h' : ArmH e lo hi q) : q = ptO := by
  obtain ⟨a, b, c, d⟩ := q
  obtain ⟨h1, -, h3, h4⟩ := h
  obtain ⟨h3', -, -⟩ := h'
  simp only at h1 h3 h4 h3'
  have hg : gA b = 0 := (mul_eq_zero.1 (h3.symm.trans h3')).resolve_left hm
  have hb := gA_eq_zero hg
  simp only [ptO, h1, hb, h3', h4]

theorem eq_ptO_of_armD_armB {q : E4} (h : ArmH 0 0 1 q) (h' : ArmH 2 1 2 q) : q = ptO := by
  obtain ⟨a, b, c, d⟩ := q
  obtain ⟨h3, h4, ⟨h1, -⟩ | ⟨h2, ha1, ha2⟩⟩ := h <;>
    obtain ⟨-, -, ⟨h1', -⟩ | ⟨-, ha1', -⟩⟩ := h' <;> simp only at * <;> try linarith
  have : a = 1 := le_antisymm ha2 ha1'
  simp only [ptO, this, h2, h3, h4]

theorem armA_inter_armC : armA ∩ armC = {ptO} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨?_, ?_⟩, ?_⟩
  · rw [armA_eq]; exact armP_ptO 1
  · rw [armC_eq]; exact armP_ptO (-1)
  · rintro q ⟨h, h'⟩
    rw [armA_eq] at h; rw [armC_eq] at h'
    exact eq_ptO_of_armP_armP (by norm_num) h h'

theorem armAC_inter_armQ : (armA ∪ armC) ∩ armQ = {ptO} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨Or.inl ?_, ?_⟩, ?_⟩
  · rw [armA_eq]; exact armP_ptO 1
  · rw [armQ_eq]; exact armP_ptO 2
  · rintro q ⟨h | h, h'⟩
    · rw [armA_eq] at h; rw [armQ_eq] at h'
      exact eq_ptO_of_armP_armP (by norm_num) h h'
    · rw [armC_eq] at h; rw [armQ_eq] at h'
      exact eq_ptO_of_armP_armP (by norm_num) h h'

theorem armACQ_inter_armD : (armA ∪ armC ∪ armQ) ∩ armD = {ptO} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨Or.inl (Or.inl ?_), ?_⟩, ?_⟩
  · rw [armA_eq]; exact armP_ptO 1
  · rw [armD_eq]; exact armH_ptO (by norm_num) le_rfl
  · rintro q ⟨(h | h) | h, h'⟩ <;> rw [armD_eq] at h'
    · rw [armA_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'
    · rw [armC_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'
    · rw [armQ_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'

theorem armACQD_inter_armB : (armA ∪ armC ∪ armQ ∪ armD) ∩ armB = {ptO} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨Or.inl (Or.inl (Or.inl ?_)), ?_⟩, ?_⟩
  · rw [armA_eq]; exact armP_ptO 1
  · rw [armB_eq]; exact armH_ptO le_rfl (by norm_num)
  · rintro q ⟨((h | h) | h) | h, h'⟩ <;> rw [armB_eq] at h'
    · rw [armA_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'
    · rw [armC_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'
    · rw [armQ_eq] at h; exact eq_ptO_of_armP_armH (by norm_num) h h'
    · rw [armD_eq] at h; exact eq_ptO_of_armD_armB h h'

theorem fiveOd_eq_arms : fiveOd = armA ∪ armC ∪ armQ ∪ armD ∪ armB := by
  ext q; simp only [fiveOd, mem_union]; tauto

theorem segI_inter : segI ∩ segI' = ∅ := by
  ext q; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro h h'; have := (of_mem_segI h).1; rw [(of_mem_segI' h').1] at this; norm_num at this

theorem fiveOd_inter_segI : fiveOd ∩ segI = {((0 : ℝ), (-1 : ℝ), (0 : ℝ), (0 : ℝ))} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨?_, ⟨-1, ⟨le_rfl, by norm_num⟩, rfl⟩⟩, ?_⟩
  · rw [fiveOd_eq_arms, armD_eq]
    exact Or.inl (Or.inr ⟨rfl, rfl, Or.inl ⟨rfl, by norm_num, le_rfl⟩⟩)
  · rintro q ⟨h, h'⟩
    obtain ⟨h1, hb, -⟩ := of_mem_segI h'
    have hb' : q.2.1 = -1 := le_antisymm (b_le_of_mem_fiveOd h) hb.1
    rcases eq_of_mem_fiveOd_b h hb' with rfl | rfl | rfl | rfl | rfl <;>
      first | rfl | norm_num at h1

theorem fiveOd_segI_inter_segI' :
    (fiveOd ∪ segI) ∩ segI' = {((2 : ℝ), (-1 : ℝ), (0 : ℝ), (0 : ℝ))} := by
  refine eq_singleton_iff_unique_mem.2
    ⟨⟨Or.inl ?_, ⟨-1, ⟨le_rfl, by norm_num⟩, rfl⟩⟩, ?_⟩
  · rw [fiveOd_eq_arms, armB_eq]
    exact Or.inr ⟨rfl, rfl, Or.inl ⟨rfl, by norm_num, le_rfl⟩⟩
  · rintro q ⟨h | h, h'⟩
    · obtain ⟨h1, hb, -⟩ := of_mem_segI' h'
      have hb' : q.2.1 = -1 := le_antisymm (b_le_of_mem_fiveOd h) hb.1
      rcases eq_of_mem_fiveOd_b h hb' with rfl | rfl | rfl | rfl | rfl <;>
      first | rfl | norm_num at h1
    · have := (of_mem_segI h).1; rw [(of_mem_segI' h').1] at this; norm_num at this

theorem not_mem_segI_of_mem_line {q : E4} {w : ℝ} (h : q ∈ line w) : q ∉ segI ∪ segI' := by
  have ha := fst_mem_Ioo_of_mem_line h
  rintro (h' | h')
  · rw [(of_mem_segI h').1] at ha; exact lt_irrefl _ ha.1
  · rw [(of_mem_segI' h').1] at ha; exact lt_irrefl _ ha.2

theorem not_mem_segI_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) : q ∉ segI ∪ segI' := by
  have ha := fst_of_mem_bridge h
  have h0 := alpha_mem_Ioo (sk k)
  rintro (h' | h')
  · rw [(of_mem_segI h').1] at ha; rw [← ha] at h0; exact lt_irrefl _ h0.1
  · rw [(of_mem_segI' h').1] at ha; rw [← ha] at h0; exact lt_irrefl _ h0.2

theorem not_mem_fiveOd_of_mem_bridge {q : E4} {k : ℕ} (h : q ∈ bridge k) : q ∉ fiveOd := by
  intro h'; have := b_le_of_mem_fiveOd h'; rw [b_of_mem_bridge h] at this; norm_num at this

/-- Gluing a page `w ∈ {1, -1, 2}` to a set meeting it only in the 5-od. -/
theorem inter_line_of_fiveOd {T : Set E4} {w : ℝ} (hw : w = 1 ∨ w = -1 ∨ w = 2)
    (hT : T ⊆ fiveOd ∪ segI ∪ segI' ∪ ⋃ v ∈ ({v | v ≠ w} : Set ℝ), line v)
    (hfT : fiveOd ⊆ T) : T ∩ line w = {pt 0 w} := by
  refine eq_singleton_iff_unique_mem.2 ⟨⟨hfT ?_, pt_mem_line 0 w⟩, ?_⟩
  · rw [fiveOd_eq_arms, pt_zero]
    rcases hw with rfl | rfl | rfl
    · rw [armA_eq]
      exact Or.inl (Or.inl (Or.inl (Or.inl ⟨rfl, by norm_num, by norm_num [gA], rfl⟩)))
    · rw [armC_eq]
      exact Or.inl (Or.inl (Or.inl (Or.inr ⟨rfl, by norm_num, by norm_num [gA], rfl⟩)))
    · rw [armQ_eq]; exact Or.inl (Or.inl (Or.inr ⟨rfl, by norm_num, by norm_num [gA], rfl⟩))
  · rintro q ⟨h, h'⟩
    rcases hT h with ((h | h) | h) | h
    · obtain ⟨s, rfl⟩ := h'
      obtain ⟨rfl, -⟩ := pt_mem_fiveOd h
      rfl
    · exact (not_mem_segI_of_mem_line h' (Or.inl h)).elim
    · exact (not_mem_segI_of_mem_line h' (Or.inr h)).elim
    · obtain ⟨v, hv, h⟩ := mem_iUnion₂.1 h
      exact (Set.disjoint_left.1 (line_disjoint hv) h h').elim

theorem pt_sk_mem_bridge (k : ℕ) : pt (sk k) (acc k) ∈ bridge k ∧
    pt (sk k) (acc (k + 1)) ∈ bridge k := by
  have h0 : bridgePt k 0 ∈ bridge k := ⟨0, ⟨le_rfl, Real.pi_pos.le⟩, rfl⟩
  have hπ : bridgePt k π ∈ bridge k := ⟨π, ⟨Real.pi_pos.le, le_rfl⟩, rfl⟩
  rw [bridgePt_zero] at h0; rw [bridgePt_pi] at hπ
  rcases wPlus_wMinus k with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [h1] at h0; rw [h2] at hπ; exact ⟨h0, hπ⟩
  · rw [h1] at h0; rw [h2] at hπ; exact ⟨hπ, h0⟩

theorem mem_bridge_line {q : E4} {k : ℕ} {w : ℝ} (h : q ∈ bridge k) (hl : q ∈ line w) :
    q = pt (sk k) w ∧ (w = acc k ∨ w = acc (k + 1)) := by
  obtain ⟨h1, h2⟩ := bridge_inter_line h hl
  refine ⟨h1, ?_⟩
  rcases wPlus_wMinus k with ⟨h3, h4⟩ | ⟨h3, h4⟩ <;> rw [h3, h4] at h2 <;> tauto

theorem mem_stage {q : E4} {n : ℕ} : q ∈ stage n ↔ q ∈ fiveOd ∨ q ∈ segI ∨ q ∈ segI' ∨
    q ∈ line 1 ∨ q ∈ line (-1) ∨ (∃ k ≤ n, q ∈ line (acc k)) ∨ (∃ k < n, q ∈ bridge k) := by
  simp only [stage, mem_union, mem_iUnion, exists_prop, or_assoc]

theorem stage_inter_bridge (n : ℕ) : stage n ∩ bridge n = {pt (sk n) (acc n)} := by
  refine eq_singleton_iff_unique_mem.2
    ⟨⟨line_acc_subset_stage le_rfl (pt_mem_line _ _), (pt_sk_mem_bridge n).1⟩, ?_⟩
  rintro q ⟨h, h'⟩
  rcases mem_stage.1 h with h | h | h | h | h | ⟨k, hk, h⟩ | ⟨k, hk, h⟩
  · exact (not_mem_fiveOd_of_mem_bridge h' h).elim
  · exact (not_mem_segI_of_mem_bridge h' (Or.inl h)).elim
  · exact (not_mem_segI_of_mem_bridge h' (Or.inr h)).elim
  · obtain ⟨-, h2 | h2⟩ := mem_bridge_line h' h
    · exact (acc_ne_one n h2.symm).elim
    · exact (acc_ne_one _ h2.symm).elim
  · obtain ⟨-, h2 | h2⟩ := mem_bridge_line h' h
    · exact (acc_ne_neg_one n h2.symm).elim
    · exact (acc_ne_neg_one _ h2.symm).elim
  · obtain ⟨h1, h2 | h2⟩ := mem_bridge_line h' h
    · rw [h1, h2]
    · have := acc_injective h2; omega
  · exact (Set.disjoint_left.1 (bridge_disjoint (show n ≠ k by omega)) h' h).elim

theorem not_mem_line_acc_succ {q : E4} {n : ℕ} (h : q ∈ stage n) (h' : q ∈ line (acc (n + 1))) :
    False := by
  rcases mem_stage.1 h with h | h | h | h | h | ⟨k, hk, h⟩ | ⟨k, hk, h⟩
  · obtain ⟨s, rfl⟩ := h'
    obtain ⟨-, hw | hw | hw⟩ := pt_mem_fiveOd h
    · exact acc_ne_one _ hw
    · exact acc_ne_neg_one _ hw
    · rw [← acc_zero] at hw; have := acc_injective hw; omega
  · exact not_mem_segI_of_mem_line h' (Or.inl h)
  · exact not_mem_segI_of_mem_line h' (Or.inr h)
  · exact Set.disjoint_left.1 (line_disjoint (acc_ne_one (n + 1))) h' h
  · exact Set.disjoint_left.1 (line_disjoint (acc_ne_neg_one (n + 1))) h' h
  · exact Set.disjoint_left.1 (line_disjoint (fun e ↦ by have := acc_injective e; omega)) h' h
  · obtain ⟨-, h2 | h2⟩ := mem_bridge_line h h'
    · have := acc_injective h2; omega
    · have := acc_injective h2; omega

theorem stage_bridge_inter_line (n : ℕ) :
    (stage n ∪ bridge n) ∩ line (acc (n + 1)) = {pt (sk n) (acc (n + 1))} := by
  refine eq_singleton_iff_unique_mem.2
    ⟨⟨Or.inr (pt_sk_mem_bridge n).2, pt_mem_line _ _⟩, ?_⟩
  rintro q ⟨h | h, h'⟩
  · exact (not_mem_line_acc_succ h h').elim
  · obtain ⟨h1, h2 | h2⟩ := mem_bridge_line h h'
    · have := acc_injective h2; omega
    · exact h1

/-! ### Coordinates injective on the pieces -/

theorem injOn_fst_line (w : ℝ) : InjOn Prod.fst (line w) := by
  rintro _ ⟨s, rfl⟩ _ ⟨s', rfl⟩ h
  rw [alpha_injective h]

theorem injOn_b_segI : InjOn (fun q : E4 ↦ q.2.1) segI := by
  rintro _ ⟨b, -, rfl⟩ _ ⟨b', -, rfl⟩ h
  simp only at h; rw [h]

theorem injOn_b_segI' : InjOn (fun q : E4 ↦ q.2.1) segI' := by
  rintro _ ⟨b, -, rfl⟩ _ ⟨b', -, rfl⟩ h
  simp only at h; rw [h]

theorem injOn_b_arm (m : ℝ) : InjOn (fun q : E4 ↦ q.2.1) {q | ArmP m q} := by
  rintro ⟨a, b, c, d⟩ ⟨h1, -, h3, h4⟩ ⟨a', b', c', d'⟩ ⟨h1', -, h3', h4'⟩ h
  simp only at h h1 h3 h4 h1' h3' h4'
  subst h
  rw [h1, h3, h4, h1', h3', h4']

theorem injOn_armD : InjOn (fun q : E4 ↦ q.1 - q.2.1) {q | ArmH 0 0 1 q} := by
  rintro ⟨a, b, c, d⟩ ⟨h3, h4, ⟨h1, hb1, hb2⟩ | ⟨h2, ha1, ha2⟩⟩ ⟨a', b', c', d'⟩
    ⟨h3', h4', ⟨h1', hb1', hb2'⟩ | ⟨h2', ha1', ha2'⟩⟩ h <;>
    simp only at * <;> subst h3 h4 h3' h4'
  · have : b = b' := by linarith
    rw [h1, h1', this]
  · have hb : b = -3 := by linarith
    have ha : a' = 0 := by linarith
    rw [h1, hb, h2', ha]
  · have hb : b' = -3 := by linarith
    have ha : a = 0 := by linarith
    rw [h1', hb, h2, ha]
  · have : a = a' := by linarith
    rw [h2, h2', this]

theorem injOn_armB : InjOn (fun q : E4 ↦ -q.1 - q.2.1) {q | ArmH 2 1 2 q} := by
  rintro ⟨a, b, c, d⟩ ⟨h3, h4, ⟨h1, hb1, hb2⟩ | ⟨h2, ha1, ha2⟩⟩ ⟨a', b', c', d'⟩
    ⟨h3', h4', ⟨h1', hb1', hb2'⟩ | ⟨h2', ha1', ha2'⟩⟩ h <;>
    simp only at * <;> subst h3 h4 h3' h4'
  · have : b = b' := by linarith
    rw [h1, h1', this]
  · have hb : b = -3 := by linarith
    have ha : a' = 2 := by linarith
    rw [h1, hb, h2', ha]
  · have hb : b' = -3 := by linarith
    have ha : a = 2 := by linarith
    rw [h1', hb, h2, ha]
  · have : a = a' := by linarith
    rw [h2, h2', this]

end Uac

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_007

-- Source: SobolewskiContinuum/FpfBridges.lean
section _Consolidated_008

/-!
# A fixed-point-free self-map of the Sobolewski continuum: the bridges

Second part of the construction of a continuous self-map without fixed points of the concrete
model `Xset ⊆ ℝ⁴` of the continuum of M. Sobolewski (*A weakly chainable uniquely arcwise
connected continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86). The
bridges of the model replace the identifications of the paper (a departure from the paper; the
model and these formulas are the agents' own).

The self-map sends the point of angle `θ` of the bridge `k` to the point of angle `π - θ` of the
bridge `k + 1`. The even bridges are parametrised by `Be x θ` and the odd ones by `Bo x θ`, with
`x = 1/(m + 1)` for the bridges `2m` and `2m + 1`; at `x = 0` they degenerate to the top ends
of the limit segments. On each family the self-map is given by an explicit formula (`GBe`,
`GBo`) whose composite with the parametrisation is continuous; we show continuity on each
family, agreement with the page map `G1` at the common points, that the images lie in the
continuum, and that there is no fixed point.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf

/-! ### Values of the bridge data -/

private theorem sk_even (m : ℕ) : sk (2 * m) = 2 * (m : ℝ) + 1 := by
  simp only [sk, even_two, Even.mul_right, ↓reduceIte, Nat.mul_div_cancel_left m two_pos]

private theorem sk_odd (m : ℕ) : sk (2 * m + 1) = -(2 * (m : ℝ) + 3) := by
  have h : (2 * m + 1) / 2 = m := by omega
  simp only [sk, Nat.not_even_bit1, ↓reduceIte, h, neg_add_rev]

private theorem wPlus_even (m : ℕ) : wPlus (2 * m) = acc (2 * m) := by simp only [wPlus, even_two,
    Even.mul_right, ↓reduceIte]

private theorem wMinus_even (m : ℕ) : wMinus (2 * m) = acc (2 * m + 1) := by simp only [wMinus,
    even_two, Even.mul_right, ↓reduceIte]

private theorem wPlus_odd (m : ℕ) : wPlus (2 * m + 1) = acc (2 * m + 2) := by
  simp only [wPlus, Nat.not_even_bit1, ↓reduceIte]

private theorem wMinus_odd (m : ℕ) : wMinus (2 * m + 1) = acc (2 * m + 1) := by
  simp only [wMinus, Nat.not_even_bit1, ↓reduceIte]

private theorem fS_of_nonpos {s : ℝ} (hs : s ≤ 0) : fS s = s := by simp only [fS, hs, ↓reduceIte]

private theorem fS_of_one_le {s : ℝ} (hs : 1 ≤ s) : fS s = s + 2 := by
  rcases eq_or_lt_of_le hs with rfl | hs
  · norm_num [fS]
  · simp only [fS, show ¬s ≤ 0 by intro h; linarith, ↓reduceIte, show ¬s ≤ 1 by intro h; linarith]

private theorem fS_sk (k : ℕ) : -fS (sk k) = sk (k + 1) := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · rw [sk_even, sk_odd, fS_of_one_le (by have := m.cast_nonneg (α := ℝ); linarith)]; ring
  · rw [sk_odd, show 2 * m + 1 + 1 = 2 * (m + 1) by ring, sk_even,
      fS_of_nonpos (by have := m.cast_nonneg (α := ℝ); linarith)]
    push_cast; ring

private theorem sh_wPlus (k : ℕ) : sh (wPlus k) = wMinus (k + 1) := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · rw [wPlus_even, sh_acc, wMinus_odd]
  · rw [wPlus_odd, sh_acc, show 2 * m + 1 + 1 = 2 * (m + 1) by ring, wMinus_even]

private theorem sh_wMinus (k : ℕ) : sh (wMinus k) = wPlus (k + 1) := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · rw [wMinus_even, sh_acc, wPlus_odd]
  · rw [wMinus_odd, sh_acc, show 2 * m + 1 + 1 = 2 * (m + 1) by ring, wPlus_even]

/-- The end `θ = 0` of the bridge `k` is on the page `wPlus k`. -/
theorem bridgePt_zero (k : ℕ) : bridgePt k 0 = pt (sk k) (wPlus k) := by
  simp only [bridgePt, pt, Real.cos_zero, Real.sin_zero, Prod.mk.injEq, true_and]
  exact ⟨by ring, by ring⟩

/-- The end `θ = π` of the bridge `k` is on the page `wMinus k`. -/
theorem bridgePt_pi (k : ℕ) : bridgePt k π = pt (sk k) (wMinus k) := by
  simp only [bridgePt, pt, Real.cos_pi, Real.sin_pi, Prod.mk.injEq, true_and]
  exact ⟨by ring, by ring⟩

private theorem G1_bridgePt_zero (k : ℕ) : G1 (bridgePt k 0) = bridgePt (k + 1) π := by
  rw [bridgePt_zero, G1_pt, fS_sk, sh_wPlus, bridgePt_pi]

private theorem G1_bridgePt_pi (k : ℕ) : G1 (bridgePt k π) = bridgePt (k + 1) 0 := by
  rw [bridgePt_pi, G1_pt, fS_sk, sh_wMinus, bridgePt_zero]

private theorem cos_pi_mul_odd (m : ℕ) : Real.cos (π * (2 * (m : ℝ) + 1)) = -1 := by
  rw [show π * (2 * (m : ℝ) + 1) = π + (m : ℕ) * (2 * π) by ring, Real.cos_add_nat_mul_two_pi,
    Real.cos_pi]

/-! ### Parametrisations of the two families of bridges -/

/-- The factor `1 / (1 + |x|)`. -/
noncomputable def inv1 (x : ℝ) : ℝ := 1 / (1 + |x|)

private theorem continuous_inv1 : Continuous inv1 :=
  continuous_const.div (continuous_const.add continuous_abs) fun x ↦ by positivity

private theorem inv1_of_nonneg {x : ℝ} (hx : 0 ≤ x) : inv1 x = 1 / (1 + x) := by
  rw [inv1, abs_of_nonneg hx]

/-- The even bridges: `Be (1/(m+1)) θ = bridgePt (2m) θ`. -/
noncomputable def Be (x θ : ℝ) : E4 :=
  (2 - x / 2, 1, psi (2 - x / 2) * ((1 + x) * Real.cos θ),
    psi (2 - x / 2) * ((1 + x) * Real.sin θ))

/-- First coordinate of the odd bridges. -/
noncomputable def aO (x : ℝ) : ℝ := x * inv1 x / 2

/-- Positive page index of the odd bridges. -/
noncomputable def pO (x : ℝ) : ℝ := 1 + x * inv1 x

/-- Negative page index of the odd bridges. -/
def qO (x : ℝ) : ℝ := -1 - x

/-- The odd bridges: `Bo (1/(m+1)) θ = bridgePt (2m+1) θ`. -/
noncomputable def Bo (x θ : ℝ) : E4 :=
  (aO x, 1, psi (aO x) * ((pO x + qO x) / 2 + (pO x - qO x) / 2 * Real.cos θ),
    psi (aO x) * ((pO x - qO x) / 2 * Real.sin θ))

private theorem continuous_Be : Continuous fun p : ℝ × ℝ ↦ Be p.1 p.2 := by
  unfold Be psi; fun_prop

private theorem continuous_Bo : Continuous fun p : ℝ × ℝ ↦ Bo p.1 p.2 := by
  have := continuous_inv1
  unfold Bo aO pO qO psi; fun_prop

private theorem Be_eq (m : ℕ) (θ : ℝ) : Be (1 / ((m : ℝ) + 1)) θ = bridgePt (2 * m) θ := by
  have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have ha : alpha (sk (2 * m)) = 2 - 1 / ((m : ℝ) + 1) / 2 := by
    rw [sk_even, alpha_of_nonneg (by positivity)]
    field_simp; ring
  have hc : -Real.cos (π * sk (2 * m)) = 1 := by rw [sk_even, cos_pi_mul_odd]; ring
  simp only [bridgePt, Be, ha, hc, wPlus_even, wMinus_even, acc_even, acc_odd, Prod.mk.injEq]
  refine ⟨trivial, trivial, by ring, by ring⟩

private theorem Bo_eq (m : ℕ) (θ : ℝ) : Bo (1 / ((m : ℝ) + 1)) θ = bridgePt (2 * m + 1) θ := by
  have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hx : (0 : ℝ) ≤ 1 / ((m : ℝ) + 1) := by positivity
  have ha : aO (1 / ((m : ℝ) + 1)) = alpha (sk (2 * m + 1)) := by
    have h0 := m.cast_nonneg (α := ℝ)
    rw [sk_odd, alpha_of_nonpos (by linarith), aO, inv1_of_nonneg hx]
    have : ((m : ℝ) + 2) ≠ 0 := by positivity
    have e1 : 1 + 1 / ((m : ℝ) + 1) = ((m : ℝ) + 2) / ((m : ℝ) + 1) := by field_simp; ring
    rw [e1, show 1 - -(2 * (m : ℝ) + 3) = 2 * ((m : ℝ) + 2) by ring]
    field_simp
  have hp : pO (1 / ((m : ℝ) + 1)) = acc (2 * m + 2) := by
    rw [acc_succ_even, pO, inv1_of_nonneg hx]
    field_simp
  have hq : qO (1 / ((m : ℝ) + 1)) = acc (2 * m + 1) := by rw [acc_odd, qO]
  have hc : -Real.cos (π * sk (2 * m + 1)) = 1 := by
    rw [sk_odd, mul_neg, Real.cos_neg,
      show π * (2 * (m : ℝ) + 3) = π * (2 * ((m + 1 : ℕ) : ℝ) + 1) by push_cast; ring,
      cos_pi_mul_odd]
    ring
  simp only [Bo, bridgePt, ha, hp, hq, hc, wPlus_odd, wMinus_odd]

/-! ### The self-map on the bridges -/

/-- The set `{0} ∪ {1/(n+1)}` of parameters of the bridges. -/
noncomputable def Xs : Set ℝ := insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1))

/-- The parameter domain of a family of bridges. -/
noncomputable def Dom : Set (ℝ × ℝ) := Xs ×ˢ Icc 0 π

private theorem isCompact_Dom : IsCompact Dom := isCompact_invSucc.prod isCompact_Icc

private theorem mem_Xs_cases {x : ℝ} (hx : x ∈ Xs) : x = 0 ∨ ∃ m : ℕ, x = 1 / ((m : ℝ) + 1) := by
  rcases hx with rfl | ⟨m, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨m, rfl⟩

private theorem mem_Xs_bounds {x : ℝ} (hx : x ∈ Xs) : 0 ≤ x ∧ x ≤ 1 := by
  rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
  · norm_num
  · refine ⟨by positivity, ?_⟩
    rw [div_le_one (by positivity)]
    have := m.cast_nonneg (α := ℝ); linarith

/-- The even bridges, as a compact subset of `ℝ⁴`. -/
noncomputable def pieceBe : Set E4 := (fun p : ℝ × ℝ ↦ Be p.1 p.2) '' Dom

/-- The odd bridges, as a compact subset of `ℝ⁴`. -/
noncomputable def pieceBo : Set E4 := (fun p : ℝ × ℝ ↦ Bo p.1 p.2) '' Dom

/-- The even bridges form a closed subset of `ℝ⁴`. -/
theorem isClosed_pieceBe : IsClosed pieceBe := (isCompact_Dom.image continuous_Be).isClosed

/-- The odd bridges form a closed subset of `ℝ⁴`. -/
theorem isClosed_pieceBo : IsClosed pieceBo := (isCompact_Dom.image continuous_Bo).isClosed

/-- The self-map on the even bridges. -/
noncomputable def GBe (y : E4) : E4 :=
  Bo (4 - 2 * y.1) (π - Real.arccos (y.2.2.1 / (psi y.1 * (1 + (4 - 2 * y.1)))))

/-- The parameter of an odd bridge from its first coordinate. -/
noncomputable def xO (a : ℝ) : ℝ := 2 * a / (1 - 2 * a)

/-- The self-map on the odd bridges. -/
noncomputable def GBo (y : E4) : E4 :=
  Be (xO y.1 * inv1 (xO y.1))
    (π - Real.arccos ((y.2.2.1 / psi y.1 - (pO (xO y.1) + qO (xO y.1)) / 2) /
      ((pO (xO y.1) - qO (xO y.1)) / 2)))

private theorem Bo_zero (θ θ' : ℝ) : Bo 0 θ = Bo 0 θ' := by simp only [Bo, aO, zero_mul, zero_div,
    psi, sub_zero]

private theorem Be_zero (θ : ℝ) : Be 0 θ = ((2 : ℝ), (1 : ℝ), (0 : ℝ), (0 : ℝ)) := by
  simp only [Be, zero_div, sub_zero, psi, sub_self, mul_zero, add_zero, one_mul, zero_mul]

private theorem Bo_zero' (θ : ℝ) : Bo 0 θ = ((0 : ℝ), (1 : ℝ), (0 : ℝ), (0 : ℝ)) := by
  simp only [Bo, aO, zero_mul, zero_div, psi, sub_zero]

private theorem GBe_Be {x θ : ℝ} (hx : x ∈ Xs) (hθ : θ ∈ Icc 0 π) :
    GBe (Be x θ) = Bo x (π - θ) := by
  have hx1 : 4 - 2 * (2 - x / 2) = x := by ring
  simp only [GBe, Be, hx1]
  rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
  · exact Bo_zero _ _
  obtain ⟨h0, h1⟩ := mem_Xs_bounds hx
  have hpos : 0 < 1 / ((m : ℝ) + 1) := by positivity
  have hψ : psi (2 - 1 / ((m : ℝ) + 1) / 2) * (1 + 1 / ((m : ℝ) + 1)) ≠ 0 :=
    (mul_pos (psi_pos ⟨by linarith, by linarith⟩) (by linarith)).ne'
  rw [← mul_assoc, mul_div_cancel_left₀ _ hψ, Real.arccos_cos hθ.1 hθ.2]

private theorem xO_aO {x : ℝ} (hx : 0 ≤ x) : xO (aO x) = x := by
  rw [xO, aO, inv1_of_nonneg hx]
  have : 1 + x ≠ 0 := by linarith
  field_simp
  ring

private theorem aO_bounds {x : ℝ} (hx : 0 < x) : 0 < aO x ∧ aO x < 1 / 2 := by
  rw [aO, inv1_of_nonneg hx.le]
  constructor
  · positivity
  · rw [mul_one_div, div_div, div_lt_div_iff₀ (by positivity) (by norm_num)]; linarith

private theorem GBo_Bo {x θ : ℝ} (hx : x ∈ Xs) (hθ : θ ∈ Icc 0 π) :
    GBo (Bo x θ) = Be (x * inv1 x) (π - θ) := by
  obtain ⟨h0, -⟩ := mem_Xs_bounds hx
  simp only [GBo, Bo, xO_aO h0]
  rcases eq_or_lt_of_le h0 with rfl | hpos
  · simp only [Be, inv1, abs_zero, add_zero, ne_eq, one_ne_zero, not_false_eq_true, div_self,
      mul_one, zero_div, sub_zero, psi, sub_self, mul_zero, cos_pi_sub, mul_neg, one_mul, zero_mul,
      neg_zero, sin_pi_sub]
  have hψ : psi (aO x) ≠ 0 := (psi_pos ⟨(aO_bounds hpos).1, by linarith [(aO_bounds hpos).2]⟩).ne'
  have hd : (pO x - qO x) / 2 ≠ 0 := by
    rw [pO, qO, inv1_of_nonneg h0]
    have : 0 ≤ x * (1 / (1 + x)) := by positivity
    intro h; linarith
  rw [mul_div_cancel_left₀ _ hψ, add_sub_cancel_left, mul_div_cancel_left₀ _ hd,
    Real.arccos_cos hθ.1 hθ.2]

/-- The self-map is continuous on the even bridges. -/
theorem continuousOn_GBe : ContinuousOn GBe pieceBe := by
  refine continuousOn_image_of_isCompact isCompact_Dom isCompact_Dom.isClosed continuous_Be
    (H := fun p ↦ Bo p.1 (π - p.2)) ?_ ?_
  · exact (continuous_Bo.comp (continuous_fst.prodMk (continuous_const.sub continuous_snd)))
      |>.continuousOn
  · rintro ⟨x, θ⟩ ⟨hx, hθ⟩
    exact GBe_Be hx hθ

/-- The self-map is continuous on the odd bridges. -/
theorem continuousOn_GBo : ContinuousOn GBo pieceBo := by
  refine continuousOn_image_of_isCompact isCompact_Dom isCompact_Dom.isClosed continuous_Bo
    (H := fun p ↦ Be (p.1 * inv1 p.1) (π - p.2)) ?_ ?_
  · exact (continuous_Be.comp ((continuous_fst.mul (continuous_inv1.comp continuous_fst)).prodMk
      (continuous_const.sub continuous_snd))).continuousOn
  · rintro ⟨x, θ⟩ ⟨hx, hθ⟩
    exact GBo_Bo hx hθ

private theorem pi_sub_mem {θ : ℝ} (hθ : θ ∈ Icc 0 π) : π - θ ∈ Icc 0 π :=
  ⟨by linarith [hθ.2], by linarith [hθ.1]⟩

private theorem segI_top : ((0 : ℝ), (1 : ℝ), (0 : ℝ), (0 : ℝ)) ∈ segI := ⟨1, by norm_num, rfl⟩

private theorem segI'_top : ((2 : ℝ), (1 : ℝ), (0 : ℝ), (0 : ℝ)) ∈ segI' := ⟨1, by norm_num, rfl⟩

private theorem inv_succ_mul_inv1 (m : ℕ) :
    1 / ((m : ℝ) + 1) * inv1 (1 / ((m : ℝ) + 1)) = 1 / (((m + 1 : ℕ) : ℝ) + 1) := by
  rw [inv1_of_nonneg (by positivity)]
  have : (m : ℝ) + 1 ≠ 0 := by positivity
  push_cast
  field_simp

/-- The self-map on the even bridges: images in the continuum, no fixed point. -/
theorem GBe_mem_ne {y : E4} (hy : y ∈ pieceBe) : GBe y ∈ Xset ∧ GBe y ≠ y := by
  obtain ⟨⟨x, θ⟩, ⟨hx, hθ⟩, rfl⟩ := hy
  simp only
  rw [GBe_Be hx hθ]
  refine ⟨?_, fun h ↦ ?_⟩
  · rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
    · rw [Bo_zero']; exact mem_Xset_of_segI segI_top
    · rw [Bo_eq]; exact mem_Xset_of_bridge ⟨_, pi_sub_mem hθ, rfl⟩
  · have h1 := congrArg Prod.fst h
    simp only [Bo, Be] at h1
    obtain ⟨h0, hle⟩ := mem_Xs_bounds hx
    rcases eq_or_lt_of_le h0 with rfl | hpos
    · simp only [aO, zero_mul, zero_div, sub_zero, OfNat.zero_ne_ofNat] at h1
    · linarith [(aO_bounds hpos).2]

/-- The self-map on the odd bridges: images in the continuum, no fixed point. -/
theorem GBo_mem_ne {y : E4} (hy : y ∈ pieceBo) : GBo y ∈ Xset ∧ GBo y ≠ y := by
  obtain ⟨⟨x, θ⟩, ⟨hx, hθ⟩, rfl⟩ := hy
  simp only
  rw [GBo_Bo hx hθ]
  refine ⟨?_, fun h ↦ ?_⟩
  · rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
    · rw [zero_mul, Be_zero]; exact mem_Xset_of_segI' segI'_top
    · rw [inv_succ_mul_inv1, Be_eq]; exact mem_Xset_of_bridge ⟨_, pi_sub_mem hθ, rfl⟩
  · have h1 := congrArg Prod.fst h
    simp only [Bo, Be] at h1
    obtain ⟨h0, hle⟩ := mem_Xs_bounds hx
    have : x * inv1 x ≤ 1 := by
      rw [inv1_of_nonneg h0, mul_one_div, div_le_one (by linarith)]; linarith
    rcases eq_or_lt_of_le h0 with rfl | hpos
    · simp only [zero_mul, zero_div, sub_zero, aO, OfNat.ofNat_ne_zero] at h1
    · linarith [(aO_bounds hpos).2]

/-- On the points shared by an even bridge and a page, `GBe` agrees with `G1`. -/
theorem GBe_eq_G1 {y : E4} (hy : y ∈ pieceBe) (hF : y ∈ pieceF) : GBe y = G1 y := by
  obtain ⟨⟨x, θ⟩, ⟨hx, hθ⟩, rfl⟩ := hy
  simp only at hF ⊢
  rw [GBe_Be hx hθ]
  rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
  · rw [Bo_zero', Be_zero, G1_right]
  rw [Be_eq] at hF ⊢
  have hd : (bridgePt (2 * m) θ).2.2.2 = 0 := by
    obtain ⟨z, -, hz⟩ := hF
    rw [← hz]; rfl
  rcases (show θ = 0 ∨ θ = π ∨ (0 < θ ∧ θ < π) by
      rcases eq_or_lt_of_le hθ.1 with h | h
      · exact Or.inl h.symm
      rcases eq_or_lt_of_le hθ.2 with h' | h'
      · exact Or.inr (Or.inl h')
      · exact Or.inr (Or.inr ⟨h, h'⟩)) with rfl | rfl | ⟨h1, h2⟩
  · rw [sub_zero, Bo_eq, G1_bridgePt_zero]
  · rw [sub_self, Bo_eq, G1_bridgePt_pi]
  · exfalso
    simp only [bridgePt] at hd
    rw [wPlus_even, wMinus_even, acc_even, acc_odd] at hd
    have hψ := psi_alpha_pos (sk (2 * m))
    have hs := Real.sin_pos_of_pos_of_lt_pi h1 h2
    have : 0 < 1 / ((m : ℝ) + 1) := by positivity
    have : 0 < (1 + 1 / ((m : ℝ) + 1) - (-1 - 1 / ((m : ℝ) + 1))) / 2 * Real.sin θ := by
      apply mul_pos _ hs; linarith
    exact (mul_pos hψ this).ne' hd

/-- On the points shared by an odd bridge and a page, `GBo` agrees with `G1`. -/
theorem GBo_eq_G1 {y : E4} (hy : y ∈ pieceBo) (hF : y ∈ pieceF) : GBo y = G1 y := by
  obtain ⟨⟨x, θ⟩, ⟨hx, hθ⟩, rfl⟩ := hy
  simp only at hF ⊢
  rw [GBo_Bo hx hθ]
  rcases mem_Xs_cases hx with rfl | ⟨m, rfl⟩
  · rw [zero_mul, Bo_zero', Be_zero, G1_left]
  rw [Bo_eq] at hF ⊢
  rw [inv_succ_mul_inv1]
  have hd : (bridgePt (2 * m + 1) θ).2.2.2 = 0 := by
    obtain ⟨z, -, hz⟩ := hF
    rw [← hz]; rfl
  rcases (show θ = 0 ∨ θ = π ∨ (0 < θ ∧ θ < π) by
      rcases eq_or_lt_of_le hθ.1 with h | h
      · exact Or.inl h.symm
      rcases eq_or_lt_of_le hθ.2 with h' | h'
      · exact Or.inr (Or.inl h')
      · exact Or.inr (Or.inr ⟨h, h'⟩)) with rfl | rfl | ⟨h1, h2⟩
  · rw [sub_zero, Be_eq, G1_bridgePt_zero, show 2 * (m + 1) = 2 * m + 1 + 1 by ring]
  · rw [sub_self, Be_eq, G1_bridgePt_pi, show 2 * (m + 1) = 2 * m + 1 + 1 by ring]
  · exfalso
    simp only [bridgePt] at hd
    rw [wPlus_odd, wMinus_odd, acc_succ_even, acc_odd] at hd
    have hψ := psi_alpha_pos (sk (2 * m + 1))
    have hs := Real.sin_pos_of_pos_of_lt_pi h1 h2
    have : 0 < 1 / ((m : ℝ) + 1 + 1) := by positivity
    have : 0 < 1 / ((m : ℝ) + 1) := by positivity
    have : 0 < (1 + 1 / ((m : ℝ) + 1 + 1) - (-1 - 1 / ((m : ℝ) + 1))) / 2 * Real.sin θ := by
      apply mul_pos _ hs; linarith
    exact (mul_pos hψ this).ne' hd

/-- Every bridge is covered by the two families. -/
theorem bridge_subset (k : ℕ) : bridge k ⊆ pieceBe ∪ pieceBo := by
  rintro _ ⟨θ, hθ, rfl⟩
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · exact Or.inl ⟨(1 / ((m : ℝ) + 1), θ), ⟨Or.inr ⟨m, rfl⟩, hθ⟩, Be_eq m θ⟩
  · exact Or.inr ⟨(1 / ((m : ℝ) + 1), θ), ⟨Or.inr ⟨m, rfl⟩, hθ⟩, Bo_eq m θ⟩

/-- The height of a bridge point is `1`. -/
theorem pieceBe_snd {y : E4} (hy : y ∈ pieceBe) : y.2.1 = 1 := by
  obtain ⟨_, -, rfl⟩ := hy; rfl

/-- The height of a bridge point is `1`. -/
theorem pieceBo_snd {y : E4} (hy : y ∈ pieceBo) : y.2.1 = 1 := by
  obtain ⟨_, -, rfl⟩ := hy; rfl

/-- The even and the odd bridges are disjoint. -/
theorem pieceBe_pieceBo {y : E4} (h1 : y ∈ pieceBe) (h2 : y ∈ pieceBo) : False := by
  obtain ⟨⟨x, θ⟩, ⟨hx, -⟩, rfl⟩ := h1
  obtain ⟨⟨x', θ'⟩, ⟨hx', -⟩, h⟩ := h2
  have h1 := congrArg Prod.fst h
  simp only [Bo, Be] at h1
  obtain ⟨-, hle⟩ := mem_Xs_bounds hx
  obtain ⟨h0', -⟩ := mem_Xs_bounds hx'
  rcases eq_or_lt_of_le h0' with rfl | hpos
  · simp only [aO, zero_mul, zero_div] at h1; linarith
  · linarith [(aO_bounds hpos).2]

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf

end
end _Consolidated_008

-- Source: SobolewskiContinuum/SurjPhi.lean
section _Consolidated_009

/-!
# A weakly chainable uniquely arcwise connected continuum: the parameter space maps onto `X`

We define a map `Phi : (ℝ × ℝ) × ℝ → ℝ⁴`, continuous on the parameter space `Kset = Sset × W`,
with `Phi '' Kset = Xset` and `Phi = Fmap` on the limit segments `a ∈ {0, 2}`. This is the map
from Sobolewski's booklet onto the continuum (M. Sobolewski, *A weakly chainable uniquely
arcwise connected continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86,
read in full), adapted to the agents' own concrete model with bridges: on the page `w` the
map is the page parametrisation `pt s w`, except in small windows. On the page `acc k` the
window of half-width `eta k = 1 / (8 (k + 1))` around `sk k` is reparametrised to stall at
`sk k` while it runs out along the bridge `k` and back; on the page `acc 0 = 2` a second window
around `s = 0` stalls at `Q` while it runs over the whole 5-od. The pages `±1` are unchanged.

`Phi` is written as `Fmap` plus a correction; the correction on the page `acc k` (`k ≥ 1`) has
sup norm at most `8 / (k + 1)`, which gives continuity at the pages `±1`; the other pages are
isolated in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj

/-! ### The bridge windows -/

/-- The half-width of the window on the page `acc k`. -/
noncomputable def eta (k : ℕ) : ℝ := 1 / (8 * ((k : ℝ) + 1))

/-- The windows have positive width. -/
theorem eta_pos (k : ℕ) : 0 < eta k := by unfold eta; positivity

/-- The windows have half-width at most `1/8`. -/
theorem eta_le (k : ℕ) : eta k ≤ 1 / 8 := by
  unfold eta
  exact one_div_le_one_div_of_le (by norm_num) (by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)])

/-- The general point of the `(c, d)`-half-circles of the bridge `k`, over the parameter `t`. -/
noncomputable def gp (k : ℕ) (t θ : ℝ) : E4 :=
  (alpha t, -Real.cos (π * t),
    psi (alpha t) * ((wPlus k + wMinus k) / 2 + (wPlus k - wMinus k) / 2 * Real.cos θ),
    psi (alpha t) * ((wPlus k - wMinus k) / 2 * Real.sin θ))

/-- The bridge-type points depend continuously on the parameter and the angle. -/
theorem continuous_gp (k : ℕ) : Continuous fun p : ℝ × ℝ ↦ gp k p.1 p.2 := by
  unfold gp psi
  have := continuous_alpha
  fun_prop

/-- The angle on the bridge `k` corresponding to the tent height `β`, measured from the end on
the page `acc k`. -/
noncomputable def thetaK (k : ℕ) (β : ℝ) : ℝ := if Even k then π * β else π * (1 - β)

/-- The bridge angle is continuous in the tent height. -/
theorem continuous_thetaK (k : ℕ) : Continuous (thetaK k) := by
  unfold thetaK; split_ifs <;> fun_prop

/-- The bridge angle lies in `[0, π]`. -/
theorem thetaK_mem (k : ℕ) {β : ℝ} (hβ : β ∈ Icc (0 : ℝ) 1) : thetaK k β ∈ Icc 0 π := by
  have := pi_pos
  obtain ⟨h0, h1⟩ := hβ
  unfold thetaK; split_ifs
  · exact ⟨by positivity, by nlinarith⟩
  · exact ⟨by nlinarith, by nlinarith⟩

/-- At tent height `0` the bridge-type point is the page point of the page `acc k`. -/
theorem gp_thetaK_zero (k : ℕ) (t : ℝ) : gp k t (thetaK k 0) = pt t (acc k) := by
  unfold gp thetaK pt wPlus wMinus
  split_ifs <;> simp only [mul_zero, sub_zero, mul_one, Real.cos_zero, Real.sin_zero,
    Real.cos_pi, Real.sin_pi, Prod.mk.injEq, true_and, and_true] <;> ring

/-- The page `acc k`, with its window around `sk k` running out along the bridge `k`. -/
noncomputable def psiK (k : ℕ) (s : ℝ) : E4 :=
  gp k (stall (sk k) (eta k) s) (thetaK k (tent (sk k) (eta k) s))

/-- The correction on the page `acc k` due to the bridge window. -/
noncomputable def cb (k : ℕ) (s : ℝ) : E4 := psiK k s - pt s (acc k)

/-- The page `acc k` with its window is continuous in the parameter. -/
theorem continuous_psiK (k : ℕ) : Continuous (psiK k) :=
  (continuous_gp k).comp ((continuous_stall _ _).prodMk
    ((continuous_thetaK k).comp (continuous_tent _ _)))

/-- The bridge correction is continuous. -/
theorem continuous_cb (k : ℕ) : Continuous (cb k) :=
  (continuous_psiK k).sub (continuous_pt.comp (continuous_id.prodMk continuous_const))

/-- Outside the window the page `acc k` is unchanged. -/
theorem psiK_of_le {k : ℕ} {s : ℝ} (h : eta k ≤ |s - sk k|) : psiK k s = pt s (acc k) := by
  have he := eta_pos k
  rw [psiK, stall_of_le he.le h, tent_of_le he (by linarith), gp_thetaK_zero]

/-- Outside the window the bridge correction vanishes. -/
theorem cb_of_le {k : ℕ} {s : ℝ} (h : eta k ≤ |s - sk k|) : cb k s = 0 := by
  rw [cb, psiK_of_le h, sub_self]

/-- The bridge correction has bounded support. -/
theorem cb_of_abs_ge {k : ℕ} {s : ℝ} (h : |sk k| + 1 ≤ |s|) : cb k s = 0 := by
  refine cb_of_le ?_
  have := abs_sub_abs_le_abs_sub s (sk k)
  linarith [eta_le k]

/-- The page `acc k` with its bridge window stays in the page and the bridge. -/
theorem psiK_mem (k : ℕ) (s : ℝ) : psiK k s ∈ line (acc k) ∪ bridge k := by
  have he := eta_pos k
  by_cases h : eta k / 3 ≤ |s - sk k|
  · left
    rw [psiK, tent_of_le he h, gp_thetaK_zero]
    exact ⟨_, rfl⟩
  · right
    rw [not_le] at h
    rw [psiK, stall_of_abs_le h.le]
    exact ⟨_, thetaK_mem k ⟨tent_nonneg _ _ _, tent_le_one he.le⟩, rfl⟩

/-- Every point of the page `acc k` is reached, in or near the window. -/
theorem psiK_surj_line (k : ℕ) (s' : ℝ) :
    ∃ s, psiK k s = pt s' (acc k) ∧ (s = s' ∨ |s - sk k| ≤ eta k) := by
  have he := eta_pos k
  obtain ⟨s, hs, h3, hor⟩ := stall_surj he (sk k) s'
  exact ⟨s, by rw [psiK, hs, tent_of_le he h3, gp_thetaK_zero], hor⟩

/-- Every point of the bridge `k` is reached in the middle of the window. -/
theorem psiK_surj_bridge (k : ℕ) {θ : ℝ} (hθ : θ ∈ Icc 0 π) :
    ∃ s, |s - sk k| ≤ eta k / 3 ∧ psiK k s = bridgePt k θ := by
  have he := eta_pos k
  have hpi := pi_pos
  obtain ⟨h0, h1⟩ := hθ
  set β : ℝ := if Even k then θ / π else 1 - θ / π with hβ
  have hθπ : θ / π ∈ Icc (0 : ℝ) 1 := ⟨div_nonneg h0 hpi.le, (div_le_one hpi).2 h1⟩
  have hβm : β ∈ Icc (0 : ℝ) 1 := by
    rw [hβ]; split_ifs
    · exact hθπ
    · exact ⟨by linarith [hθπ.2], by linarith [hθπ.1]⟩
  obtain ⟨ht, hs⟩ := tent_eq (c := sk k) he hβm
  refine ⟨_, hs, ?_⟩
  rw [psiK, ht, stall_of_abs_le hs]
  congr 1
  rw [hβ, thetaK]; split_ifs
  · field_simp
  · field_simp; ring

/-- The bridge correction on the page `acc k` is uniformly small for large `k`. -/
theorem norm_cb_le (k : ℕ) (s : ℝ) : ‖cb k s‖ ≤ 8 / ((k : ℝ) + 1) := by
  have hk0 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hpos : 0 < 8 / ((k : ℝ) + 1) := by positivity
  by_cases h : eta k ≤ |s - sk k|
  · rw [cb_of_le h, norm_zero]; exact hpos.le
  rw [not_le] at h
  set t := stall (sk k) (eta k) s with ht
  set θ := thetaK k (tent (sk k) (eta k) s)
  have hts : |t - sk k| ≤ |s - sk k| := abs_stall_sub_le _ _ _
  have hd : |t - s| ≤ 2 * eta k := by
    have := abs_sub_le t (sk k) s
    rw [abs_sub_comm (sk k) s] at this; linarith
  have heta : 2 * eta k = 1 / (4 * ((k : ℝ) + 1)) := by unfold eta; field_simp; ring
  have hsk := abs_sk_ge k
  have he8 := eta_le k
  have hs1 : (k : ℝ) + 1 ≤ 1 + |s| := by
    have := abs_sub_abs_le_abs_sub (sk k) s
    rw [abs_sub_comm] at this; linarith
  have ht1 : (k : ℝ) + 1 ≤ 1 + |t| := by
    have := abs_sub_abs_le_abs_sub (sk k) t
    rw [abs_sub_comm] at this; linarith
  have hps : psi (alpha s) ≤ 2 / ((k : ℝ) + 1) :=
    (psi_alpha_le s).trans (div_le_div_of_nonneg_left zero_le_two hk0 hs1)
  have hpt : psi (alpha t) ≤ 2 / ((k : ℝ) + 1) :=
    (psi_alpha_le t).trans (div_le_div_of_nonneg_left zero_le_two hk0 ht1)
  have hps0 := (psi_alpha_pos s).le
  have hpt0 := (psi_alpha_pos t).le
  have hwp : |wPlus k| ≤ 2 := by unfold wPlus; split_ifs <;> exact abs_acc_le_two _
  have hwm : |wMinus k| ≤ 2 := by unfold wMinus; split_ifs <;> exact abs_acc_le_two _
  have hac := abs_acc_le_two k
  have hc1 := Real.neg_one_le_cos θ
  have hc2 := Real.cos_le_one θ
  have hs1' := Real.neg_one_le_sin θ
  have hs2' := Real.sin_le_one θ
  obtain ⟨hwp1, hwp2⟩ := abs_le.1 hwp
  obtain ⟨hwm1, hwm2⟩ := abs_le.1 hwm
  obtain ⟨ha1, ha2⟩ := abs_le.1 hac
  have hm : |(wPlus k + wMinus k) / 2 + (wPlus k - wMinus k) / 2 * Real.cos θ| ≤ 2 := by
    have e1 : (wPlus k + wMinus k) / 2 + (wPlus k - wMinus k) / 2 * Real.cos θ =
        (1 + Real.cos θ) / 2 * wPlus k + (1 - Real.cos θ) / 2 * wMinus k := by ring
    rw [e1, abs_le]
    constructor <;> nlinarith
  have hh : |(wPlus k - wMinus k) / 2 * Real.sin θ| ≤ 2 := by
    rw [abs_le]; constructor <;> nlinarith
  have k8 : 1 / (4 * ((k : ℝ) + 1)) ≤ 8 / ((k : ℝ) + 1) := by
    rw [div_le_div_iff₀ (by positivity) hk0]; nlinarith
  have k4 : 4 * (2 / ((k : ℝ) + 1)) = 8 / ((k : ℝ) + 1) := by ring
  change ‖gp k t θ - pt s (acc k)‖ ≤ _
  simp only [gp, pt, Prod.mk_sub_mk, sub_zero]
  refine norm_prod_le_iff.2 ⟨?_, norm_prod_le_iff.2 ⟨?_, norm_prod_le_iff.2 ⟨?_, ?_⟩⟩⟩
  · simp only [Real.norm_eq_abs]
    exact (abs_alpha_sub_le t s).trans (hd.trans (heta ▸ k8))
  · simp only [Real.norm_eq_abs]
    rw [neg_sub_neg, abs_sub_comm]
    refine (abs_cos_sub_cos_le _ _).trans ?_
    rw [← mul_sub, abs_mul, abs_of_pos pi_pos, abs_sub_comm]
    have := Real.pi_le_four
    calc π * |s - t| ≤ 4 * (2 * eta k) := by rw [abs_sub_comm]; nlinarith [abs_nonneg (t - s)]
      _ ≤ 8 / ((k : ℝ) + 1) := by rw [heta]; field_simp; nlinarith
  · simp only [Real.norm_eq_abs]
    refine (abs_sub _ _).trans ?_
    rw [abs_mul, abs_mul, abs_of_nonneg hpt0, abs_of_nonneg hps0]
    have := mul_le_mul hpt hm (abs_nonneg _) (by positivity)
    have := mul_le_mul hps hac (abs_nonneg _) (by positivity)
    linarith
  · simp only [Real.norm_eq_abs]
    rw [abs_mul, abs_of_nonneg hpt0]
    have := mul_le_mul hpt hh (abs_nonneg _) (by positivity)
    linarith

/-! ### The 5-od window on the page `acc 0 = 2` -/

/-- The parameter of the tour of the 5-od along the window `[-1/12, 1/12]`. -/
noncomputable def clampT (s : ℝ) : ℝ := max 0 (min 10 (60 * s + 5))

/-- The tour parameter lies in `[0, 10]`. -/
theorem clampT_mem (s : ℝ) : clampT s ∈ Icc (0 : ℝ) 10 :=
  ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

/-- The tour parameter takes every value of `[0, 10]`. -/
theorem clampT_eq {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 10) : clampT ((t - 5) / 60) = t := by
  rw [clampT, show 60 * ((t - 5) / 60) + 5 = t by ring, min_eq_right ht.2, max_eq_right ht.1]

/-- Outside `[-1/12, 1/12]` the tour sits at `Q`. -/
theorem tour_clampT {s : ℝ} (h : 1 / 12 ≤ |s|) : tour (clampT s) = pt 0 (acc 0) := by
  have hQ : pt 0 (acc 0) = (1, -1, 2, 0) := by
    simp [pt, acc_zero, alpha, psi]; norm_num
  rw [hQ]
  rcases le_total 0 s with hs | hs
  · rw [abs_of_nonneg hs] at h
    rw [clampT, min_eq_left (by linarith), max_eq_right (by norm_num), tour_ten]
  · rw [abs_of_nonpos hs] at h
    rw [clampT, min_eq_right (by linarith), max_eq_left (by linarith), tour_zero]

/-- The correction on the page `acc 0` due to the 5-od window. -/
noncomputable def cP (s : ℝ) : E4 :=
  (pt (stall 0 (1 / 4) s) (acc 0) - pt s (acc 0)) + (tour (clampT s) - pt 0 (acc 0))

/-- The 5-od correction is continuous. -/
theorem continuous_cP : Continuous cP := by
  unfold cP
  have hpt := continuous_pt
  have hst := continuous_stall 0 (1 / 4)
  have hcl : Continuous clampT := by unfold clampT; fun_prop
  exact ((hpt.comp (hst.prodMk continuous_const)).sub (hpt.comp
    (continuous_id.prodMk continuous_const))).add ((continuous_tour.comp hcl).sub continuous_const)

/-- The 5-od correction vanishes outside `[-1/4, 1/4]`. -/
theorem cP_of_le {s : ℝ} (h : 1 / 4 ≤ |s|) : cP s = 0 := by
  rw [cP, stall_of_le (by norm_num) (by rwa [sub_zero]), tour_clampT (by linarith)]
  simp only [sub_self, add_zero]

/-! ### The correction and the map -/

open Classical in
/-- The correction on the page `w`, as a function of the page parameter. -/
noncomputable def corrS (w : ℝ) (s : ℝ) : E4 :=
  (if w ∈ range acc then cb (Function.invFun acc w) s else 0) +
    (if w = acc 0 then cP s else 0)

/-- The correction on the page `acc k`. -/
theorem corrS_acc (k : ℕ) : corrS (acc k) = fun s ↦ cb k s + if k = 0 then cP s else 0 := by
  funext s
  simp only [corrS, mem_range_self, ite_true, Function.leftInverse_invFun acc_injective k,
    acc_injective.eq_iff]

/-- The page `1` is unchanged. -/
theorem corrS_one : corrS 1 = fun _ ↦ 0 := by
  funext s
  have h1 : (1 : ℝ) ∉ range acc := by rintro ⟨k, hk⟩; exact acc_ne_one k hk
  have h2 : (1 : ℝ) ≠ acc 0 := by rw [acc_zero]; norm_num
  simp only [corrS, h1, ↓reduceIte, h2, add_zero]

/-- The page `-1` is unchanged. -/
theorem corrS_neg_one : corrS (-1) = fun _ ↦ 0 := by
  funext s
  have h1 : (-1 : ℝ) ∉ range acc := by rintro ⟨k, hk⟩; exact acc_ne_neg_one k hk
  have h2 : (-1 : ℝ) ≠ acc 0 := by rw [acc_zero]; norm_num
  simp only [corrS, h1, ↓reduceIte, h2, add_zero]

/-- The map from the parameter space onto `X`. -/
noncomputable def Phi (x : (ℝ × ℝ) × ℝ) : E4 := Fmap x + liftA (corrS x.2) x.1.1

/-- On the limit segments, `Phi` is `Fmap`. -/
theorem Phi_of_boundary {x : (ℝ × ℝ) × ℝ} (h : x.1.1 = 0 ∨ x.1.1 = 2) : Phi x = Fmap x := by
  have : x.1.1 ∉ Ioo (0 : ℝ) 2 := by
    rintro ⟨h0, h2⟩; rcases h with h | h <;> rw [h] at h0 h2 <;> linarith
  simp only [Phi, liftA, this, ↓reduceIte, add_zero]

/-- On a page, `Phi` is the page point plus the correction. -/
theorem Phi_page {x : (ℝ × ℝ) × ℝ} (hx : x ∈ Kset) (ha : x.1.1 ∈ Ioo (0 : ℝ) 2) :
    Phi x = pt (sInv x.1.1) x.2 + corrS x.2 (sInv x.1.1) := by
  obtain ⟨⟨a, b⟩, w⟩ := x
  have hb : b = sigma a := hx.1.2.2 ha
  simp only [Phi, liftA, ha, ite_true]
  rw [pt_eq_Fmap, ← sigma_alpha, alpha_sInv ha, hb]

/-- `Phi` at the parameter point of `pt s w`. -/
theorem Phi_alpha {s w : ℝ} : Phi ((alpha s, -Real.cos (π * s)), w) = pt s w + corrS w s := by
  have ha := alpha_mem_Ioo s
  simp only [Phi, liftA, ha, ite_true, sInv_alpha]
  rfl

/-- On the page `acc k`, away from the 5-od window, `Phi` follows `psiK k`. -/
theorem pageVal_acc {k : ℕ} {s : ℝ} (h : k = 0 → 1 / 4 ≤ |s|) :
    pt s (acc k) + corrS (acc k) s = psiK k s := by
  rw [corrS_acc]
  have : (if k = 0 then cP s else 0) = 0 := by
    split_ifs with hk
    · exact cP_of_le (h hk)
    · rfl
  simp only [this, add_zero, cb]
  abel

/-- On the page `acc 0`, near `s = 0`, `Phi` follows the 5-od window. -/
theorem pageVal_zero {s : ℝ} (h : |s| ≤ 1 / 2) :
    pt s (acc 0) + corrS (acc 0) s =
      pt (stall 0 (1 / 4) s) (acc 0) + (tour (clampT s) - pt 0 (acc 0)) := by
  have hc : cb 0 s = 0 := by
    refine cb_of_le ?_
    have hs : sk 0 = 1 := by norm_num [sk]
    rw [hs, abs_sub_comm]
    have := abs_sub_abs_le_abs_sub 1 s
    rw [abs_one] at this
    linarith [eta_le 0]
  rw [corrS_acc]
  simp only [hc, ite_true, zero_add, cP]
  abel

/-! ### The image -/

/-- The accordion indices are page indices. -/
theorem acc_mem_W (k : ℕ) : acc k ∈ W := Or.inr (Or.inr ⟨k, rfl⟩)

/-- The page `acc k` with its bridge window stays in `X`. -/
theorem psiK_mem_Xset (k : ℕ) (s : ℝ) : psiK k s ∈ Xset := by
  rcases psiK_mem k s with h | h
  · exact line_subset_Xset (acc_mem_W k) h
  · exact bridge_subset_Xset k h

/-- A page with its windows stays in `X`. -/
theorem pageVal_mem {w : ℝ} (hw : w ∈ W) (s : ℝ) : pt s w + corrS w s ∈ Xset := by
  rcases hw with rfl | rfl | ⟨k, rfl⟩
  · rw [corrS_one, add_zero]; exact line_subset_Xset (mem_insert _ _) ⟨s, rfl⟩
  · rw [corrS_neg_one, add_zero]
    exact line_subset_Xset (mem_insert_of_mem _ (mem_insert _ _)) ⟨s, rfl⟩
  by_cases hk : k = 0 → 1 / 4 ≤ |s|
  · rw [pageVal_acc hk]; exact psiK_mem_Xset k s
  push Not at hk
  obtain ⟨rfl, hs⟩ := hk
  rw [pageVal_zero (by linarith)]
  by_cases h12 : 1 / 12 ≤ |s|
  · rw [tour_clampT h12, sub_self, add_zero]
    exact line_subset_Xset (acc_mem_W 0) ⟨_, rfl⟩
  · rw [not_le] at h12
    rw [stall_of_abs_le (by rw [sub_zero]; linarith), add_sub_cancel]
    exact fiveOd_subset_Xset (tour_mem (clampT_mem s))

/-- `Phi` maps the parameter space into `X`. -/
theorem Phi_mem {x : (ℝ × ℝ) × ℝ} (hx : x ∈ Kset) : Phi x ∈ Xset := by
  by_cases ha : x.1.1 ∈ Ioo (0 : ℝ) 2
  · rw [Phi_page hx ha]; exact pageVal_mem hx.2 _
  · have hb : x.1.1 = 0 ∨ x.1.1 = 2 := by
      have := hx.1.1
      by_contra h; push Not at h
      exact ha ⟨lt_of_le_of_ne this.1 (Ne.symm h.1), lt_of_le_of_ne this.2 h.2⟩
    rw [Phi_of_boundary hb]
    have : Fmap x ∈ Fmap '' Kset := ⟨x, hx, rfl⟩
    rw [Fmap_image_Kset] at this
    rcases this with h | h
    · exact Or.inl (Or.inl (Or.inl h))
    · exact Or.inl (Or.inl (Or.inr h))

/-- A value of a page with its windows is a value of `Phi` on the parameter space. -/
theorem exists_page {w : ℝ} (hw : w ∈ W) {s : ℝ} {y : E4} (h : pt s w + corrS w s = y) :
    ∃ x ∈ Kset, Phi x = y :=
  ⟨((alpha s, -Real.cos (π * s)), w), ⟨mem_Sset_alpha s, hw⟩, by rw [Phi_alpha, h]⟩

/-- `Phi` maps the parameter space onto `X`. -/
theorem Phi_image : Phi '' Kset = Xset := by
  refine Subset.antisymm (image_subset_iff.2 fun x hx ↦ Phi_mem hx) ?_
  intro y hy
  rcases hy with ((((⟨b, hb, rfl⟩ | ⟨b, hb, rfl⟩) | hy) | hy) | hy)
  · refine ⟨((0, b), 1), ⟨⟨⟨le_rfl, by norm_num⟩, hb, fun h ↦ (lt_irrefl _ h.1).elim⟩,
      mem_insert _ _⟩, ?_⟩
    rw [Phi_of_boundary (Or.inl rfl)]; simp only [Fmap, psi, sub_zero, zero_mul, mul_one]
  · refine ⟨((2, b), 1), ⟨⟨⟨by norm_num, le_rfl⟩, hb, fun h ↦ (lt_irrefl _ h.2).elim⟩,
      mem_insert _ _⟩, ?_⟩
    rw [Phi_of_boundary (Or.inr rfl)]; simp only [Fmap, psi, sub_self, mul_zero, mul_one]
  · obtain ⟨w, hw, s', rfl⟩ := mem_iUnion₂.1 hy
    rcases hw with rfl | rfl | ⟨k, rfl⟩
    · exact exists_page (mem_insert _ _) (s := s') (by rw [corrS_one, add_zero])
    · exact exists_page (mem_insert_of_mem _ (mem_insert _ _)) (s := s')
        (by rw [corrS_neg_one, add_zero])
    by_cases hk : k = 0 ∧ |s'| ≤ 1 / 2
    · obtain ⟨rfl, hs'⟩ := hk
      obtain ⟨s, hs, h3, hor⟩ := stall_surj (by norm_num : (0 : ℝ) < 1 / 4) 0 s'
      rw [sub_zero] at h3 hor
      norm_num at h3
      have hs2 : |s| ≤ 1 / 2 := by rcases hor with rfl | h <;> linarith
      refine exists_page (acc_mem_W 0) (s := s) ?_
      rw [pageVal_zero hs2, hs, tour_clampT h3, sub_self, add_zero]
    · obtain ⟨s, hs, hor⟩ := psiK_surj_line k s'
      refine exists_page (acc_mem_W k) (s := s) ?_
      rw [pageVal_acc, hs]
      rintro rfl
      have h2 : 1 / 2 < |s'| := by
        by_contra h; exact hk ⟨rfl, not_lt.1 h⟩
      have hs0 : sk 0 = 1 := by norm_num [sk]
      rcases hor with rfl | h
      · linarith
      · rw [hs0] at h
        have := abs_sub_abs_le_abs_sub 1 s
        rw [abs_one, abs_sub_comm] at this
        linarith [eta_le 0]
  · obtain ⟨k, θ, hθ, rfl⟩ := mem_iUnion.1 hy
    obtain ⟨s, hs, hψ⟩ := psiK_surj_bridge k hθ
    refine exists_page (acc_mem_W k) (s := s) ?_
    rw [pageVal_acc, hψ]
    rintro rfl
    have hs0 : sk 0 = 1 := by norm_num [sk]
    rw [hs0] at hs
    have := abs_sub_abs_le_abs_sub 1 s
    rw [abs_one, abs_sub_comm] at this
    linarith [eta_le 0]
  · obtain ⟨t, ht, rfl⟩ := tour_surj hy
    have hs : |(t - 5) / 60| ≤ 1 / 12 := by
      rw [abs_le]; constructor <;> linarith [ht.1, ht.2]
    refine exists_page (acc_mem_W 0) (s := (t - 5) / 60) ?_
    rw [pageVal_zero (by linarith), clampT_eq ht,
      stall_of_abs_le (by rw [sub_zero]; linarith), add_sub_cancel]

/-! ### Continuity -/

/-- The correction on the page `acc k` is continuous. -/
theorem continuous_corrS_acc (k : ℕ) : Continuous (corrS (acc k)) := by
  rw [corrS_acc]
  split_ifs
  · exact (continuous_cb k).add continuous_cP
  · exact (continuous_cb k).add continuous_const

/-- The correction on the page `acc k` has bounded support. -/
theorem corrS_acc_of_abs_ge (k : ℕ) {s : ℝ} (h : |sk k| + 1 ≤ |s|) : corrS (acc k) s = 0 := by
  rw [corrS_acc]
  simp only [cb_of_abs_ge h, zero_add]
  split_ifs
  · exact cP_of_le (by linarith [abs_nonneg (sk k)])
  · rfl

/-- Near the pages `±1` the correction tends to `0`. -/
theorem tendsto_corr_pm_one {x₀ : (ℝ × ℝ) × ℝ} (hw₀ : x₀.2 = 1 ∨ x₀.2 = -1) :
    Tendsto (fun x : (ℝ × ℝ) × ℝ ↦ liftA (corrS x.2) x.1.1) (𝓝[Kset] x₀) (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_gt (8 / ε)
  set N := n + 1
  have hN : 8 / ((N : ℝ) + 1) < ε := by
    rw [div_lt_iff₀ (by positivity)]
    rw [div_lt_iff₀ hε] at hn
    push_cast [N]; nlinarith
  have hev : ∀ᶠ x in 𝓝 x₀, ∀ k < N, x.2 ≠ acc k :=
    (continuous_snd.tendsto x₀).eventually (eventually_ne_acc N hw₀)
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hev] with x hxK hxN
  rw [dist_zero_right]
  rcases hxK.2 with h | h | ⟨k, hk⟩
  · rw [h, corrS_one, liftA_zero, norm_zero]; exact hε
  · rw [h, corrS_neg_one, liftA_zero, norm_zero]; exact hε
  have hkN : N ≤ k := by
    by_contra hlt; exact hxN k (not_le.1 hlt) hk.symm
  have hk0 : k ≠ 0 := by omega
  rw [← hk, corrS_acc]
  simp only [hk0, ite_false, add_zero]
  refine lt_of_le_of_lt (norm_liftA_le (by positivity) (norm_cb_le k) _) (lt_of_le_of_lt ?_ hN)
  have : (N : ℝ) ≤ k := by exact_mod_cast hkN
  exact div_le_div_of_nonneg_left (by norm_num) (by positivity) (by linarith)

/-- `Phi` is continuous on the parameter space. -/
theorem continuousOn_Phi : ContinuousOn Phi Kset := by
  intro x₀ hx₀
  rcases hx₀.2 with h | h | ⟨k, hk⟩
  · have h0 : Phi x₀ = Fmap x₀ + 0 := by rw [Phi, h, corrS_one, liftA_zero]
    have := Tendsto.add (continuous_Fmap.continuousWithinAt (s := Kset) (x := x₀))
      (tendsto_corr_pm_one (Or.inl h))
    rw [ContinuousWithinAt, h0]
    exact this
  · have h0 : Phi x₀ = Fmap x₀ + 0 := by rw [Phi, h, corrS_neg_one, liftA_zero]
    have := Tendsto.add (continuous_Fmap.continuousWithinAt (s := Kset) (x := x₀))
      (tendsto_corr_pm_one (Or.inr h))
    rw [ContinuousWithinAt, h0]
    exact this
  · obtain ⟨r, hr, hiso⟩ := acc_isolated k
    set G : (ℝ × ℝ) × ℝ → E4 := fun x ↦ Fmap x + liftA (corrS (acc k)) x.1.1
    have hG : Continuous G := continuous_Fmap.add
      ((continuous_liftA (continuous_corrS_acc k) (|sk k| + 1)
        fun s hs ↦ corrS_acc_of_abs_ge k hs).comp (continuous_fst.comp continuous_fst))
    have hball : ∀ᶠ x in 𝓝 x₀, x.2 ∈ Metric.ball (acc k) r :=
      (continuous_snd.tendsto x₀).eventually
        (Metric.isOpen_ball.mem_nhds (by rw [hk]; exact Metric.mem_ball_self hr))
    have hev : Phi =ᶠ[𝓝[Kset] x₀] G := by
      filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hball] with x hxK hxb
      have : x.2 = acc k := hiso _ hxK.2 (by rw [← Real.dist_eq]; exact hxb)
      simp only [Phi, G, this]
    have h0 : Phi x₀ = G x₀ := by simp only [Phi, G, hk]
    exact hG.continuousWithinAt.congr_of_eventuallyEq hev h0

/-- **The parameter space maps continuously onto `X`**, by a map equal to `Fmap` on the limit
segments. -/
theorem Phi_spec : ContinuousOn Phi Kset ∧ Phi '' Kset = Xset ∧
    ∀ x : (ℝ × ℝ) × ℝ, (x.1.1 = 0 ∨ x.1.1 = 2) → Phi x = Fmap x :=
  ⟨continuousOn_Phi, Phi_image, fun _ ↦ Phi_of_boundary⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj

end
end _Consolidated_009

-- Source: SobolewskiContinuum/SurjZ.lean
section _Consolidated_010

/-!
# A weakly chainable uniquely arcwise connected continuum: the booklet maps onto `X`

Sobolewski's chainable booklet `Z` (M. Sobolewski, *A weakly chainable uniquely arcwise
connected continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86, read in
full) maps continuously onto the agents' model `X` of his continuum. The map `Phi` of the
parameter space onto `X` is `Fmap` on the limit segments, where `Fmap` does not depend on the
page; the fibres of the booklet map `Gz` live on the limit segments, so `Phi` descends through
the quotient map `Kset → Z`. Following the paper, which maps its booklet onto its continuum;
the concrete map is the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

namespace Surj

/-- `Phi` as a map from the parameter space to `X`. -/
noncomputable def PhiK (x : Kset) : SobX := ⟨Phi x, Phi_mem x.property⟩

/-- `PhiK` is continuous. -/
theorem continuous_PhiK : Continuous PhiK :=
  (continuousOn_iff_continuous_domRestrict.1 continuousOn_Phi).subtype_mk _

/-- `Phi` is constant on the fibres of the booklet map. -/
theorem PhiK_eq_of_GzK_eq {x y : Kset} (h : GzK x = GzK y) : PhiK x = PhiK y := by
  have h' : Gz x = Gz y := congrArg Subtype.val h
  rw [Gz_eq_iff x.property y.property] at h'
  apply Subtype.ext
  change Phi x = Phi y
  rcases h' with h' | ⟨h1, h0, -⟩ | ⟨h1, h0, -⟩
  · rw [Subtype.ext h']
  · rw [Phi_of_boundary (Or.inl h0), Phi_of_boundary (Or.inl (by rw [← h1, h0]))]
    simp only [Fmap, h0, psi, sub_zero, zero_mul, ← h1]
  · rw [Phi_of_boundary (Or.inr h0), Phi_of_boundary (Or.inr (by rw [← h1, h0]))]
    simp only [Fmap, h0, psi, sub_self, mul_zero, zero_mul, ← h1]

/-- The map from the booklet onto `X`. -/
noncomputable def zToX (z : ZSpace) : SobX := PhiK (Function.surjInv surjective_GzK z)

/-- The map from the booklet lifts `PhiK`. -/
theorem zToX_GzK (x : Kset) : zToX (GzK x) = PhiK x :=
  PhiK_eq_of_GzK_eq (Function.surjInv_eq surjective_GzK (GzK x))

end Surj

open Surj in
/-- **Sobolewski's booklet maps continuously onto `X`.** -/
theorem exists_continuous_surjective_ZSpace_SobX :
    ∃ f : ZSpace → SobX, Continuous f ∧ Function.Surjective f := by
  refine ⟨zToX, ?_, ?_⟩
  · rw [isQuotientMap_GzK.continuous_iff]
    have : zToX ∘ GzK = PhiK := funext zToX_GzK
    rw [this]
    exact continuous_PhiK
  · rintro ⟨y, hy⟩
    rw [← Phi_image] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    exact ⟨GzK ⟨x, hx⟩, by rw [zToX_GzK]; rfl⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_010
