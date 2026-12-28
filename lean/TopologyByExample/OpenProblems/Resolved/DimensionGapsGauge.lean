/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic

/-!
# Rounded lengths for pairing letters

The construction uses Sipacheva's clopen entourage condition. Taking fourth
roots gives a reserve in the triangle inequality when replacing two matched
pairs by the pair of their remaining ends.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Pairing


variable {X : Type}

/-- A metric length and its rounded approximation. -/
structure Gauge (X : Type) where
  /-- Length used to measure perturbations. -/
  q : X → X → ℝ
  /-- Locally constant length used for choosing pairs. -/
  w : X → X → ℝ
  nonneg : ∀ x y, 0 ≤ q x y
  zero : ∀ x y, q x y = 0 ↔ x = y
  symm : ∀ x y, q x y = q y x
  triangle : ∀ x y z, q x z ≤ q x y + q y z
  comm : ∀ x y, w x y = w y x
  lower : ∀ x y, q x y ≤ w x y
  upper : ∀ x y, w x y ≤ 2 * q x y
  splice : ∀ {x y a b}, w x y ≤ w x a → w x y ≤ w y b →
    q a b + w x y / 8 ≤ q x a + q y b
  stable : ∀ {x y}, x ≠ y → ∃ r : ℝ, 0 < r ∧
    ∀ a b, q x a ≤ r → q y b ≤ r → w a b = w x y

/-- Compatibility of the length with the topology. -/
def Gauge.Fits [TopologicalSpace X] (D : Gauge X) : Prop :=
  (∀ x r, 0 < r → {y | D.q x y < r} ∈ 𝓝 x) ∧
  ∀ x U, U ∈ 𝓝 x → ∃ r, 0 < r ∧ ∀ y, D.q x y < r → y ∈ U

/-- Fourth roots of lengths. -/
def root (t : ℝ) := Real.sqrt (Real.sqrt t)

private theorem fourth {t : ℝ} (h : 0 ≤ t) : root t ^ 4 = t := by
  rw [root, show 4 = 2 * 2 from rfl, pow_mul, Real.sq_sqrt (Real.sqrt_nonneg _),
    Real.sq_sqrt h]

private theorem pos (t : ℝ) : 0 ≤ root t := Real.sqrt_nonneg _

private theorem compare {t u : ℝ} (h : t ^ 4 ≤ u ^ 4) (hu : 0 ≤ u) : t ≤ u :=
  le_of_pow_le_pow_left₀ (by decide : (4 : ℕ) ≠ 0) hu h

private theorem reserve {u v w d : ℝ} (hv : 0 ≤ v) (hu : v ≤ u) (hw : w ≤ 2 * v)
    (hd : d ^ 4 ≤ u ^ 4 + 3 * v ^ 4) : d + w / 8 ≤ u + v := by
  suffices d ≤ u + 3 * v / 4 by linarith
  obtain ⟨z, hz, rfl⟩ := le_iff_exists_nonneg_add.mp hu
  apply compare (hd.trans _) (by positivity)
  rw [← sub_nonneg]
  ring_nf
  positivity

private theorem root_upper {d t : ℝ} (hd : 0 ≤ d) (ht : 0 ≤ t) (h : t ≤ 2 * d) :
    root t ≤ 2 * root d := by
  apply compare _ (mul_nonneg (by norm_num) (pos d))
  rw [fourth ht, mul_pow, fourth hd]
  linarith

private theorem root_triangle {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h : c ≤ a + b) : root c ≤ root a + root b := by
  apply compare _ (add_nonneg (pos a) (pos b))
  rw [fourth hc]
  apply h.trans
  calc
    a + b = root a ^ 4 + root b ^ 4 := by rw [fourth ha, fourth hb]
    _ ≤ _ := by
      have := pos a
      have := pos b
      rw [← sub_nonneg]
      ring_nf
      unfold root
      positivity

