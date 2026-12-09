/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Path
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.MetricSpace.Thickening

/-!
# Uniformly path connected spaces from compact families of paths

A metric space `X` is uniformly path connected when some family of paths joining every pair of
points is uniformly equicontinuous, in the form used by the catalogue's
`IsUniformlyPathConnected`: for every `ε > 0` there is `n > 0` such that every path of the family
moves less than `ε` on each interval `[k / n, (k + 1) / n]`.

The main result, `upc_of_isCompact_pairs`, says this holds as soon as there are a base point
`x₀` and a compact set `K` of pairs of paths `(p, q)` with `p 0 = x₀` and `p 1 = q 1`, such that
every point of `X` is `q 0` for some pair in `K`. Concatenating `q_x`, the reverse of `p_x`, `p_y`
and the reverse of `q_y` joins `x` to `y`; the family of these concatenations is uniformly
equicontinuous because a compact set of paths is (`exists_modulus_of_isCompact`) and
reversal and concatenation preserve a uniform modulus of continuity, up to constants. This replaces
the last step of the proof of Theorem 2.7 in J. R. Prajs, *Uniformly path connected homogeneous
continua*, Topology Proc. 48 (2016) 299–308, which maps the Cantor fan onto the space and invokes
Kuperberg's characterization of uniform path connectedness; the argument here is the agents' own
and uses standard facts only.

* `pathReverse`, `pathConcat`: reversal and concatenation of paths as continuous maps on the
  unit interval, with their endpoint lemmas.
* `exists_modulus_of_isCompact`: a compact set of paths has a common modulus of continuity.
* `upc_of_isCompact_pairs`: the main result.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open unitInterval Metric Set

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

variable {X : Type*} [MetricSpace X]

/-- The reverse of a path: `t ↦ p (1 - t)`. -/
def pathReverse (p : C(I, X)) : C(I, X) :=
  p.comp ⟨σ, continuous_symm⟩

/-- The value of the reverse of a path. -/
@[simp]
theorem pathReverse_apply (p : C(I, X)) (t : I) : pathReverse p t = p (σ t) := rfl

/-- The reverse of a path starts at its end point. -/
theorem pathReverse_zero (p : C(I, X)) : pathReverse p 0 = p 1 := by simp

/-- The reverse of a path ends at its starting point. -/
theorem pathReverse_one (p : C(I, X)) : pathReverse p 1 = p 0 := by simp

open scoped Classical in
/-- The concatenation of two paths: `p` run at double speed on `[0, 1/2]`, then `q` on `[1/2, 1]`,
when `p 1 = q 0`; it is defined to be `p` otherwise. -/
noncomputable def pathConcat (p q : C(I, X)) : C(I, X) :=
  if h : p 1 = q 0 then
    ((⟨p, rfl, rfl⟩ : Path (p 0) (p 1)).trans (⟨q, h.symm, rfl⟩ : Path (p 1) (q 1))).toContinuousMap
  else p

/-- The value of a concatenation of two paths whose end points match. -/
theorem pathConcat_apply {p q : C(I, X)} (h : p 1 = q 0) (t : I) :
    pathConcat p q t =
      if ht : (t : ℝ) ≤ 1 / 2 then p ⟨2 * t, (mul_pos_mem_iff zero_lt_two).2 ⟨t.property.1, ht⟩⟩
      else q ⟨2 * t - 1, two_mul_sub_one_mem_iff.2 ⟨(not_le.1 ht).le, t.property.2⟩⟩ := by
  rw [pathConcat, dite_eq_left h]
  exact Path.trans_apply _ _ t

/-- A concatenation starts where its first path starts. -/
theorem pathConcat_zero {p q : C(I, X)} (h : p 1 = q 0) : pathConcat p q 0 = p 0 := by
  rw [pathConcat, dite_eq_left h]
  exact Path.source _

/-- A concatenation ends where its second path ends. -/
theorem pathConcat_one {p q : C(I, X)} (h : p 1 = q 0) : pathConcat p q 1 = q 1 := by
  rw [pathConcat, dite_eq_left h]
  exact Path.target _

/-- `f` has modulus of continuity `(ε, δ)`: points closer than `δ` have images within `ε`. -/
def HasModulus (ε δ : ℝ) (f : C(I, X)) : Prop :=
  ∀ s t : I, dist s t < δ → dist (f s) (f t) ≤ ε

/-- Reversal preserves a modulus of continuity. -/
theorem HasModulus.pathReverse {ε δ : ℝ} {p : C(I, X)} (hp : HasModulus ε δ p) :
    HasModulus ε δ (pathReverse p) := by
  intro s t hst
  change dist (p (σ s)) (p (σ t)) ≤ ε
  refine hp _ _ ?_
  rw [Subtype.dist_eq, Real.dist_eq] at hst ⊢
  rw [coe_symm_eq, coe_symm_eq,
    show (1 - (s : ℝ)) - (1 - t) = -((s : ℝ) - t) by ring, abs_neg]
  exact hst

