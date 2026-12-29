/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.ShortStep
public import TopologyByExample.Theorems.FixedPointCubical.Tent
import Mathlib.Tactic.Ring

/-!
# A shear confined to a neighbourhood of compact tracks

Clip the desired speed with a finite affine tent over the tracks.
Perform equal small steps with this common speed function. Its
invariance along the prescribed tracks makes the motion exact there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Sweep Cancellation
open scoped Topology

namespace Adjustment

variable {ι : Type*} [Fintype ι] {K O : Set (ι → ℝ)} {v : ι → ℝ}

/-- Realize a nonnegative finite affine shear on a compact set. The displacement
of other points is bounded along the same lines by the given speed. -/
theorem shear {a : (ι → ℝ) → ℝ} (ha : Continuous a) (hr : Rules univ a)
    (hp : ∀ x, 0 ≤ a x) (hi : ∀ x (t : ℝ), a (x + t • v) = a x)
    (hk : IsCompact K) (ho : IsOpen O)
    (ht : ∀ x ∈ K, ∀ t ∈ Icc 0 (a x), x + t • v ∈ O) :
    ∃ g : (ι → ℝ) ≃ₜ (ι → ℝ), Adjustment O g ∧
      ∀ x, ∃ t ∈ Icc 0 (a x), g x = x + t • v ∧ (x ∈ K → t = a x) := by
  obtain ⟨c, hc⟩ := (hk.image ha).bddAbove
  let T := {p : (ι → ℝ) × ℝ | p.1 ∈ K ∧ p.2 ∈ Icc 0 (a p.1)}
  have hc' (x) (hx : x ∈ K) : a x ≤ max 0 c :=
    le_max_of_le_right (hc (mem_image_of_mem _ hx))
  have hcT : IsCompact T := by
    refine (hk.prod (isCompact_Icc (a := 0) (b := max 0 c))).of_isClosed_subset
      ((hk.isClosed.preimage continuous_fst).inter ((isClosed_le continuous_const
        continuous_snd).inter (isClosed_le continuous_snd (ha.comp continuous_fst)))) ?_
    exact fun p h ↦ ⟨h.1, h.2.1, h.2.2.trans (hc' _ h.1)⟩
  obtain ⟨b, hb, hs, hb', ht', L, hl, hd, hz⟩ :=
    tent (hcT.image (show Continuous (fun p : (ι → ℝ) × ℝ ↦ p.1 + p.2 • v) by fun_prop))
      ho (image_subset_iff.mpr fun p h ↦ ht p.1 h.1 p.2 h.2) (le_max_left 0 c)
  let d (x) := min (a x) (b x)
  have hd' (x) : d x ∈ Icc 0 (a x) := ⟨le_min (hp x) (hb' x), min_le_left _ _⟩
  obtain ⟨n, hn, f, hf, he⟩ :=
    short_step ((ha.min hb).smul (continuous_const (y := v))) ((hr.minimum hs).scale v)
      hl hd (fun x hx ↦ by
        change min (a x) (b x) • v = 0
        rw [hz _ hx, min_eq_right (hp x), zero_smul])
  let r := (n : ℝ)⁻¹
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hpos : 0 ≤ r := (inv_pos.mpr hn').le
  have he' : (n : ℝ) * r = 1 := mul_inv_cancel₀ hn'.ne'
  suffices h : ∀ j : ℕ, j ≤ n → ∃ g : (ι → ℝ) ≃ₜ (ι → ℝ), Adjustment O g ∧
      ∀ x, ∃ t ∈ Icc 0 (j * r * a x), g x = x + t • v ∧
        (x ∈ K → t = j * r * a x) by
    simpa only [he', one_mul] using h n le_rfl
  intro j hj
  induction j with
  | zero =>
    exact ⟨Homeomorph.refl _, .refl _, fun x ↦ ⟨0, by simp, by simp, fun _ ↦ by simp⟩⟩
  | succ j ih =>
    have hj' := (Nat.le_succ j).trans hj
    obtain ⟨g, hg, hu⟩ := ih hj'
    refine ⟨g.trans f, hg.trans hf, fun x ↦ ?_⟩
    obtain ⟨t, ⟨ht₀, ht₁⟩, et, htk⟩ := hu x
    have ha' : a (g x) = a x := et ▸ hi _ _
    have e : ((j + 1 : ℕ) : ℝ) * r * a x = j * r * a x + r * a x := by
      push_cast
      ring
    refine ⟨t + r * d (g x), ⟨add_nonneg ht₀ (mul_nonneg hpos (hd' _).1), ?_⟩, ?_, ?_⟩
    · rw [e]
      exact add_le_add ht₁ (mul_le_mul_of_nonneg_left ((hd' _).2.trans_eq ha') hpos)
    · rw [Homeomorph.trans_apply, he]
      change g x + r • d (g x) • v = x + (t + r * d (g x)) • v
      rw [smul_smul, add_smul, ← add_assoc, ← et]
    · intro hx
      have hm : j * r ≤ 1 :=
        (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hj') hpos).trans_eq he'
      have hg' : (x, t) ∈ T :=
        ⟨hx, ht₀, ht₁.trans (mul_le_of_le_one_left (hp x) hm)⟩
      have hbg : a (g x) ≤ b (g x) := by
        rw [ha', et]
        exact (hc' x hx).trans (ht' _ (mem_image_of_mem _ hg'))
      rw [e, htk hx, show d (g x) = a x from (min_eq_left hbg).trans ha']

/-- Translate a compact set a fixed distance along parallel lines. -/
theorem displace (hk : IsCompact K) (ho : IsOpen O)
    (ht : ∀ x ∈ K, ∀ t ∈ Icc (0 : ℝ) 1, x + t • v ∈ O) :
    ∃ g : (ι → ℝ) ≃ₜ (ι → ℝ), Adjustment O g ∧
      (∀ x ∈ K, g x = x + v) ∧ ∀ x, ∃ t ∈ Icc (0 : ℝ) 1, g x = x + t • v := by
  obtain ⟨g, hg, hu⟩ := shear continuous_const (Rules.const _ 1)
    (fun _ ↦ zero_le_one) (fun _ _ ↦ rfl) hk ho ht
  refine ⟨g, hg, fun x hx ↦ ?_, fun x ↦ (hu x).imp fun _ h ↦ ⟨h.1, h.2.1⟩⟩
  obtain ⟨t, -, ht, h⟩ := hu x
  rw [ht, h hx, one_smul]

end Adjustment

end TopologyByExample.FixedPointIndex.Cubical