private theorem root_splice {d t : X → X → ℝ} (dn : ∀ x y, 0 ≤ d x y)
    (ds : ∀ x y, d x y = d y x) (dt : ∀ x y z, d x z ≤ d x y + d y z)
    (lo : ∀ x y, d x y ≤ t x y) (hi : ∀ x y, t x y ≤ 2 * d x y)
    {x y a b : X} (hx : root (t x y) ≤ root (t x a))
    (hy : root (t x y) ≤ root (t y b)) :
    root (d a b) + root (t x y) / 8 ≤ root (d x a) + root (d y b) := by
  have tn i j := (dn i j).trans (lo i j)
  have h₁ := pow_le_pow_left₀ (pos _) hx 4
  have h₂ := pow_le_pow_left₀ (pos _) hy 4
  rw [fourth (tn _ _), fourth (tn _ _)] at h₁ h₂
  have ht := dt a x b
  rw [ds a x] at ht
  rcases le_total (root (d y b)) (root (d x a)) with h | h
  · apply reserve (pos _) h (hy.trans (root_upper (dn _ _) (tn _ _) (hi _ _)))
    rw [fourth (dn _ _), fourth (dn _ _), fourth (dn _ _)]
    linarith [dt x y b, lo x y, hi y b]
  · rw [add_comm (root (d x a))]
    apply reserve (pos _) h (hx.trans (root_upper (dn _ _) (tn _ _) (hi _ _)))
    rw [fourth (dn _ _), fourth (dn _ _), fourth (dn _ _)]
    linarith [dt x y b, lo x y, hi x a]

/-- A compatible metric admitting a locally constant twofold approximation
gives the lengths needed for the pairing construction. -/
theorem ofLengths [TopologicalSpace X] {d t : X → X → ℝ} (dn : ∀ x y, 0 ≤ d x y)
    (dz : ∀ x y, d x y = 0 ↔ x = y) (ds : ∀ x y, d x y = d y x)
    (dt : ∀ x y z, d x z ≤ d x y + d y z) (ts : ∀ x y, t x y = t y x)
    (lo : ∀ x y, d x y ≤ t x y) (hi : ∀ x y, t x y ≤ 2 * d x y)
    (nb : ∀ x, (𝓝 x).HasBasis (fun r : ℝ ↦ 0 < r) (fun r ↦ {y | d x y < r}))
    (st : ∀ x y, x ≠ y → ∀ᶠ p : X × X in 𝓝 (x, y), t p.1 p.2 = t x y) :
    ∃ D : Gauge X, D.Fits := by
  have tn i j := (dn i j).trans (lo i j)
  have small (x : X) (U : Set X) (h : U ∈ 𝓝 x) :
      ∃ r, 0 < r ∧ ∀ y, root (d x y) ≤ r → y ∈ U := by
    obtain ⟨r, hr, hsub⟩ := (nb x).mem_iff.mp h
    refine ⟨root (r / 2), by unfold root; positivity, fun y hy ↦ hsub ?_⟩
    have := pow_le_pow_left₀ (pos _) hy 4
    rw [fourth (dn _ _), fourth (by positivity)] at this
    exact this.trans_lt (half_lt_self hr)
  refine ⟨{
    q := fun x y ↦ root (d x y)
    w := fun x y ↦ root (t x y)
    nonneg := fun _ _ ↦ pos _
    zero := ?_
    symm := fun x y ↦ congrArg root (ds x y)
    triangle := fun x y z ↦ root_triangle (dn _ _) (dn _ _) (dn _ _) (dt x y z)
    comm := fun x y ↦ congrArg root (ts x y)
    lower := fun x y ↦ Real.sqrt_le_sqrt (Real.sqrt_le_sqrt (lo x y))
    upper := fun x y ↦ root_upper (dn _ _) (tn _ _) (hi x y)
    splice := root_splice dn ds dt lo hi
    stable := ?_ }, ?_, ?_⟩
  · intro x y
    refine ⟨fun h ↦ (dz _ _).mp ?_, fun h ↦ ?_⟩
    · rw [← fourth (dn x y), h, zero_pow (by decide : 4 ≠ 0)]
    · simp [root, (dz _ _).mpr h]
  · intro x y hxy
    have h := st x y hxy
    rw [nhds_prod_eq] at h
    obtain ⟨U, hu, V, hv, hsub⟩ := mem_prod_iff.mp h
    obtain ⟨r, hr, hs⟩ := small x U hu
    obtain ⟨s, hs', ht⟩ := small y V hv
    exact ⟨min r s, lt_min hr hs', fun a b ha hb ↦ congrArg root
      (hsub (show (a, b) ∈ U ×ˢ V from ⟨hs a (le_min_iff.mp ha).1, ht b (le_min_iff.mp hb).2⟩))⟩
  · intro x r hr
    refine (nb x).mem_iff.mpr ⟨r ^ 4, by positivity, fun y hy ↦ ?_⟩
    change root (d x y) < r
    by_contra! h
    have := pow_le_pow_left₀ hr.le h 4
    rw [fourth (dn _ _)] at this
    exact this.not_gt hy
  · intro x U hu
    obtain ⟨r, hr, h⟩ := small x U hu
    exact ⟨r, hr, fun y hy ↦ h y hy.le⟩

end TopologyByExample.OpenProblems.Resolved.Pairing