/-- The mixed case of `HasModulus.pathConcat`: `s` in the first half, `t` in the second. -/
theorem dist_pathConcat_mixed {ε δ : ℝ} {p q : C(I, X)} (hp : HasModulus ε δ p)
    (hq : HasModulus ε δ q) (h : p 1 = q 0) (s t : I) (hs : (s : ℝ) ≤ 1 / 2)
    (ht : ¬ (t : ℝ) ≤ 1 / 2) (hst : dist s t < δ / 2) :
    dist (pathConcat p q s) (pathConcat p q t) ≤ 2 * ε := by
  rw [pathConcat_apply h, pathConcat_apply h, dite_eq_left hs, dite_eq_right ht]
  rw [Subtype.dist_eq, Real.dist_eq] at hst
  have hlt : (s : ℝ) < t := by linarith [not_le.1 ht]
  rw [abs_sub_comm, abs_of_pos (by linarith)] at hst
  calc _ ≤ dist (p ⟨2 * s, _⟩) (p 1) + dist (q 0) (q ⟨2 * t - 1, _⟩) := by
          rw [h]; exact dist_triangle _ _ _
    _ ≤ ε + ε := by
          gcongr
          · refine hp _ _ ?_
            rw [Subtype.dist_eq, Real.dist_eq]
            simp only [Icc.coe_one]
            rw [abs_of_nonpos (by linarith)]
            linarith
          · refine hq _ _ ?_
            rw [Subtype.dist_eq, Real.dist_eq]
            simp only [Icc.coe_zero]
            rw [abs_of_nonpos (by linarith [not_le.1 ht])]
            linarith
    _ = 2 * ε := by ring

/-- If two paths with matching end points share the modulus `(ε, δ)`, their concatenation has
modulus `(2 * ε, δ / 2)`. -/
theorem HasModulus.pathConcat {ε δ : ℝ} {p q : C(I, X)} (hp : HasModulus ε δ p)
    (hq : HasModulus ε δ q) (h : p 1 = q 0) (hε : 0 ≤ ε) :
    HasModulus (2 * ε) (δ / 2) (pathConcat p q) := by
  intro s t hst
  by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
  · rw [pathConcat_apply h, pathConcat_apply h, dite_eq_left hs, dite_eq_left ht]
    refine (hp _ _ ?_).trans (by linarith)
    rw [Subtype.dist_eq, Real.dist_eq] at hst ⊢
    rw [show 2 * (s : ℝ) - 2 * t = 2 * (s - t) by ring, abs_mul, abs_two]
    linarith
  · exact dist_pathConcat_mixed hp hq h s t hs ht hst
  · rw [dist_comm] at hst ⊢
    exact dist_pathConcat_mixed hp hq h t s ht hs hst
  · rw [pathConcat_apply h, pathConcat_apply h, dite_eq_right hs, dite_eq_right ht]
    refine (hq _ _ ?_).trans (by linarith)
    rw [Subtype.dist_eq, Real.dist_eq] at hst ⊢
    rw [show 2 * (s : ℝ) - 1 - (2 * t - 1) = 2 * (s - t) by ring, abs_mul, abs_two]
    linarith

/-- A compact set of paths has a common modulus of continuity. -/
theorem exists_modulus_of_isCompact {L : Set C(I, X)} (hL : IsCompact L) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ f ∈ L, HasModulus ε δ f := by
  set Φ : C(I, X) × I × I → ℝ := fun z ↦ dist (z.1 z.2.1) (z.1 z.2.2) with hΦ
  have hΦc : Continuous Φ := by
    have h1 : Continuous fun z : C(I, X) × I × I ↦ z.1 z.2.1 :=
      continuous_eval.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))
    have h2 : Continuous fun z : C(I, X) × I × I ↦ z.1 z.2.2 :=
      continuous_eval.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd))
    exact h1.dist h2
  set D : Set (C(I, X) × I × I) := (fun z : C(I, X) × I ↦ (z.1, z.2, z.2)) '' (L ×ˢ univ)
  have hD : IsCompact D :=
    (hL.prod isCompact_univ).image (by fun_prop)
  have hDU : D ⊆ Φ ⁻¹' Iio ε := by
    rintro _ ⟨z, -, rfl⟩
    simp [hΦ, hε]
  obtain ⟨δ, hδ, hsub⟩ := hD.exists_thickening_subset_open (isOpen_Iio.preimage hΦc) hDU
  refine ⟨δ, hδ, fun f hf s t hst ↦ ?_⟩
  have hmem : ((f, s, t) : C(I, X) × I × I) ∈ thickening δ D := by
    rw [mem_thickening_iff]
    refine ⟨(f, s, s), ⟨(f, s), ⟨hf, mem_univ _⟩, rfl⟩, ?_⟩
    simp only [Prod.dist_eq, dist_self]
    simpa [dist_comm] using hst
  exact (hsub hmem).le

/-- A compact set `K` of pairs of paths `(p, q)`, with `p` starting at a fixed point `x₀` and
ending where `q` ends, and with every point of `X` the start of some `q`, gives a uniformly
equicontinuous family of paths joining all pairs of points of `X`, in the form of the catalogue's
`IsUniformlyPathConnected`. -/
theorem upc_of_isCompact_pairs {X : Type*} [MetricSpace X] (x₀ : X)
    (K : Set (C(unitInterval, X) × C(unitInterval, X))) (hK : IsCompact K)
    (hK0 : ∀ z ∈ K, z.1 0 = x₀ ∧ z.1 1 = z.2 1) (hsurj : ∀ x : X, ∃ z ∈ K, z.2 0 = x) :
    ∃ F : Set (C(unitInterval, X)),
      (∀ x y : X, ∃ f ∈ F, f 0 = x ∧ f 1 = y) ∧
      ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, 0 < n ∧ ∀ f ∈ F, ∀ k : Fin n, ∀ s t : unitInterval,
        (k.val : ℝ) / (n : ℝ) ≤ s.val → s.val ≤ ((k.val + 1 : ℕ) : ℝ) / (n : ℝ) →
        (k.val : ℝ) / (n : ℝ) ≤ t.val → t.val ≤ ((k.val + 1 : ℕ) : ℝ) / (n : ℝ) →
        dist (f s) (f t) < ε := by
  -- the path from `x` to `y` built from pairs `z = (p_x, q_x)` and `w = (p_y, q_y)`
  let path : (C(I, X) × C(I, X)) → (C(I, X) × C(I, X)) → C(I, X) := fun z w ↦
    pathConcat (pathConcat z.2 (pathReverse z.1)) (pathConcat w.1 (pathReverse w.2))
  refine ⟨{f | ∃ z ∈ K, ∃ w ∈ K, f = path z w}, ?_, ?_⟩
  · intro x y
    obtain ⟨z, hz, rfl⟩ := hsurj x
    obtain ⟨w, hw, rfl⟩ := hsurj y
    obtain ⟨hz0, hz1⟩ := hK0 z hz
    obtain ⟨hw0, hw1⟩ := hK0 w hw
    have e1 : z.2 1 = pathReverse z.1 0 := by simp [hz1]
    have e2 : w.1 1 = pathReverse w.2 0 := by simp [hw1]
    have e3 : pathConcat z.2 (pathReverse z.1) 1 = pathConcat w.1 (pathReverse w.2) 0 := by
      rw [pathConcat_one e1, pathConcat_zero e2]; simp [hz0, hw0]
    refine ⟨path z w, ⟨z, hz, w, hw, rfl⟩, ?_, ?_⟩
    · simp only [path]; rw [pathConcat_zero e3, pathConcat_zero e1]
    · simp only [path]; rw [pathConcat_one e3, pathConcat_one e2]; simp
  · intro ε hε
    set L : Set C(I, X) := Prod.fst '' K ∪ Prod.snd '' K
    have hL : IsCompact L := (hK.image continuous_fst).union (hK.image continuous_snd)
    obtain ⟨δ, hδ, hmod⟩ := exists_modulus_of_isCompact hL (ε := ε / 8) (by positivity)
    obtain ⟨n, hn⟩ := exists_nat_gt (4 / δ)
    have hnpos : (0 : ℝ) < n := lt_trans (by positivity) hn
    refine ⟨n, by exact_mod_cast hnpos, ?_⟩
    rintro f ⟨z, hz, w, hw, rfl⟩ k s t hks hsk hkt htk
    obtain ⟨hz0, hz1⟩ := hK0 z hz
    obtain ⟨hw0, hw1⟩ := hK0 w hw
    have e1 : z.2 1 = pathReverse z.1 0 := by simp [hz1]
    have e2 : w.1 1 = pathReverse w.2 0 := by simp [hw1]
    have e3 : pathConcat z.2 (pathReverse z.1) 1 = pathConcat w.1 (pathReverse w.2) 0 := by
      rw [pathConcat_one e1, pathConcat_zero e2]; simp [hz0, hw0]
    have mz1 : HasModulus (ε / 8) δ z.1 := hmod _ (Or.inl ⟨z, hz, rfl⟩)
    have mz2 : HasModulus (ε / 8) δ z.2 := hmod _ (Or.inr ⟨z, hz, rfl⟩)
    have mw1 : HasModulus (ε / 8) δ w.1 := hmod _ (Or.inl ⟨w, hw, rfl⟩)
    have mw2 : HasModulus (ε / 8) δ w.2 := hmod _ (Or.inr ⟨w, hw, rfl⟩)
    have hA := mz2.pathConcat mz1.pathReverse e1 (by positivity)
    have hB := mw1.pathConcat mw2.pathReverse e2 (by positivity)
    have hC := hA.pathConcat hB e3 (by positivity)
    have hst : dist s t < δ / 2 / 2 := by
      rw [Subtype.dist_eq, Real.dist_eq]
      have h1 : |(s : ℝ) - t| ≤ 1 / n := by
        rw [abs_le]
        have : ((k.val + 1 : ℕ) : ℝ) / n = k.val / n + 1 / n := by push_cast; ring
        constructor <;> linarith
      have h2 : 1 / (n : ℝ) < δ / 4 := by
        rw [div_lt_iff₀ hnpos]
        rw [div_lt_iff₀ hδ] at hn
        linarith
      linarith
    have := hC s t hst
    linarith

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected
