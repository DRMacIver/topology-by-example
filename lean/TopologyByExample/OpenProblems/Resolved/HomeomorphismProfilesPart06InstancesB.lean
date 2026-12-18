/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Order.Filter.AtTopBot.Finset
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart06Engine

/-!
# `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart06InstancesB`

Concrete `BiHyperData` instances for `S₃ × ℤ` and `⨁ S₃`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov, and refactored for parallel compilation by Antigravity (Google's AI model)
working under the direction of David R. MacIver.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups

open TopologyByExample.Spaces TopologyByExample.OpenProblems.HomeomorphismProfiles

/-! #### Instance 4: `S₃ × ℤ` (`S3 × Multiplicative ℤ`) -/

/-- Internal helper `S3Z` for `AgyHomeoContactGroups`. -/
public abbrev S3Z := S3 × Multiplicative ℤ

/-- Internal helper `s3zSameFiber` for `AgyHomeoContactGroups`. -/
@[expose] public def s3zSameFiber (a b c : S3Z) : Prop :=
  a.1 = b.1 ∧ a.1 = c.1 ∧
  ∃ k : ℤ, ∃ d ∈ ({3, 7, 15, 31} : Finset ℤ),
    ({Multiplicative.toAdd a.2, Multiplicative.toAdd b.2, Multiplicative.toAdd c.2} : Finset ℤ) =
      {k, k + 1, k + d}

/-- Internal helper `s3zCross` for `AgyHomeoContactGroups`. -/
@[expose] public def s3zCross (a b c : S3Z) : Prop :=
  ∃ (π σ : S3) (k : ℤ), ∃ m ∈ ({100, 200, 400} : Finset ℤ),
    IsTransp σ ∧
    ({a, b, c} : Finset S3Z) =
      {(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
        (π, Multiplicative.ofAdd (k + m))}

/-- Internal helper `s3zTouch` for `AgyHomeoContactGroups`. -/
@[expose] public def s3zTouch (a b c : S3Z) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ (s3zSameFiber a b c ∨ s3zCross a b c)

public theorem s3zTouch_left (g a b c : S3Z) :
    s3zTouch (g * a) (g * b) (g * c) ↔ s3zTouch a b c := by
  have hsf : s3zSameFiber (g * a) (g * b) (g * c) ↔ s3zSameFiber a b c := by
    simp only [s3zSameFiber, Prod.fst_mul, Prod.snd_mul, toAdd_mul, mul_right_inj]
    constructor
    · rintro ⟨h1, h2, k, d, hd, heq⟩
      refine ⟨h1, h2, k - Multiplicative.toAdd g.2, d, hd, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (Multiplicative.toAdd g.2 + w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
    · rintro ⟨h1, h2, k, d, hd, heq⟩
      refine ⟨h1, h2, Multiplicative.toAdd g.2 + k, d, hd, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w - Multiplicative.toAdd g.2)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
  have hcr : s3zCross (g * a) (g * b) (g * c) ↔ s3zCross a b c := by
    constructor
    · rintro ⟨π, σ, k, m, hm, htr, heq⟩
      refine ⟨g.1⁻¹ * π, σ, k - Multiplicative.toAdd g.2, m, hm, htr, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (g * w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Z, g * w = p ↔ w = g⁻¹ * p := fun p ↦
        ⟨fun h ↦ by rw [← h, inv_mul_cancel_left], fun h ↦ by rw [h, mul_inv_cancel_left]⟩
      have h1 : g⁻¹ * (π, Multiplicative.ofAdd k) =
          (g.1⁻¹ * π, Multiplicative.ofAdd (k - Multiplicative.toAdd g.2)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg, add_comm]))
      have h2 : g⁻¹ * (π * σ, Multiplicative.ofAdd k) =
          (g.1⁻¹ * π * σ, Multiplicative.ofAdd (k - Multiplicative.toAdd g.2)) :=
        Prod.ext (mul_assoc _ _ _).symm
          (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg, add_comm]))
      have h3 : g⁻¹ * (π, Multiplicative.ofAdd (k + m)) =
          (g.1⁻¹ * π, Multiplicative.ofAdd (k - Multiplicative.toAdd g.2 + m)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp; omega))
      simpa only [hmul, inv_mul_cancel_left, h1, h2, h3] using hw
    · rintro ⟨π, σ, k, m, hm, htr, heq⟩
      refine ⟨g.1 * π, σ, Multiplicative.toAdd g.2 + k, m, hm, htr, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (g⁻¹ * w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Z, g⁻¹ * w = p ↔ w = g * p := fun p ↦
        ⟨fun h ↦ by rw [← h, mul_inv_cancel_left], fun h ↦ by rw [h, inv_mul_cancel_left]⟩
      have h1 : g * (π, Multiplicative.ofAdd k) =
          (g.1 * π, Multiplicative.ofAdd (Multiplicative.toAdd g.2 + k)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp))
      have h2 : g * (π * σ, Multiplicative.ofAdd k) =
          (g.1 * π * σ, Multiplicative.ofAdd (Multiplicative.toAdd g.2 + k)) :=
        Prod.ext (mul_assoc _ _ _).symm (Multiplicative.toAdd.injective (by simp))
      have h3 : g * (π, Multiplicative.ofAdd (k + m)) =
          (g.1 * π, Multiplicative.ofAdd (Multiplicative.toAdd g.2 + k + m)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp; omega))
      simpa only [hmul, h1, h2, h3] using hw
  simp only [s3zTouch, ne_eq, mul_right_inj, hsf, hcr]

public theorem s3zTouch_right (g a b c : S3Z) :
    s3zTouch (a * g) (b * g) (c * g) ↔ s3zTouch a b c := by
  have hsf : s3zSameFiber (a * g) (b * g) (c * g) ↔ s3zSameFiber a b c := by
    simp only [s3zSameFiber, Prod.fst_mul, Prod.snd_mul, toAdd_mul, mul_left_inj]
    constructor
    · rintro ⟨h1, h2, k, d, hd, heq⟩
      refine ⟨h1, h2, k - Multiplicative.toAdd g.2, d, hd, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w + Multiplicative.toAdd g.2)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
    · rintro ⟨h1, h2, k, d, hd, heq⟩
      refine ⟨h1, h2, k + Multiplicative.toAdd g.2, d, hd, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w - Multiplicative.toAdd g.2)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
  have hcr : s3zCross (a * g) (b * g) (c * g) ↔ s3zCross a b c := by
    constructor
    · rintro ⟨π, σ, k, m, hm, htr, heq⟩
      refine ⟨π * g.1⁻¹, g.1 * σ * g.1⁻¹, k - Multiplicative.toAdd g.2, m, hm, ?_, ?_⟩
      · simpa only [inv_inv] using (isTransp_conj g.1⁻¹ σ).mpr htr
      · ext w
        have hw := Finset.ext_iff.mp heq (w * g)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
        have hmul : ∀ p : S3Z, w * g = p ↔ w = p * g⁻¹ := fun p ↦
          ⟨fun h ↦ by rw [← h, mul_inv_cancel_right], fun h ↦ by rw [h, inv_mul_cancel_right]⟩
        have h1 : (π, Multiplicative.ofAdd k) * g⁻¹ =
            (π * g.1⁻¹, Multiplicative.ofAdd (k - Multiplicative.toAdd g.2)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg]))
        have h2 : (π * σ, Multiplicative.ofAdd k) * g⁻¹ =
            (π * g.1⁻¹ * (g.1 * σ * g.1⁻¹), Multiplicative.ofAdd (k - Multiplicative.toAdd g.2)) :=
          Prod.ext (by change π * σ * g.1⁻¹ = _; group)
            (Multiplicative.toAdd.injective (by simp [sub_eq_add_neg]))
        have h3 : (π, Multiplicative.ofAdd (k + m)) * g⁻¹ =
            (π * g.1⁻¹, Multiplicative.ofAdd (k - Multiplicative.toAdd g.2 + m)) :=
          Prod.ext rfl (Multiplicative.toAdd.injective (by simp; omega))
        simpa only [hmul, mul_inv_cancel_right, h1, h2, h3] using hw
    · rintro ⟨π, σ, k, m, hm, htr, heq⟩
      refine ⟨π * g.1, g.1⁻¹ * σ * g.1, k + Multiplicative.toAdd g.2, m, hm,
        (isTransp_conj g.1 σ).mpr htr, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w * g⁻¹)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Z, w * g⁻¹ = p ↔ w = p * g := fun p ↦
        ⟨fun h ↦ by rw [← h, inv_mul_cancel_right], fun h ↦ by rw [h, mul_inv_cancel_right]⟩
      have h1 : (π, Multiplicative.ofAdd k) * g =
          (π * g.1, Multiplicative.ofAdd (k + Multiplicative.toAdd g.2)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp))
      have h2 : (π * σ, Multiplicative.ofAdd k) * g =
          (π * g.1 * (g.1⁻¹ * σ * g.1), Multiplicative.ofAdd (k + Multiplicative.toAdd g.2)) :=
        Prod.ext (by change π * σ * g.1 = _; group)
          (Multiplicative.toAdd.injective (by simp))
      have h3 : (π, Multiplicative.ofAdd (k + m)) * g =
          (π * g.1, Multiplicative.ofAdd (k + Multiplicative.toAdd g.2 + m)) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simp; omega))
      simpa only [hmul, h1, h2, h3] using hw
  simp only [s3zTouch, ne_eq, mul_left_inj, hsf, hcr]

private theorem s3zTouch_z_diff {a b c : S3Z} (h : s3zTouch a b c) :
    |Multiplicative.toAdd b.2 - Multiplicative.toAdd a.2| ≤ 400 := by
  rcases h.2.2.2 with ⟨_, _, k, d, hd, heq⟩ | ⟨π, σ, k, m, hm, _, heq⟩
  · have ha : Multiplicative.toAdd a.2 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [
      Finset.mem_insert, EmbeddingLike.apply_eq_iff_eq, Finset.mem_singleton, true_or]
    have hb : Multiplicative.toAdd b.2 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [
        Finset.mem_insert, EmbeddingLike.apply_eq_iff_eq, Finset.mem_singleton, true_or, or_true]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hd ha hb
    rw [abs_le]
    rcases hd with rfl | rfl | rfl | rfl <;>
      rcases ha with h1 | h1 | h1 <;> rcases hb with h2 | h2 | h2 <;> omega
  · have ha : a ∈ ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
        (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [Finset.mem_insert,
            Finset.mem_singleton, true_or]
    have hb : b ∈ ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
        (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [Finset.mem_insert,
            Finset.mem_singleton, true_or, or_true]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm ha hb
    rw [abs_le]
    rcases hm with rfl | rfl | rfl <;>
      rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
      simp only [toAdd_ofAdd] <;> omega

private theorem s3z_deg_step1 (s : ℤ) (hs : s = 1 ∨ s = -1) :
    let S : Finset S3Z :=
      ({3, 7, 15, 31} : Finset ℤ).image fun d ↦
        ((1 : S3), Multiplicative.ofAdd (if s = 1 then d else d - 1))
    (∀ w, w ∈ S ↔ s3zTouch (1, Multiplicative.ofAdd 0) (1, Multiplicative.ofAdd s) w) ∧
      S.card = 4 := by
  intro S
  constructor
  · intro w
    constructor
    · intro hw
      obtain ⟨d, hd, rfl⟩ := Finset.mem_image.mp hw
      simp only [Finset.mem_insert, Finset.mem_singleton] at hd
      refine ⟨(by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
                  simp at this; rcases hs with rfl | rfl <;> omega),
              (by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
                  simp at this; rcases hs with rfl | rfl <;>
                    rcases hd with rfl | rfl | rfl | rfl <;>
                  simp at this),
              (by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
                  simp at this; rcases hs with rfl | rfl <;>
                    rcases hd with rfl | rfl | rfl | rfl <;>
                  simp at this),
              Or.inl ⟨rfl, rfl, if s = 1 then 0 else -1, d, by simp [hd], ?_⟩⟩
      rcases hs with rfl | rfl
      · simp only [ofAdd_zero, toAdd_one, toAdd_ofAdd, ↓reduceIte, zero_add]
      · simp only [toAdd_ofAdd, show (-1 : ℤ) ≠ 1 by decide, ite_false]
        ext z; simp only [Finset.mem_insert, Finset.mem_singleton]; omega
    · rintro ⟨_, hne2, hne3, hsf | hcr⟩
      · obtain ⟨_, hw1, k, d, hd, heq⟩ := hsf
        have h0 : (0 : ℤ) ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [ofAdd_zero,
            toAdd_one, toAdd_ofAdd, Finset.mem_insert, Finset.mem_singleton, true_or]
        have h1 : s ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [ofAdd_zero, toAdd_one,
            toAdd_ofAdd, Finset.mem_insert, Finset.mem_singleton, true_or, or_true]
        have hwz : Multiplicative.toAdd w.2 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [
            ofAdd_zero, toAdd_one, toAdd_ofAdd, Finset.mem_insert, toAdd_eq_zero,
            Finset.mem_singleton, or_true]
        have hkd : k + d ∈ ({(0 : ℤ), s, Multiplicative.toAdd w.2} : Finset ℤ) := heq.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at hd h0 h1 hwz hkd
        have hk : k = if s = 1 then 0 else -1 := by
          rcases hs with rfl | rfl <;> rcases hd with rfl | rfl | rfl | rfl <;>
            rcases h0 with h0 | h0 | h0 <;> rcases h1 with h1 | h1 | h1 <;> simp <;> omega
        have hwz_eq : Multiplicative.toAdd w.2 = if s = 1 then d else d - 1 := by
          have hwne0 : Multiplicative.toAdd w.2 ≠ 0 := fun h ↦
            hne2 (Prod.ext hw1 (Multiplicative.toAdd.injective (by simpa using h.symm)))
          have hwnes : Multiplicative.toAdd w.2 ≠ s := fun h ↦
            hne3 (Prod.ext hw1 (Multiplicative.toAdd.injective (by simpa using h.symm)))
          rcases hs with rfl | rfl <;> rcases hd with rfl | rfl | rfl | rfl <;>
            simp only [ite_true, show (-1 : ℤ) ≠ 1 by decide, ite_false] at hk ⊢ <;> omega
        refine Finset.mem_image.mpr ⟨d, by simp [hd], Prod.ext hw1 ?_⟩
        apply Multiplicative.toAdd.injective; simpa only [toAdd_ofAdd] using hwz_eq.symm
      · exfalso
        obtain ⟨π, σ, k, m, hm, _, heq⟩ := hcr
        have h0 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) ∈
            ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
              (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
                  Finset.mem_insert, Prod.mk.injEq, true_and, Finset.mem_singleton, true_or]
        have h1 : ((1 : S3), Multiplicative.ofAdd s) ∈
            ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
              (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
                  Finset.mem_insert, Prod.mk.injEq, ofAdd_eq_one, true_and, Finset.mem_singleton,
                  true_or, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hm h0 h1
        rcases hs with rfl | rfl <;> rcases hm with rfl | rfl | rfl <;>
          rcases h0 with ⟨_, h0⟩ | ⟨_, h0⟩ | ⟨_, h0⟩ <;>
          rcases h1 with ⟨_, h1⟩ | ⟨_, h1⟩ | ⟨_, h1⟩ <;>
          have h0' := congrArg Multiplicative.toAdd h0 <;>
          have h1' := congrArg Multiplicative.toAdd h1 <;>
          simp only [toAdd_ofAdd] at h0' h1' <;> omega
  · rcases hs with rfl | rfl <;> decide

private theorem s3z_deg_transp {σ : S3} (hσ : IsTransp σ) :
    let S : Finset S3Z :=
      (({100, 200, 400} : Finset ℤ).image fun m ↦ ((1 : S3), Multiplicative.ofAdd m)) ∪
      (({100, 200, 400} : Finset ℤ).image fun m ↦ (σ, Multiplicative.ofAdd m))
    (∀ w, w ∈ S ↔ s3zTouch (1, Multiplicative.ofAdd 0) (σ, Multiplicative.ofAdd 0) w) ∧
      S.card = 6 := by
  intro S
  have hσ1 : σ ≠ 1 := hσ.1
  have hσσ : σ * σ = 1 := hσ.2
  constructor
  · intro w
    constructor
    · intro hw
      rcases Finset.mem_union.mp hw with h1 | h2
      · obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp h1
        have hm0 : m ≠ 0 := by simp only [Finset.mem_insert, Finset.mem_singleton] at hm; omega
        refine ⟨by simp [hσ1.symm],
          (by intro h; exact hm0
                (by simpa using (congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h).symm)),
          by simp [hσ1], Or.inr ⟨1, σ, 0, m, hm, hσ, by simp⟩⟩
      · obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp h2
        have hm0 : m ≠ 0 := by simp only [Finset.mem_insert, Finset.mem_singleton] at hm; omega
        refine ⟨by simp [hσ1.symm], by simp [hσ1.symm],
          (by intro h; exact hm0
                (by simpa using (congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h).symm)),
          Or.inr ⟨σ, σ, 0, m, hm, hσ, ?_⟩⟩
        rw [hσσ, zero_add, Finset.insert_comm]
    · rintro ⟨_, hne2, hne3, hsf | hcr⟩
      · exact (hσ1 hsf.1.symm).elim
      · obtain ⟨π, σ', k, m, hm, htr', heq⟩ := hcr
        have h0 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) ∈
            ({(π, Multiplicative.ofAdd k), (π * σ', Multiplicative.ofAdd k),
              (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
                  Finset.mem_insert, Prod.mk.injEq, and_true, Finset.mem_singleton, true_or]
        have h1 : (σ, Multiplicative.ofAdd (0 : ℤ)) ∈
            ({(π, Multiplicative.ofAdd k), (π * σ', Multiplicative.ofAdd k),
              (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
                  Finset.mem_insert, Prod.mk.injEq, and_true, Finset.mem_singleton, true_or,
                  or_true]
        have h3 : (π, Multiplicative.ofAdd (k + m)) ∈
            ({((1 : S3), Multiplicative.ofAdd (0 : ℤ)), (σ, Multiplicative.ofAdd 0), w} :
              Finset S3Z) := heq.symm ▸ by simp only [ofAdd_add, Finset.mem_insert, Prod.mk.injEq,
                  mul_eq_left, ofAdd_eq_one, true_and, left_eq_mul, Finset.mem_singleton, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hm h0 h1
        have hm0 : m ≠ 0 := by rcases hm with rfl | rfl | rfl <;> omega
        have hk0 : k = 0 ∧ (π = 1 ∨ π = σ) := by
          rcases h0 with ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ <;>
          rcases h1 with ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩
          all_goals
            have hz0' := congrArg Multiplicative.toAdd hz0
            have hz1' := congrArg Multiplicative.toAdd hz1
            simp only [toAdd_ofAdd] at hz0' hz1'
          · exact absurd (hp1.trans hp0.symm) hσ1
          · exact ⟨hz0'.symm, Or.inl hp0.symm⟩
          · omega
          · exact ⟨hz1'.symm, Or.inr hp1.symm⟩
          · exact absurd (hp1.trans hp0.symm) hσ1
          · omega
          · omega
          · omega
          · exact absurd (hp1.trans hp0.symm) hσ1
        obtain ⟨rfl, hπ⟩ := hk0
        rcases hπ with hπ | hπ
        · subst hπ
          have hw : w = (1, Multiplicative.ofAdd m) := by
            simp only [Finset.mem_insert, Finset.mem_singleton, zero_add] at h3
            rcases h3 with h3 | h3 | h3
            · exact absurd (by simpa using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h3) hm0
            · exact absurd (by simpa using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h3) hm0
            · exact h3.symm
          exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨m, by simp [hm], hw.symm⟩)
        · rw [hπ] at h3
          have hw : w = (σ, Multiplicative.ofAdd m) := by
            simp only [Finset.mem_insert, Finset.mem_singleton, zero_add] at h3
            rcases h3 with h3 | h3 | h3
            · exact absurd (by simpa using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h3) hm0
            · exact absurd (by simpa using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h3) hm0
            · exact h3.symm
          exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨m, by simp [hm], hw.symm⟩)
  · have hdisj : Disjoint
        (({100, 200, 400} : Finset ℤ).image fun m ↦ ((1 : S3), Multiplicative.ofAdd m))
        (({100, 200, 400} : Finset ℤ).image fun m ↦ (σ, Multiplicative.ofAdd m)) := by
      rw [Finset.disjoint_left]
      intro x hx1 hx2
      obtain ⟨m₁, _, rfl⟩ := Finset.mem_image.mp hx1
      obtain ⟨m₂, _, h2⟩ := Finset.mem_image.mp hx2
      exact hσ1 (congrArg Prod.fst h2)
    have hc1 : (({100, 200, 400} : Finset ℤ).image fun m ↦
        ((1 : S3), Multiplicative.ofAdd m)).card = 3 := by
      rw [Finset.card_image_of_injOn (fun a _ b _ h ↦ by
        simpa only [toAdd_ofAdd] using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h)]; decide
    have hc2 : (({100, 200, 400} : Finset ℤ).image fun m ↦
        (σ, Multiplicative.ofAdd m)).card = 3 := by
      rw [Finset.card_image_of_injOn (fun a _ b _ h ↦ by
        simpa only [toAdd_ofAdd] using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h)]; decide
    rw [Finset.card_union_of_disjoint hdisj, hc1, hc2]

private theorem s3z_cross_mem_100 {v w : S3Z} (hv_fst : v.1 = 1)
    (hn0 : Multiplicative.toAdd v.2 ≠ 0)
    (hcr : s3zCross ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) v w) :
    Multiplicative.toAdd v.2 ∈ ({100, -100, 200, -200, 400, -400} : Finset ℤ) := by
  obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
  have hv_mk : v = (v.1, v.2) := Prod.ext rfl rfl
  have h0 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) ∈
      ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
        (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
            Finset.mem_insert, Finset.mem_singleton, true_or]
  have hv' : (v.1, v.2) ∈ ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
        (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := hv_mk ▸ (heq ▸ by simp)
  simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hm h0 hv' ⊢
  rcases h0 with ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ <;>
  rcases hv' with ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩
  all_goals
    have hz0' := congrArg Multiplicative.toAdd hz0
    have hz1' := congrArg Multiplicative.toAdd hz1
    simp only [toAdd_ofAdd] at hz0' hz1'
  · omega
  · exact (htr.1 (by rw [hv_fst, ← hp0] at hp1; simpa only [one_mul] using hp1.symm)).elim
  · rcases hm with rfl | rfl | rfl <;> omega
  · exact (htr.1 (by rw [hv_fst] at hp1; rw [← hp1] at hp0; simpa using hp0.symm)).elim
  · omega
  · exact (htr.1 (by rw [hv_fst] at hp1; rw [← hp1] at hp0; simpa using hp0.symm)).elim
  · rcases hm with rfl | rfl | rfl <;> omega
  · exact (htr.1 (by rw [hv_fst, ← hp0] at hp1; simpa only [one_mul] using hp1.symm)).elim
  · omega

private theorem s3z_deg_other {v : S3Z}
    (hv0 : v ≠ (1, Multiplicative.ofAdd 0))
    (hv1 : v ≠ (1, Multiplicative.ofAdd 1))
    (hv2 : v ≠ (1, Multiplicative.ofAdd (-1)))
    (hv3 : ¬(IsTransp v.1 ∧ Multiplicative.toAdd v.2 = 0)) :
    ∃ T : Finset S3Z,
      (∀ w, s3zTouch (1, Multiplicative.ofAdd 0) v w → w ∈ T) ∧ T.card ≤ 3 := by
  by_cases hv_fst : v.1 = 1
  · let n := Multiplicative.toAdd v.2
    have hn0 : n ≠ 0 := fun h ↦ hv0 (Prod.ext hv_fst (Multiplicative.toAdd.injective h))
    have hn1 : n ≠ 1 := fun h ↦ hv1 (Prod.ext hv_fst (Multiplicative.toAdd.injective h))
    have hnm1 : n ≠ -1 := fun h ↦ hv2 (Prod.ext hv_fst (Multiplicative.toAdd.injective h))
    by_cases hcr_case : n ∈ ({100, -100, 200, -200, 400, -400} : Finset ℤ)
    · let T : Finset S3Z := (Finset.univ.filter IsTransp).image fun σ ↦
        (σ, Multiplicative.ofAdd (if 0 < n then (0 : ℤ) else n))
      refine ⟨T, ?_, ?_⟩
      · rintro w ⟨_, _, _, hsf | hcr⟩
        · exfalso
          obtain ⟨_, _, k, d, hd, heq⟩ := hsf
          have h0 : (0 : ℤ) ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [ofAdd_zero,
              toAdd_one, Finset.mem_insert, Finset.mem_singleton, true_or]
          have hvn : n ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [ofAdd_zero,
              toAdd_one, Finset.mem_insert, toAdd_eq_zero, Finset.mem_singleton,
              EmbeddingLike.apply_eq_iff_eq, true_or, or_true, n]
          simp only [Finset.mem_insert, Finset.mem_singleton] at hd h0 hvn hcr_case
          rcases hcr_case with h | h | h | h | h | h <;>
            rcases hd with rfl | rfl | rfl | rfl <;>
            rcases h0 with h0 | h0 | h0 <;> rcases hvn with h1 | h1 | h1 <;> omega
        · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
          have hv_mk : v = (v.1, v.2) := Prod.ext rfl rfl
          have h0 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) ∈
              ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
                (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
                    Finset.mem_insert, Finset.mem_singleton, true_or]
          have hv' : (v.1, v.2) ∈ ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
                (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := hv_mk ▸ (heq ▸ by simp)
          have hB : (π * σ, Multiplicative.ofAdd k) ∈
              ({((1 : S3), Multiplicative.ofAdd (0 : ℤ)), (v.1, v.2), w} : Finset S3Z) :=
            hv_mk ▸ (heq.symm ▸ by simp)
          simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hm h0 hv' hB
          have hπk : π = 1 ∧ k = (if 0 < n then 0 else n) := by
            rcases h0 with ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ <;>
            rcases hv' with ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩
            all_goals
              have hz0' := congrArg Multiplicative.toAdd hz0
              have hz1' := congrArg Multiplicative.toAdd hz1
              simp only [toAdd_ofAdd] at hz0' hz1'
            · omega
            · exact absurd (by rw [hv_fst, ← hp0] at hp1; simpa only [one_mul] using hp1.symm) htr.1
            · refine ⟨hp0.symm, ?_⟩
              have hnm : n = m := by change Multiplicative.toAdd v.2 = m; omega
              have hpos : 0 < n := by rcases hm with rfl | rfl | rfl <;> omega
              simp only [hz0'.symm, hpos, ↓reduceIte]
            · exact absurd
                (by rw [hv_fst] at hp1; rw [← hp1] at hp0; simpa using hp0.symm : σ = 1) htr.1
            · omega
            · exact absurd
                (by rw [hv_fst] at hp1; rw [← hp1] at hp0; simpa using hp0.symm : σ = 1) htr.1
            · refine ⟨hp1.symm.trans hv_fst, ?_⟩
              have hnm : n = -m := by change Multiplicative.toAdd v.2 = -m; omega
              have hneg : ¬(0 < n) := by rcases hm with rfl | rfl | rfl <;> omega
              rw [ite_eq_right_iff.mpr fun h ↦ (hneg h).elim]
              exact hz1'.symm
            · exact absurd (by rw [hv_fst, ← hp0] at hp1; simpa only [one_mul] using hp1.symm) htr.1
            · omega
          obtain ⟨rfl, hk⟩ := hπk
          have hw : w = (σ, Multiplicative.ofAdd k) := by
            rcases hB with ⟨h1, _⟩ | ⟨h1, _⟩ | h3
            · exact absurd (by simpa only [one_mul] using h1) htr.1
            · exact absurd (by rw [hv_fst] at h1; simpa only [one_mul] using h1) htr.1
            · simpa only [one_mul] using h3.symm
          exact Finset.mem_image.mpr ⟨σ, Finset.mem_filter.mpr ⟨Finset.mem_univ _, htr⟩,
            by rw [hw, hk]⟩
      · calc T.card ≤ (Finset.univ.filter IsTransp).card := Finset.card_image_le
          _ = 3 := isTransp_card
    · by_cases hex : ∃ w, s3zTouch (1, Multiplicative.ofAdd 0) v w
      · obtain ⟨w₀, _, _, _, hsf₀ | hcr₀⟩ := hex
        · obtain ⟨_, hw₀1, k₀, d₀, hd₀, heq₀⟩ := hsf₀
          refine ⟨{w₀}, ?_, by simp only [Finset.card_singleton, Nat.one_le_ofNat]⟩
          rintro w ⟨_, hne2, hne3, hsf | hcr⟩
          · obtain ⟨_, hw1, k, d, hd, heq⟩ := hsf
            have hdet : ∀ (k' d' : ℤ), d' ∈ ({3, 7, 15, 31} : Finset ℤ) →
                (0 : ℤ) ∈ ({k', k' + 1, k' + d'} : Finset ℤ) →
                n ∈ ({k', k' + 1, k' + d'} : Finset ℤ) →
                (d' = if |n| ≤ 3 then 3 else if |n| ≤ 7 then 7 else if |n| ≤ 15 then 15 else 31) ∧
                (k' = if 0 < n then (if n = d' then 0 else -1) else -d') := by
              intro k' d' hd' h0' hn'
              simp only [Finset.mem_insert, Finset.mem_singleton] at hd' h0' hn'
              rcases hd' with rfl | rfl | rfl | rfl <;>
                rcases h0' with h0' | h0' | h0' <;> rcases hn' with hn' | hn' | hn'
              all_goals
                first
                | omega
                | (have h1 : n = 2 ∨ n = 3 ∨ n = -2 ∨ n = -3 ∨ n = 6 ∨ n = 7 ∨ n = -6 ∨ n = -7 ∨
                      n = 14 ∨ n = 15 ∨ n = -14 ∨ n = -15 ∨ n = 30 ∨ n = 31 ∨ n = -30 ∨ n = -31 :=
                    by omega
                   rcases h1 with h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 | h1 |
                     h1 | h1 | h1 | h1 | h1 | h1
                   all_goals first | omega | (rw [h1] at *; refine ⟨by decide, by simp; omega⟩))
            have hdet0 := hdet k₀ d₀ hd₀ (heq₀ ▸ by simp) (heq₀ ▸ by simp [n])
            have hdet1 := hdet k d hd (heq ▸ by simp) (heq ▸ by simp [n])
            have hd_eq : d = d₀ := hdet1.1.trans hdet0.1.symm
            subst hd_eq
            have hk_eq : k = k₀ := hdet1.2.trans hdet0.2.symm
            subst hk_eq
            have heq_w : ({(0 : ℤ), n, Multiplicative.toAdd w.2} : Finset ℤ) =
                {0, n, Multiplicative.toAdd w₀.2} := by
              simpa only [ofAdd_zero, toAdd_one] using heq.trans heq₀.symm
            have hmem : Multiplicative.toAdd w.2 ∈
                ({(0 : ℤ), n, Multiplicative.toAdd w₀.2} : Finset ℤ) :=
              heq_w ▸ by simp only [Finset.mem_insert, toAdd_eq_zero, Finset.mem_singleton, or_true]
            simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
            have hwne0 : Multiplicative.toAdd w.2 ≠ 0 := fun h ↦
              hne2 (Prod.ext hw1 (Multiplicative.toAdd.injective (by simpa using h.symm)))
            have hwnen : Multiplicative.toAdd w.2 ≠ n := fun h ↦
              hne3 (Prod.ext (hv_fst.trans hw1)
                (Multiplicative.toAdd.injective (by simpa [n] using h.symm)))
            have hw2 : w.2 = w₀.2 := Multiplicative.toAdd.injective (by omega)
            exact Finset.mem_singleton.mpr (Prod.ext (hw1.symm.trans hw₀1) hw2)
          · exact (hcr_case (s3z_cross_mem_100 hv_fst hn0 hcr)).elim
        · exact (hcr_case (s3z_cross_mem_100 hv_fst hn0 hcr₀)).elim
      · exact ⟨∅, fun w hw ↦ (hex ⟨w, hw⟩).elim, by simp only [Finset.card_empty, zero_le]⟩
  · refine ⟨{(v.1, Multiplicative.ofAdd 0), (1, v.2)}, ?_,
      le_trans Finset.card_le_two (by decide)⟩
    rintro w ⟨_, _, _, hsf | hcr⟩
    · exact (hv_fst hsf.1.symm).elim
    · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
      have hv_mk : v = (v.1, v.2) := Prod.ext rfl rfl
      have h0 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) ∈
          ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
            (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := heq ▸ by simp only [ofAdd_zero,
                Finset.mem_insert, Finset.mem_singleton, true_or]
      have hv' : (v.1, v.2) ∈ ({(π, Multiplicative.ofAdd k), (π * σ, Multiplicative.ofAdd k),
            (π, Multiplicative.ofAdd (k + m))} : Finset S3Z) := hv_mk ▸ (heq ▸ by simp)
      have hA : (π, Multiplicative.ofAdd k) ∈
          ({((1 : S3), Multiplicative.ofAdd (0 : ℤ)), (v.1, v.2), w} : Finset S3Z) :=
        hv_mk ▸ (heq.symm ▸ by simp)
      simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hm h0 hv' hA
      have hm0 : m ≠ 0 := by rcases hm with rfl | rfl | rfl <;> omega
      rcases h0 with ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ | ⟨hp0, hz0⟩ <;>
      rcases hv' with ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩ | ⟨hp1, hz1⟩
      all_goals
        have hz0' := congrArg Multiplicative.toAdd hz0
        have hz1' := congrArg Multiplicative.toAdd hz1
        simp only [toAdd_ofAdd] at hz0' hz1'
      · exact absurd (hp1.trans hp0.symm) hv_fst
      · exfalso
        have hσ : v.1 = σ := by rw [hp1, ← hp0, one_mul]
        exact hv3 ⟨hσ ▸ htr, by omega⟩
      · exact absurd (hp1.trans hp0.symm) hv_fst
      · exfalso
        have hσ : v.1 = σ := by
          have : π * σ = 1 := hp0.symm
          have hinv : π = σ := by
            have := congrArg (fun x ↦ x * σ) this
            simpa only [mul_assoc, htr.2, mul_one, one_mul] using this
          exact hp1.trans hinv
        exact hv3 ⟨hσ ▸ htr, by omega⟩
      · exact absurd (hp1.trans hp0.symm) hv_fst
      · have hπ : π = v.1 := hp1.symm
        have hk : k = 0 := hz0'.symm
        have hwa : w = (v.1, Multiplicative.ofAdd 0) := by
          rcases hA with ⟨h1, h2⟩ | ⟨h1, h2⟩ | h3
          · exact absurd (h1.symm.trans hπ).symm hv_fst
          · have : Multiplicative.toAdd v.2 = 0 := by
              rw [← hk]; exact (congrArg Multiplicative.toAdd h2).symm.trans (by simp)
            omega
          · rw [← h3, hπ, hk]
        simp only [ofAdd_zero, hwa, Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq, true_or]
      · exact absurd (hp1.trans hp0.symm) hv_fst
      · have hπ : π = 1 := hp0.symm
        have hk : Multiplicative.ofAdd k = v.2 := hz1.symm
        have hwa : w = (1, v.2) := by
          rcases hA with ⟨h1, h2⟩ | ⟨h1, h2⟩ | h3
          · have : k = 0 := by simpa only [toAdd_ofAdd, ofAdd_zero,
              toAdd_one] using congrArg Multiplicative.toAdd h2
            omega
          · exact absurd (h1.symm.trans hπ) hv_fst
          · rw [← h3, hπ, hk]
        simp only [ofAdd_zero, hwa, Finset.mem_insert, Prod.mk.injEq, Finset.mem_singleton, or_true]
      · exact absurd (hp1.trans hp0.symm) hv_fst

private theorem int_inj_step_lin {ψ : ℤ → ℤ} (hψ0 : ψ 0 = 0)
    (hψ_step : ∀ m : ℤ, |ψ (m + 1) - ψ m| = 1) (hψ_inj : Function.Injective ψ) :
    (∀ n : ℤ, ψ n = n) ∨ (∀ n : ℤ, ψ n = -n) := by
  have h1 : ψ 1 = 1 ∨ ψ 1 = -1 := by
    have := hψ_step 0; rw [zero_add, hψ0, sub_zero, abs_eq (by omega : (0 : ℤ) ≤ 1)] at this
    exact this
  have hpos : ∀ s : ℤ, (s = 1 ∨ s = -1) → ψ 1 = s → ∀ n : ℤ, ψ n = s * n := by
    intro s hs hψ1
    have hstep_r : ∀ m : ℤ, ψ m = s * m → ψ (m - 1) = s * (m - 1) →
        ψ (m + 1) = s * (m + 1) := by
      intro m hm hnm1
      have ha := (abs_eq (by omega : (0 : ℤ) ≤ 1)).mp (hψ_step m)
      have hne : ψ (m + 1) ≠ ψ (m - 1) := hψ_inj.ne (by omega)
      rcases hs with rfl | rfl <;> omega
    have hstep_l : ∀ m : ℤ, ψ m = s * m → ψ (m + 1) = s * (m + 1) →
        ψ (m - 1) = s * (m - 1) := by
      intro m hm hnp1
      have ha := (abs_eq (by omega : (0 : ℤ) ≤ 1)).mp (hψ_step (m - 1))
      have hsub : m - 1 + 1 = m := by omega
      rw [hsub] at ha
      have hne : ψ (m - 1) ≠ ψ (m + 1) := hψ_inj.ne (by omega)
      rcases hs with rfl | rfl <;> omega
    have hnat : ∀ k : ℕ, ψ (k : ℤ) = s * (k : ℤ) ∧
        ψ ((k + 1 : ℕ) : ℤ) = s * ((k + 1 : ℕ) : ℤ) := by
      intro k
      induction k with
      | zero => exact ⟨by simpa using hψ0, by simpa using hψ1⟩
      | succ k ih =>
        refine ⟨ih.2, ?_⟩
        have := hstep_r ((k + 1 : ℕ) : ℤ) ih.2 (by simpa using ih.1)
        push_cast at this ⊢; exact this
    have hm1 : ψ (-1) = s * (-1) := hstep_l 0 (by simpa using hψ0) (by simpa using hψ1)
    have hneg : ∀ k : ℕ, ψ (-(k : ℤ)) = s * (-(k : ℤ)) ∧
        ψ (-((k + 1 : ℕ) : ℤ)) = s * (-((k + 1 : ℕ) : ℤ)) := by
      intro k
      induction k with
      | zero => exact ⟨by simpa using hψ0, by simpa using hm1⟩
      | succ k ih =>
        refine ⟨ih.2, ?_⟩
        have := hstep_l (-((k + 1 : ℕ) : ℤ)) ih.2 (by
          have heq : -((k + 1 : ℕ) : ℤ) + 1 = -(k : ℤ) := by omega
          rw [heq]; exact ih.1)
        have heq : -((k + 1 : ℕ) : ℤ) - 1 = -((k + 2 : ℕ) : ℤ) := by omega
        rwa [heq] at this
    intro n
    cases n with
    | ofNat k => exact (hnat k).1
    | negSucc k =>
      have heq : Int.negSucc k = -((k + 1 : ℕ) : ℤ) := by omega
      rw [heq]; exact (hneg k).2
  rcases h1 with h1 | h1
  · exact Or.inl fun n ↦ by simpa only [one_mul] using hpos 1 (Or.inl rfl) h1 n
  · exact Or.inr fun n ↦ by simpa using hpos (-1) (Or.inr rfl) h1 n

private theorem s3zTouch_step1 (f : S3Z ≃ S3Z)
    (hf : ∀ a b c, s3zTouch (f a) (f b) (f c) ↔ s3zTouch a b c)
    (x : S3Z) (s : ℤ) (hs : s = 1 ∨ s = -1) :
    (f (x * (1, Multiplicative.ofAdd s))).1 = (f x).1 ∧
    |Multiplicative.toAdd (f (x * (1, Multiplicative.ofAdd s))).2 -
      Multiplicative.toAdd (f x).2| = 1 := by
  let φ : S3Z ≃ S3Z := (Equiv.mulLeft x).trans (f.trans (Equiv.mulLeft (f x)⁻¹))
  have hφ : ∀ a b c, s3zTouch (φ a) (φ b) (φ c) ↔ s3zTouch a b c := fun a b c ↦ by
    change s3zTouch ((f x)⁻¹ * f (x * a)) ((f x)⁻¹ * f (x * b)) ((f x)⁻¹ * f (x * c)) ↔ _
    rw [s3zTouch_left, hf, s3zTouch_left]
  have hφ1 : φ (1, Multiplicative.ofAdd 0) = (1, Multiplicative.ofAdd 0) := by
    change (f x)⁻¹ * f (x * 1) = 1; simp only [mul_one, inv_mul_cancel]
  set v := φ (1, Multiplicative.ofAdd s)
  have hv0 : v ≠ (1, Multiplicative.ofAdd 0) := by
    rw [← hφ1]; exact φ.injective.ne fun h ↦ by
      have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
      simp only [toAdd_ofAdd] at this; rcases hs with rfl | rfl <;> omega
  have hv_or : v = (1, Multiplicative.ofAdd 1) ∨ v = (1, Multiplicative.ofAdd (-1)) := by
    by_contra hnot
    push Not at hnot
    obtain ⟨hneq1, hneq2⟩ := hnot
    by_cases htr : IsTransp v.1 ∧ Multiplicative.toAdd v.2 = 0
    · have hv_eq : v = (v.1, Multiplicative.ofAdd 0) :=
        Prod.ext rfl (Multiplicative.toAdd.injective (by simpa using htr.2))
      obtain ⟨hS4, hc4⟩ := s3z_deg_step1 s hs
      obtain ⟨hS6, hc6⟩ := s3z_deg_transp htr.1
      have h46 : 4 = 6 := by
        rw [← hc4, ← hc6]
        exact card_witness_eq φ hφ hS4 fun w ↦ by
          rw [hφ1, show φ (1, Multiplicative.ofAdd s) = v from rfl, hv_eq]; exact hS6 w
      omega
    · obtain ⟨T, hT, hTle⟩ := s3z_deg_other hv0 hneq1 hneq2 htr
      obtain ⟨hS4, hc4⟩ := s3z_deg_step1 s hs
      exact not_card_witness_le φ hφ (fun w hw ↦ (hS4 w).mp hw)
        (fun w hw ↦ hT w (by rw [← hφ1]; exact hw)) (by omega)
  have hv_def : (f x)⁻¹ * f (x * (1, Multiplicative.ofAdd s)) = v := rfl
  rcases hv_or with hv_eq | hv_eq
  · rw [hv_eq] at hv_def
    have h1 := congrArg Prod.fst hv_def
    have h2 := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) hv_def
    simp only [Prod.fst_mul, Prod.fst_inv, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv,
      toAdd_ofAdd] at h1 h2
    refine ⟨by have := congrArg (fun a ↦ (f x).1 * a) h1; simpa using this, ?_⟩
    have : Multiplicative.toAdd (f (x * (1, Multiplicative.ofAdd s))).2 -
        Multiplicative.toAdd (f x).2 = 1 := by omega
    rw [this]; decide
  · rw [hv_eq] at hv_def
    have h1 := congrArg Prod.fst hv_def
    have h2 := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) hv_def
    simp only [Prod.fst_mul, Prod.fst_inv, Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv,
      toAdd_ofAdd] at h1 h2
    refine ⟨by have := congrArg (fun a ↦ (f x).1 * a) h1; simpa using this, ?_⟩
    have : Multiplicative.toAdd (f (x * (1, Multiplicative.ofAdd s))).2 -
        Multiplicative.toAdd (f x).2 = -1 := by omega
    rw [this]; decide

private theorem s3zTouch_fiber_map (f : S3Z ≃ S3Z)
    (hf : ∀ a b c, s3zTouch (f a) (f b) (f c) ↔ s3zTouch a b c)
    (hf1 : f 1 = 1) :
    ∀ (π : S3) (n : ℤ), f (π, Multiplicative.ofAdd n) =
      ((f (π, Multiplicative.ofAdd 0)).1, Multiplicative.ofAdd n) := by
  have hstep1 := s3zTouch_step1 f hf
  have htr_step : ∀ x : S3Z, ∀ σ : S3, IsTransp σ →
      Multiplicative.toAdd (f (x * (σ, Multiplicative.ofAdd 0))).2 =
        Multiplicative.toAdd (f x).2 := by
    intro x σ hσ
    let φ : S3Z ≃ S3Z := (Equiv.mulLeft x).trans (f.trans (Equiv.mulLeft (f x)⁻¹))
    have hφ : ∀ a b c, s3zTouch (φ a) (φ b) (φ c) ↔ s3zTouch a b c := fun a b c ↦ by
      change s3zTouch ((f x)⁻¹ * f (x * a)) ((f x)⁻¹ * f (x * b)) ((f x)⁻¹ * f (x * c)) ↔ _
      rw [s3zTouch_left, hf, s3zTouch_left]
    have hφ1 : φ (1, Multiplicative.ofAdd 0) = (1, Multiplicative.ofAdd 0) := by
      change (f x)⁻¹ * f (x * 1) = 1; simp only [mul_one, inv_mul_cancel]
    set v := φ (σ, Multiplicative.ofAdd 0)
    have hv0 : v ≠ (1, Multiplicative.ofAdd 0) := by
      rw [← hφ1]; exact φ.injective.ne fun h ↦ hσ.1 (congrArg Prod.fst h)
    have htr_v : IsTransp v.1 ∧ Multiplicative.toAdd v.2 = 0 := by
      by_contra hnot
      by_cases hv1 : v = (1, Multiplicative.ofAdd 1)
      · obtain ⟨hS6, hc6⟩ := s3z_deg_transp hσ
        obtain ⟨hS4, hc4⟩ := s3z_deg_step1 1 (Or.inl rfl)
        have h64 : 6 = 4 := by
          rw [← hc6, ← hc4]
          exact card_witness_eq φ hφ hS6 fun w ↦ by
            rw [hφ1, show φ (σ, Multiplicative.ofAdd 0) = v from rfl, hv1]; exact hS4 w
        omega
      · by_cases hv2 : v = (1, Multiplicative.ofAdd (-1))
        · obtain ⟨hS6, hc6⟩ := s3z_deg_transp hσ
          obtain ⟨hS4, hc4⟩ := s3z_deg_step1 (-1) (Or.inr rfl)
          have h64 : 6 = 4 := by
            rw [← hc6, ← hc4]
            exact card_witness_eq φ hφ hS6 fun w ↦ by
              rw [hφ1, show φ (σ, Multiplicative.ofAdd 0) = v from rfl, hv2]; exact hS4 w
          omega
        · obtain ⟨T, hT, hTle⟩ := s3z_deg_other hv0 hv1 hv2 hnot
          obtain ⟨hS6, hc6⟩ := s3z_deg_transp hσ
          exact not_card_witness_le φ hφ (fun w hw ↦ (hS6 w).mp hw)
            (fun w hw ↦ hT w (by rw [← hφ1]; exact hw)) (by omega)
    have h2 : Multiplicative.toAdd ((f x)⁻¹ * f (x * (σ, Multiplicative.ofAdd 0))).2 = 0 := htr_v.2
    simp only [Prod.snd_mul, Prod.snd_inv, toAdd_mul, toAdd_inv] at h2
    omega
  have hfst_const : ∀ (π : S3) (n : ℤ),
      (f (π, Multiplicative.ofAdd n)).1 = (f (π, Multiplicative.ofAdd 0)).1 := by
    intro π n
    induction n using Int.induction_on with
    | zero => rfl
    | succ k ih =>
      have h := (hstep1 (π, Multiplicative.ofAdd (k : ℤ)) 1 (Or.inl rfl)).1
      simpa only [ofAdd_zero, Prod.mk_mul_mk, mul_one, ← ofAdd_add] using h.trans ih
    | pred k ih =>
      have h := (hstep1 (π, Multiplicative.ofAdd (-(k : ℤ))) (-1) (Or.inr rfl)).1
      have hmul : (π, Multiplicative.ofAdd (-(k : ℤ))) * (1, Multiplicative.ofAdd (-1)) =
          (π, Multiplicative.ofAdd (-(k : ℤ) - 1)) := by
        ext
        · simp only [ofAdd_neg, Int.reduceNeg, Prod.mk_mul_mk, mul_one]
        · apply Multiplicative.toAdd.injective; simp only [ofAdd_neg, Int.reduceNeg,
            Prod.mk_mul_mk, mul_one, toAdd_mul, toAdd_inv, toAdd_ofAdd, sub_eq_add_neg, ofAdd_add]
      rw [hmul] at h
      exact h.trans ih
  have hfib_id : ∀ (π : S3) (n : ℤ),
      Multiplicative.toAdd (f (π, Multiplicative.ofAdd n)).2 =
        Multiplicative.toAdd (f (π, Multiplicative.ofAdd 0)).2 + n := by
    intro π
    let c0 := Multiplicative.toAdd (f (π, Multiplicative.ofAdd 0)).2
    have hstep_adj : ∀ m : ℤ,
        |Multiplicative.toAdd (f (π, Multiplicative.ofAdd (m + 1))).2 -
          Multiplicative.toAdd (f (π, Multiplicative.ofAdd m)).2| = 1 := fun m ↦ by
      have h := (hstep1 (π, Multiplicative.ofAdd m) 1 (Or.inl rfl)).2
      have hmul : (π, Multiplicative.ofAdd m) * (1, Multiplicative.ofAdd 1) =
          (π, Multiplicative.ofAdd (m + 1)) := by
        ext
        · simp only [Prod.mk_mul_mk, mul_one]
        · apply Multiplicative.toAdd.injective; simp only [Prod.mk_mul_mk, mul_one, toAdd_mul,
            toAdd_ofAdd, ofAdd_add]
      rwa [hmul] at h
    have hinj : Function.Injective
        (fun n : ℤ ↦ Multiplicative.toAdd (f (π, Multiplicative.ofAdd n)).2) := by
      intro m₁ m₂ heq
      have hpair : f (π, Multiplicative.ofAdd m₁) = f (π, Multiplicative.ofAdd m₂) :=
        Prod.ext ((hfst_const π m₁).trans (hfst_const π m₂).symm)
          (Multiplicative.toAdd.injective heq)
      have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) (f.injective hpair)
      simpa only [toAdd_ofAdd] using this
    let ψ : ℤ → ℤ := fun n ↦ Multiplicative.toAdd (f (π, Multiplicative.ofAdd n)).2 - c0
    have hψ0 : ψ 0 = 0 := by simp only [ofAdd_zero, sub_self, ψ, c0]
    have hψ_step : ∀ m : ℤ, |ψ (m + 1) - ψ m| = 1 := fun m ↦ by
      simp only [ψ, sub_sub_sub_cancel_right]; exact hstep_adj m
    have hψ_inj : Function.Injective ψ := fun m₁ m₂ h ↦
      hinj (by dsimp only [ψ] at h; exact sub_left_inj.mp h)
    have hψ_lin : (∀ n : ℤ, ψ n = n) ∨ (∀ n : ℤ, ψ n = -n) :=
      int_inj_step_lin hψ0 hψ_step hψ_inj
    rcases hψ_lin with hid | hneg
    · intro n; have := hid n; dsimp only [ψ] at this; omega
    · exfalso
      have h013 : s3zTouch (π, Multiplicative.ofAdd 0) (π, Multiplicative.ofAdd 1)
          (π, Multiplicative.ofAdd 3) := by
        refine ⟨by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
                   simp only [ofAdd_zero, toAdd_one, toAdd_ofAdd, zero_ne_one] at this,
          by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this,
          by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this,
          Or.inl ⟨rfl, rfl, 0, 3, by simp, by simp⟩⟩
      have himg := (hf _ _ _).mpr h013
      have h0' : Multiplicative.toAdd (f (π, Multiplicative.ofAdd 0)).2 = c0 := rfl
      have h1' : Multiplicative.toAdd (f (π, Multiplicative.ofAdd 1)).2 = c0 - 1 := by
        have := hneg 1; dsimp only [Int.reduceNeg, ψ] at this; omega
      have h3' : Multiplicative.toAdd (f (π, Multiplicative.ofAdd 3)).2 = c0 - 3 := by
        have := hneg 3; dsimp only [Int.reduceNeg, ψ] at this; omega
      rcases himg.2.2.2 with ⟨_, _, k, d, hd, heq⟩ | ⟨π', σ', k, m, hm, _, heq⟩
      · rw [h0', h1', h3'] at heq
        have ha : c0 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [Finset.mem_insert,
            Finset.mem_singleton, true_or]
        have hb : c0 - 1 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [Finset.mem_insert,
            sub_eq_self, one_ne_zero, Finset.mem_singleton, sub_right_inj, OfNat.one_ne_ofNat,
            or_false, or_true]
        have hc : c0 - 3 ∈ ({k, k + 1, k + d} : Finset ℤ) := heq ▸ by simp only [Finset.mem_insert,
            sub_eq_self, OfNat.ofNat_ne_zero, sub_right_inj, OfNat.ofNat_ne_one,
            Finset.mem_singleton, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hd ha hb hc
        rcases hd with rfl | rfl | rfl | rfl <;>
          rcases ha with ha | ha | ha <;> rcases hb with hb | hb | hb <;>
          rcases hc with hc | hc | hc <;> omega
      · have hsame : (f (π, Multiplicative.ofAdd 0)).1 = (f (π, Multiplicative.ofAdd 1)).1 ∧
            (f (π, Multiplicative.ofAdd 0)).1 = (f (π, Multiplicative.ofAdd 3)).1 :=
          ⟨(hfst_const π 1).symm, (hfst_const π 3).symm⟩
        have hA : f (π, Multiplicative.ofAdd 0) ∈ ({(π', Multiplicative.ofAdd k),
            (π' * σ', Multiplicative.ofAdd k), (π', Multiplicative.ofAdd (k + m))} : Finset S3Z) :=
          heq ▸ by simp only [ofAdd_zero, Finset.mem_insert, EmbeddingLike.apply_eq_iff_eq,
              Prod.mk.injEq, true_and, Finset.mem_singleton, true_or]
        have hB : f (π, Multiplicative.ofAdd 1) ∈ ({(π', Multiplicative.ofAdd k),
            (π' * σ', Multiplicative.ofAdd k), (π', Multiplicative.ofAdd (k + m))} : Finset S3Z) :=
          heq ▸ by simp only [ofAdd_zero, Finset.mem_insert, EmbeddingLike.apply_eq_iff_eq,
              Prod.mk.injEq, ofAdd_eq_one, one_ne_zero, and_false, Finset.mem_singleton,
              OfNat.one_ne_ofNat, or_false, or_true]
        have hC : f (π, Multiplicative.ofAdd 3) ∈ ({(π', Multiplicative.ofAdd k),
            (π' * σ', Multiplicative.ofAdd k), (π', Multiplicative.ofAdd (k + m))} : Finset S3Z) :=
          heq ▸ by simp only [ofAdd_zero, Finset.mem_insert, EmbeddingLike.apply_eq_iff_eq,
              Prod.mk.injEq, ofAdd_eq_one, OfNat.ofNat_ne_zero, and_false, OfNat.ofNat_ne_one,
              Finset.mem_singleton, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hm hA hB hC
        have h2a : ∀ {p q : S3Z}, p = q →
            Multiplicative.toAdd p.2 = Multiplicative.toAdd q.2 :=
          fun h ↦ congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
        rcases hm with rfl | rfl | rfl <;>
          rcases hA with hA | hA | hA <;> rcases hB with hB | hB | hB <;>
          rcases hC with hC | hC | hC <;>
          have ha' := h2a hA <;> have hb' := h2a hB <;> have hc' := h2a hC <;>
          simp only [toAdd_ofAdd, h0', h1', h3'] at ha' hb' hc' <;> omega
  have hzero : ∀ π : S3, Multiplicative.toAdd (f (π, Multiplicative.ofAdd 0)).2 = 0 := by
    intro π
    have h10 : Multiplicative.toAdd (f (1, Multiplicative.ofAdd 0)).2 = 0 := by
      have : f (1, Multiplicative.ofAdd 0) = (1, Multiplicative.ofAdd 0) := hf1
      simpa only [ofAdd_zero, toAdd_eq_zero,
          toAdd_one] using congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) this
    rcases s3_gen_transp π with rfl | htr | ⟨τ₁, τ₂, h1, h2, rfl⟩
    · exact h10
    · have := htr_step (1, Multiplicative.ofAdd 0) π htr
      have hmul : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) * (π, Multiplicative.ofAdd 0) =
          (π, Multiplicative.ofAdd 0) := by ext <;> simp
      rw [hmul, h10] at this; exact this
    · have hA := htr_step (1, Multiplicative.ofAdd 0) τ₁ h1
      have hB := htr_step (τ₁, Multiplicative.ofAdd 0) τ₂ h2
      have hmul1 : ((1 : S3), Multiplicative.ofAdd (0 : ℤ)) * (τ₁, Multiplicative.ofAdd 0) =
          (τ₁, Multiplicative.ofAdd 0) := by ext <;> simp
      have hmul2 : (τ₁, Multiplicative.ofAdd (0 : ℤ)) * (τ₂, Multiplicative.ofAdd 0) =
          (τ₁ * τ₂, Multiplicative.ofAdd 0) := by ext <;> simp
      rw [hmul1] at hA; rw [hmul2] at hB
      exact hB.trans (hA.trans h10)
  intro π n
  refine Prod.ext (hfst_const π n) (Multiplicative.toAdd.injective ?_)
  rw [hfib_id π n, hzero π, zero_add, toAdd_ofAdd]

/-- Internal helper `S3ZData` for `AgyHomeoContactGroups`. -/
@[expose] public def S3ZData : BiHyperData where
  G := S3Z
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := @instCountableProd S3 (Multiplicative ℤ) inferInstance
    (Countable.of_equiv ℤ Multiplicative.ofAdd)
  instInf := Infinite.of_injective (fun n : ℕ ↦ ((1 : S3), Multiplicative.ofAdd (n : ℤ)))
    fun m n h ↦ by
      have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h
      simp only [toAdd_ofAdd] at this
      omega
  Touch := s3zTouch
  touch_ne _ _ _ h := ⟨h.1, h.2.1, h.2.2.1⟩
  touch_symm12 a b c h := by
    obtain ⟨h1, h2, h3, hsf | hcr⟩ := h
    · obtain ⟨hf1, hf2, k, d, hd, heq⟩ := hsf
      exact ⟨h1.symm, h3, h2, Or.inl ⟨hf1.symm, hf1.symm.trans hf2, k, d, hd, by
        rw [← heq]; ext w; simp only [Finset.mem_insert, Finset.mem_singleton, or_left_comm]⟩⟩
    · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
      exact ⟨h1.symm, h3, h2, Or.inr ⟨π, σ, k, m, hm, htr, by
        rw [← heq]; ext w; simp only [Finset.mem_insert, Finset.mem_singleton, or_left_comm]⟩⟩
  touch_symm23 a b c h := by
    obtain ⟨h1, h2, h3, hsf | hcr⟩ := h
    · obtain ⟨hf1, hf2, k, d, hd, heq⟩ := hsf
      exact ⟨h2, h1, h3.symm, Or.inl ⟨hf2, hf1, k, d, hd, by
        rw [← heq]; ext w; simp only [Finset.mem_insert, Finset.mem_singleton, or_comm]⟩⟩
    · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
      exact ⟨h2, h1, h3.symm, Or.inr ⟨π, σ, k, m, hm, htr, by
        rw [← heq]; ext w; simp only [Finset.mem_insert, Finset.mem_singleton, or_comm]⟩⟩
  touch_left := s3zTouch_left
  touch_right := s3zTouch_right
  connected P hP a b := by
    have hstepZ : ∀ (π : S3) (n : ℤ),
        P (π, Multiplicative.ofAdd n) ↔ P (π, Multiplicative.ofAdd (n + 1)) := fun π n ↦
      hP _ _ ⟨(π, Multiplicative.ofAdd (n + 3)),
        by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this,
        by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this,
        by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this,
        Or.inl ⟨rfl, rfl, n, 3, by simp, by simp⟩⟩
    have hZ : ∀ (π : S3) (n : ℤ),
        P (π, Multiplicative.ofAdd n) ↔ P (π, Multiplicative.ofAdd 0) := by
      intro π n
      induction n using Int.induction_on with
      | zero => rfl
      | succ k ih => exact (hstepZ π k).symm.trans ih
      | pred k ih =>
        have := hstepZ π (-↑k - 1)
        have heq : (-↑k - 1 : ℤ) + 1 = -↑k := by omega
        rw [heq] at this
        exact this.trans ih
    have hstepS : ∀ (π σ : S3), IsTransp σ →
        (P (π, Multiplicative.ofAdd 0) ↔ P (π * σ, Multiplicative.ofAdd 0)) := fun π σ hσ ↦
      hP (π, Multiplicative.ofAdd 0) (π * σ, Multiplicative.ofAdd 0)
        ⟨(π, Multiplicative.ofAdd 100),
          (by intro h; exact hσ.1 (by simpa only [mul_eq_left] using (congrArg Prod.fst h).symm)),
          (by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this),
          (by intro h; have := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) h; simp at this),
          Or.inr ⟨π, σ, 0, 100, by simp, hσ, by simp⟩⟩
    have hS : ∀ π : S3, P (π, Multiplicative.ofAdd 0) ↔ P (1, Multiplicative.ofAdd 0) := by
      intro π
      rcases s3_gen_transp π with rfl | htr | ⟨τ₁, τ₂, h1, h2, rfl⟩
      · rfl
      · simpa only [ofAdd_zero, one_mul] using (hstepS 1 π htr).symm
      · exact (hstepS τ₁ τ₂ h2).symm.trans (by simpa using (hstepS 1 τ₁ h1).symm)
    have h0 : ∀ x : S3Z, P x ↔ P (1, Multiplicative.ofAdd 0) := fun x ↦ by
      have hx : x = (x.1, Multiplicative.ofAdd (Multiplicative.toAdd x.2)) := Prod.ext rfl rfl
      rw [hx]
      exact (hZ x.1 (Multiplicative.toAdd x.2)).trans (hS x.1)
    exact (h0 a).trans (h0 b).symm
  Reserved := {x : S3Z | x.1 ≠ 1 ∧ Multiplicative.toAdd x.2 = 0}
  one_not_mem_reserved h := h.1 rfl
  avoid_comm D T := by
    let M : ℕ := D.sup (fun x ↦ (Multiplicative.toAdd x.2).natAbs) +
      T.sup (fun x ↦ (Multiplicative.toAdd x.2).natAbs) + 1000
    let w : S3Z := (1, Multiplicative.ofAdd (M : ℤ))
    have hfar : ∀ t ∈ T, ∀ d ∈ D,
        500 ≤ Multiplicative.toAdd (t * w).2 - Multiplicative.toAdd d.2 := by
      intro t ht d hd
      have ht_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) ht
      have hd_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) hd
      simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w]
      omega
    have hbig : ∀ t ∈ T, 500 ≤ Multiplicative.toAdd (t * w).2 := by
      intro t ht
      have ht_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) ht
      simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w]
      omega
    refine ⟨w, fun t _ ↦ Prod.ext (by simp only [Prod.fst_mul, mul_one, one_mul, w]) (mul_comm _ _),
      fun t ht hm ↦ by linarith [hfar t ht (t * w) hm],
      fun t ht hres ↦ by linarith [hbig t ht, hres.2],
      fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_⟩
    · have hswap : s3zTouch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, hsf | hcr⟩ := htouch
        · obtain ⟨hf1, hf2, k, d', hd', heq⟩ := hsf
          exact ⟨h2, h1, h3.symm,
            Or.inl ⟨hf2, hf1, k, d', hd', by rw [← heq]; ext u; simp [or_comm]⟩⟩
        · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
          exact ⟨h2, h1, h3.symm,
            Or.inr ⟨π, σ, k, m, hm, htr, by rw [← heq]; ext u; simp [or_comm]⟩⟩
      have habs := abs_le.mp (s3zTouch_z_diff hswap)
      have := hfar t₁ ht₁ d hd
      omega
    · have habs := abs_le.mp (s3zTouch_z_diff htouch)
      have := hfar t ht d₁ hd₁
      omega
  KillIdx := {g : S3 // g ≠ 1}
  instCountKill := inferInstance
  Kills g f :=
    (∀ (π : S3) (n : ℤ), f (π, Multiplicative.ofAdd n) =
      ((f (π, Multiplicative.ofAdd 0)).1, Multiplicative.ofAdd n)) ∧
    (f (g.val, Multiplicative.ofAdd 0)).1 ≠ g.val
  catch_all f hf hf1 hne := by
    have hfib := s3zTouch_fiber_map f hf hf1
    by_contra hall
    push Not at hall
    apply hne
    refine Equiv.ext fun x ↦ ?_
    have hx : x = (x.1, Multiplicative.ofAdd (Multiplicative.toAdd x.2)) := Prod.ext rfl rfl
    rw [hx, hfib x.1 (Multiplicative.toAdd x.2)]
    refine Prod.ext ?_ rfl
    by_cases h1 : x.1 = 1
    · rw [h1]; change (f 1).1 = 1; exact congrArg Prod.fst hf1
    · exact hall ⟨x.1, h1⟩ hfib
  kill_step g D T := by
    let M : ℕ := D.sup (fun x ↦ (Multiplicative.toAdd x.2).natAbs) +
      T.sup (fun x ↦ (Multiplicative.toAdd x.2).natAbs) + 1000
    let w : S3Z := (g.val, Multiplicative.ofAdd (M : ℤ))
    let C : Finset S3Z := (Finset.univ.filter fun τ : S3 ↦ τ ≠ g.val).image fun τ ↦
      (τ, Multiplicative.ofAdd (M : ℤ))
    have hfar : ∀ t ∈ T, ∀ d ∈ D,
        500 ≤ Multiplicative.toAdd (t * w).2 - Multiplicative.toAdd d.2 := by
      intro t ht d hd
      have ht_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) ht
      have hd_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) hd
      simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w]
      omega
    have hbig : ∀ t ∈ T, 500 ≤ Multiplicative.toAdd (t * w).2 := by
      intro t ht
      have ht_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) ht
      simp only [Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w]
      omega
    refine ⟨w, C, fun t ht hm ↦ by linarith [hfar t ht (t * w) hm],
      fun t ht hres ↦ by linarith [hbig t ht, hres.2],
      fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_,
      fun v hv hm ↦ ?_, fun v hv t _ hvt ↦ ?_, fun f ⟨hfib, hneq⟩ ↦ ?_⟩
    · have hswap : s3zTouch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, hsf | hcr⟩ := htouch
        · obtain ⟨hf1, hf2, k, d', hd', heq⟩ := hsf
          exact ⟨h2, h1, h3.symm,
            Or.inl ⟨hf2, hf1, k, d', hd', by rw [← heq]; ext u; simp [or_comm]⟩⟩
        · obtain ⟨π, σ, k, m, hm, htr, heq⟩ := hcr
          exact ⟨h2, h1, h3.symm,
            Or.inr ⟨π, σ, k, m, hm, htr, by rw [← heq]; ext u; simp [or_comm]⟩⟩
      have habs := abs_le.mp (s3zTouch_z_diff hswap)
      have := hfar t₁ ht₁ d hd
      omega
    · have habs := abs_le.mp (s3zTouch_z_diff htouch)
      have := hfar t ht d₁ hd₁
      omega
    · obtain ⟨τ, _, rfl⟩ := Finset.mem_image.mp hv
      have hd_le := Finset.le_sup (f := fun x : S3Z ↦ (Multiplicative.toAdd x.2).natAbs) hm
      simp only [toAdd_ofAdd] at hd_le
      omega
    · obtain ⟨τ, hτ, rfl⟩ := Finset.mem_image.mp hv
      have hτne : τ ≠ g.val := (Finset.mem_filter.mp hτ).2
      have h1 := congrArg Prod.fst hvt
      have h2 := congrArg (fun p : S3Z ↦ Multiplicative.toAdd p.2) hvt
      simp only [Prod.fst_mul, Prod.snd_mul, toAdd_mul, toAdd_ofAdd, w] at h1 h2
      refine ⟨fun ht1 ↦ hτne (by rw [h1, ht1, one_mul]), by omega⟩
    · rw [hfib g.val (M : ℤ)]
      exact Finset.mem_image.mpr ⟨(f (g.val, Multiplicative.ofAdd 0)).1,
        Finset.mem_filter.mpr ⟨Finset.mem_univ _, hneq⟩, rfl⟩

/-! #### Instance 5: `⨁ S₃` (`S3Sum`) -/

/-- Internal helper `S3Sum` for `AgyHomeoContactGroups`. -/
public abbrev S3Sum := {f : ℕ → S3 // {n | f n ≠ 1}.Finite}

public instance : DecidableEq S3Sum := Classical.decEq _

public instance : Group S3Sum where
  one := ⟨fun _ ↦ 1, by simp only [ne_eq, not_true_eq_false, ofPred_false, finite_empty]⟩
  mul x y := ⟨fun n ↦ x.val n * y.val n, (x.property.union y.property).subset fun n hn ↦ by
    by_contra h
    simp only [Set.mem_union, Set.mem_ofPred_eq, not_or, not_not] at h
    exact hn (by simp only [ne_eq, h.1, h.2, mul_one])⟩
  inv x := ⟨fun n ↦ (x.val n)⁻¹, x.property.subset fun n hn ↦ by simpa using hn⟩
  mul_assoc a b c := Subtype.ext (funext fun n ↦ mul_assoc (a.val n) (b.val n) (c.val n))
  one_mul a := Subtype.ext (funext fun n ↦ one_mul (a.val n))
  mul_one a := Subtype.ext (funext fun n ↦ mul_one (a.val n))
  inv_mul_cancel a := Subtype.ext (funext fun n ↦ inv_mul_cancel (a.val n))

/-- Internal helper `s3Supp` for `AgyHomeoContactGroups`. -/
@[expose] public def s3Supp (x : S3Sum) : Finset ℕ := x.property.toFinset

private theorem mem_s3Supp {x : S3Sum} {n : ℕ} : n ∈ s3Supp x ↔ x.val n ≠ 1 :=
  Set.Finite.mem_toFinset _

/-- Internal helper `s3Single` for `AgyHomeoContactGroups`. -/
@[expose] public def s3Single (n : ℕ) (σ : S3) : S3Sum :=
  ⟨fun k ↦ if k = n then σ else 1, (Set.finite_singleton n).subset fun k hk ↦ by
    by_contra hne
    exact hk (by simp only [Set.mem_singleton_iff.not.mp hne, ↓reduceIte])⟩

private theorem s3Single_apply (n : ℕ) (σ : S3) (k : ℕ) :
    (s3Single n σ).val k = if k = n then σ else 1 := rfl

private theorem s3Single_one (n : ℕ) : s3Single n 1 = 1 :=
  Subtype.ext (funext fun k ↦ by simp only [ne_eq, s3Single, ite_self]; rfl)

private theorem s3Single_mul_same (n : ℕ) (σ τ : S3) :
    s3Single n σ * s3Single n τ = s3Single n (σ * τ) :=
  Subtype.ext (funext fun k ↦ by
    change (if k = n then σ else 1) * (if k = n then τ else 1) = if k = n then σ * τ else 1
    split_ifs <;> simp)

private theorem s3Single_inv (n : ℕ) (σ : S3) : (s3Single n σ)⁻¹ = s3Single n σ⁻¹ :=
  Subtype.ext (funext fun k ↦ by
    change (if k = n then σ else 1)⁻¹ = if k = n then σ⁻¹ else 1
    split_ifs <;> simp)

private theorem s3Single_comm {n m : ℕ} (hne : n ≠ m) (σ τ : S3) :
    s3Single n σ * s3Single m τ = s3Single m τ * s3Single n σ :=
  Subtype.ext (funext fun k ↦ by
    change (if k = n then σ else 1) * (if k = m then τ else 1) =
      (if k = m then τ else 1) * (if k = n then σ else 1)
    by_cases h1 : k = n <;> by_cases h2 : k = m <;> simp_all)

private theorem s3Single_conj (h : S3Sum) (n : ℕ) (σ : S3) :
    h⁻¹ * s3Single n σ * h = s3Single n ((h.val n)⁻¹ * σ * h.val n) :=
  Subtype.ext (funext fun k ↦ by
    change (h.val k)⁻¹ * (if k = n then σ else 1) * h.val k =
      if k = n then (h.val n)⁻¹ * σ * h.val n else 1
    split_ifs with hk
    · subst hk; rfl
    · simp only [ne_eq, mul_one, inv_mul_cancel])

private theorem s3Supp_single {n : ℕ} {σ : S3} (hσ : σ ≠ 1) : s3Supp (s3Single n σ) = {n} := by
  ext k
  simp only [mem_s3Supp, s3Single_apply, Finset.mem_singleton]
  split_ifs with hk
  · simp only [ne_eq, hσ, not_false_eq_true, hk]
  · simp only [ne_eq, not_true_eq_false, hk]

private theorem s3Supp_one : s3Supp 1 = ∅ := by
  ext k; simp only [mem_s3Supp, ne_eq, Finset.notMem_empty, iff_false, Decidable.not_not]; rfl

public theorem countable_s3Sum : Countable S3Sum := by
  refine Function.Injective.countable
    (f := fun x : S3Sum ↦ (s3Supp x).image fun k ↦ (k, x.val k)) ?_
  intro x y h
  dsimp only at h
  refine Subtype.ext (funext fun k ↦ ?_)
  by_cases hx : x.val k = 1
  · by_cases hy : y.val k = 1
    · exact hx.trans hy.symm
    · have hmem : (k, y.val k) ∈ (s3Supp y).image fun n ↦ (n, y.val n) :=
        Finset.mem_image.mpr ⟨k, mem_s3Supp.mpr hy, rfl⟩
      rw [← h] at hmem
      obtain ⟨n, _, hpair⟩ := Finset.mem_image.mp hmem
      obtain ⟨rfl, hv⟩ := Prod.mk.inj hpair
      exact absurd (hv.symm.trans hx) hy
  · have hmem : (k, x.val k) ∈ (s3Supp x).image fun n ↦ (n, x.val n) :=
      Finset.mem_image.mpr ⟨k, mem_s3Supp.mpr hx, rfl⟩
    rw [h] at hmem
    obtain ⟨n, _, hpair⟩ := Finset.mem_image.mp hmem
    obtain ⟨rfl, hv⟩ := Prod.mk.inj hpair
    exact hv.symm

/-- Internal helper `s3sEdge` for `AgyHomeoContactGroups`. -/
@[expose] public def s3sEdge (u v w : S3Sum) : Prop :=
  ∃ (g : S3Sum) (n j : ℕ) (σ τ ρ : S3),
    j < n + 3 ∧ IsTransp σ ∧ IsTransp τ ∧ IsTransp ρ ∧
    ({u, v, w} : Finset S3Sum) =
      {g, g * s3Single n σ, g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ}

/-- Internal helper `s3sTouch` for `AgyHomeoContactGroups`. -/
@[expose] public def s3sTouch (a b c : S3Sum) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ s3sEdge a b c

private theorem s3s_triple_supp {n j : ℕ} {σ τ ρ : S3}
    (hσ : IsTransp σ) (hτ : IsTransp τ) (hρ : IsTransp ρ) :
    s3Supp (s3Single n σ) = {n} ∧
    s3Supp (s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
      {2 * kIdx n j, 2 * kIdx n j + 1} ∧
    s3Supp (s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
  have hlt := lt_two_mul_kIdx n j
  have h1 : s3Supp (s3Single n σ) = {n} := s3Supp_single hσ.1
  have h2 : s3Supp (s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
      {2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [mem_s3Supp, Finset.mem_insert, Finset.mem_singleton]
    change (if m = 2 * kIdx n j then τ else 1) * (if m = 2 * kIdx n j + 1 then ρ else 1) ≠ 1 ↔ _
    by_cases hm1 : m = 2 * kIdx n j <;> by_cases hm2 : m = 2 * kIdx n j + 1 <;>
      simp [hm1, hm2, hτ.1, hρ.1]
  have h3 : s3Supp (s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [mem_s3Supp, Finset.mem_insert, Finset.mem_singleton]
    change (if m = n then σ else 1) * (if m = 2 * kIdx n j then τ else 1) *
      (if m = 2 * kIdx n j + 1 then ρ else 1) ≠ 1 ↔ _
    by_cases hm0 : m = n
    · rw [hm0]; simp [show n ≠ 2 * kIdx n j by omega, show n ≠ 2 * kIdx n j + 1 by omega, hσ.1]
    · by_cases hm1 : m = 2 * kIdx n j
      · rw [hm1]; simp [show 2 * kIdx n j ≠ n by omega, hτ.1]
      · by_cases hm2 : m = 2 * kIdx n j + 1
        · rw [hm2]; simp [show 2 * kIdx n j + 1 ≠ n by omega, hρ.1]
        · simp only [hm0, ↓reduceIte, hm1, mul_one, hm2, ne_eq, not_true_eq_false, or_self]
  exact ⟨h1, h2, h3⟩

private theorem s3s_triple_cards {n j : ℕ} {σ τ ρ : S3}
    (hσ : IsTransp σ) (hτ : IsTransp τ) (hρ : IsTransp ρ) :
    (s3Supp (s3Single n σ)).card = 1 ∧
    (s3Supp (s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ)).card = 2 ∧
    (s3Supp (s3Single n σ * s3Single (2 * kIdx n j) τ *
      s3Single (2 * kIdx n j + 1) ρ)).card = 3 := by
  have hlt := lt_two_mul_kIdx n j
  obtain ⟨h1, h2, h3⟩ := s3s_triple_supp (n := n) (j := j) hσ hτ hρ
  rw [h1, h2, h3]
  refine ⟨by simp only [Finset.card_singleton], Finset.card_pair (by omega), ?_⟩
  rw [Finset.card_insert_of_notMem (by simp; omega), Finset.card_pair (by omega)]

private theorem s3s_triple_ne {g : S3Sum} {n j : ℕ} {σ τ ρ : S3}
    (hσ : IsTransp σ) (hτ : IsTransp τ) (hρ : IsTransp ρ) :
    g ≠ g * s3Single n σ ∧
    g ≠ g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ ∧
    g * s3Single n σ ≠ g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
  have hlt := lt_two_mul_kIdx n j
  obtain ⟨hc1, hc2, hc3⟩ := s3s_triple_cards (n := n) (j := j) hσ hτ hρ
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · have := congrArg (fun x ↦ g⁻¹ * x) h
    simp only [inv_mul_cancel, inv_mul_cancel_left] at this
    have hc := congrArg (fun x ↦ (s3Supp x).card) this
    rw [s3Supp_one, Finset.card_empty, hc1] at hc; omega
  · have := congrArg (fun x ↦ g⁻¹ * x) h
    have hrhs : g⁻¹ * (g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
        s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by group
    rw [inv_mul_cancel, hrhs] at this
    have hc := congrArg (fun x ↦ (s3Supp x).card) this
    rw [s3Supp_one, Finset.card_empty, hc2] at hc; omega
  · have := congrArg (fun x ↦ (g * s3Single n σ)⁻¹ * x) h
    have hrhs : (g * s3Single n σ)⁻¹ *
        (g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) =
        s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
      have hinv : (s3Single n σ)⁻¹ = s3Single n σ := by
        rw [s3Single_inv]; congr 1
        have := congrArg (fun x ↦ σ⁻¹ * x) hσ.2
        simpa only [mul_one, ← mul_assoc, inv_mul_cancel, one_mul] using this.symm
      rw [mul_inv_rev, hinv]; group
    rw [inv_mul_cancel, hrhs] at this
    have hc := congrArg (fun x ↦ (s3Supp x).card) this
    rw [s3Supp_one, Finset.card_empty, hc3] at hc; omega

private theorem s3s_pair_cases {g u v w : S3Sum} {n j : ℕ} {σ τ ρ : S3}
    (hσ : IsTransp σ) (hτ : IsTransp τ) (hρ : IsTransp ρ) (hne : u ≠ v)
    (heq : ({u, v, w} : Finset S3Sum) =
      {g, g * s3Single n σ, g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ}) :
    (u⁻¹ * v = s3Single n σ ∧ ({u, v} : Finset S3Sum) = {g, g * s3Single n σ} ∧
      w = g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ) ∨
    (u⁻¹ * v = s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ ∧
      ({u, v} : Finset S3Sum) =
        {g, g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ} ∧
      w = g * s3Single n σ) ∨
    (u⁻¹ * v = s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ ∧
      ({u, v} : Finset S3Sum) =
        {g * s3Single n σ, g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ} ∧
      w = g) := by
  have hlt := lt_two_mul_kIdx n j
  have hinv_s : ∀ (m : ℕ) (s : S3), IsTransp s → (s3Single m s)⁻¹ = s3Single m s := fun m s hs ↦ by
    rw [s3Single_inv]; congr 1
    have := congrArg (fun x ↦ s⁻¹ * x) hs.2
    simpa only [mul_one, ← mul_assoc, inv_mul_cancel, one_mul] using this.symm
  set A := g
  set B := g * s3Single n σ
  set C := g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ
  obtain ⟨hneAB, hneAC, hneBC⟩ := s3s_triple_ne (g := g) (n := n) (j := j) hσ hτ hρ
  have hAB : A⁻¹ * B = s3Single n σ := by simp only [inv_mul_cancel_left, A, B]
  have hBA : B⁻¹ * A = s3Single n σ := by
    simp only [mul_inv_rev, hinv_s n σ hσ, mul_assoc, inv_mul_cancel, mul_one, B, A]
  have hAC : A⁻¹ * C = s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
    simp only [mul_assoc, inv_mul_cancel_left, A, C]
  have hCA : C⁻¹ * A = s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
    dsimp only [C, A]
    have heq1 : (g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ)⁻¹ * g =
        (s3Single (2 * kIdx n j + 1) ρ)⁻¹ * (s3Single (2 * kIdx n j) τ)⁻¹ := by group
    rw [heq1, hinv_s _ τ hτ, hinv_s _ ρ hρ, s3Single_comm (by omega)]
  have hBC : B⁻¹ * C =
      s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
    dsimp only [B, C]
    rw [mul_inv_rev, hinv_s n σ hσ]; group
  have hCB : C⁻¹ * B =
      s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
    dsimp only [C, B]
    have heq1 : (g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ)⁻¹ *
        (g * s3Single n σ) =
        (s3Single (2 * kIdx n j + 1) ρ)⁻¹ * (s3Single (2 * kIdx n j) τ)⁻¹ * s3Single n σ := by group
    rw [heq1, hinv_s _ τ hτ, hinv_s _ ρ hρ,
      mul_assoc, s3Single_comm (show 2 * kIdx n j ≠ n by omega),
      ← mul_assoc (s3Single (2 * kIdx n j + 1) ρ),
      s3Single_comm (show 2 * kIdx n j + 1 ≠ n by omega),
      mul_assoc (s3Single n σ),
      s3Single_comm (show 2 * kIdx n j + 1 ≠ 2 * kIdx n j by omega),
      ← mul_assoc]
  have hu : u ∈ ({A, B, C} : Finset S3Sum) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hv : v ∈ ({A, B, C} : Finset S3Sum) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hA : A ∈ ({u, v, w} : Finset S3Sum) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hB : B ∈ ({u, v, w} : Finset S3Sum) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hC : C ∈ ({u, v, w} : Finset S3Sum) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, or_true]
  simp only [Finset.mem_insert, Finset.mem_singleton] at hu hv hA hB hC
  rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl
  · exact (hne rfl).elim
  · left; refine ⟨hAB, rfl, ?_⟩
    rcases hC with h | h | h
    · exact (hneAC h.symm).elim
    · exact (hneBC h.symm).elim
    · exact h.symm
  · right; left; refine ⟨hAC, rfl, ?_⟩
    rcases hB with h | h | h
    · exact (hneAB h.symm).elim
    · exact (hneBC h).elim
    · exact h.symm
  · left; refine ⟨hBA, Finset.pair_comm _ _, ?_⟩
    rcases hC with h | h | h
    · exact (hneBC h.symm).elim
    · exact (hneAC h.symm).elim
    · exact h.symm
  · exact (hne rfl).elim
  · right; right; refine ⟨hBC, rfl, ?_⟩
    rcases hA with h | h | h
    · exact (hneAB h).elim
    · exact (hneAC h).elim
    · exact h.symm
  · right; left; refine ⟨hCA, Finset.pair_comm _ _, ?_⟩
    rcases hB with h | h | h
    · exact (hneBC h).elim
    · exact (hneAB h.symm).elim
    · exact h.symm
  · right; right; refine ⟨hCB, Finset.pair_comm _ _, ?_⟩
    rcases hA with h | h | h
    · exact (hneAC h).elim
    · exact (hneAB h).elim
    · exact h.symm
  · exact (hne rfl).elim

private theorem s3s_deg_single (n : ℕ) {σ : S3} (hσ : IsTransp σ) :
    let Tr := Finset.univ.filter IsTransp
    let P := (Finset.range (n + 3)) ×ˢ (Tr ×ˢ Tr)
    let S : Finset S3Sum :=
      (P.image fun q ↦ s3Single (2 * kIdx n q.1) q.2.1 * s3Single (2 * kIdx n q.1 + 1) q.2.2) ∪
      (P.image fun q ↦ s3Single n σ * s3Single (2 * kIdx n q.1) q.2.1 *
        s3Single (2 * kIdx n q.1 + 1) q.2.2)
    (∀ w, w ∈ S ↔ s3sEdge 1 (s3Single n σ) w) ∧ S.card = 18 * (n + 3) := by
  intro Tr P S
  set S₁ := P.image fun q ↦ s3Single (2 * kIdx n q.1) q.2.1 * s3Single (2 * kIdx n q.1 + 1) q.2.2
  set S₂ := P.image fun q ↦ s3Single n σ * s3Single (2 * kIdx n q.1) q.2.1 *
    s3Single (2 * kIdx n q.1 + 1) q.2.2
  have hne : (1 : S3Sum) ≠ s3Single n σ := fun h ↦ by
    have := congrArg (fun x ↦ (s3Supp x).card) h
    rw [s3Supp_one, Finset.card_empty, s3Supp_single hσ.1, Finset.card_singleton] at this
    omega
  constructor
  · intro w
    constructor
    · intro hw
      rcases Finset.mem_union.mp hw with h1 | h2
      · obtain ⟨⟨j, τ, ρ⟩, hq, rfl⟩ := Finset.mem_image.mp h1
        simp only [P, Tr, Finset.mem_product, Finset.mem_range, Finset.mem_filter,
          Finset.mem_univ, true_and] at hq
        exact ⟨1, n, j, σ, τ, ρ, hq.1, hσ, hq.2.1, hq.2.2, by simp only [one_mul]⟩
      · obtain ⟨⟨j, τ, ρ⟩, hq, rfl⟩ := Finset.mem_image.mp h2
        simp only [P, Tr, Finset.mem_product, Finset.mem_range, Finset.mem_filter,
          Finset.mem_univ, true_and] at hq
        refine ⟨s3Single n σ, n, j, σ, τ, ρ, hq.1, hσ, hq.2.1, hq.2.2, ?_⟩
        rw [s3Single_mul_same, hσ.2, s3Single_one, Finset.insert_comm]
    · rintro ⟨g, m, j, σ', τ, ρ, hj, hσ', hτ, hρ, heq⟩
      rcases s3s_pair_cases hσ' hτ hρ hne heq with ⟨hrat, hpair, rfl⟩ | ⟨hrat, _, _⟩ | ⟨hrat, _, _⟩
      · rw [inv_one, one_mul] at hrat
        have hm : n = m := by
          have := congrArg s3Supp hrat
          rw [s3Supp_single hσ.1, s3Supp_single hσ'.1] at this
          exact Finset.singleton_injective this
        subst hm
        have hσeq : σ = σ' := by
          have := congrArg (fun x : S3Sum ↦ x.val n) hrat
          simpa only [ne_eq, s3Single_apply, ↓reduceIte] using this
        subst hσeq
        have hg : g = 1 ∨ g = s3Single n σ := by
          have := Finset.ext_iff.mp hpair g
          simp only [Finset.mem_insert, Finset.mem_singleton, true_or, iff_true] at this
          exact this
        have hmemP : (j, τ, ρ) ∈ P :=
          Finset.mem_product.mpr ⟨Finset.mem_range.mpr hj,
            Finset.mem_product.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hτ⟩,
              Finset.mem_filter.mpr ⟨Finset.mem_univ _, hρ⟩⟩⟩
        rcases hg with rfl | rfl
        · exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨(j, τ, ρ), hmemP, by simp⟩)
        · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(j, τ, ρ), hmemP, rfl⟩)
      · exfalso; rw [inv_one, one_mul] at hrat
        have := congrArg (fun x ↦ (s3Supp x).card) hrat
        rw [(s3s_triple_cards (n := n) (j := 0) hσ hσ hσ).1,
          (s3s_triple_cards (n := m) (j := j) hσ' hτ hρ).2.1] at this; omega
      · exfalso; rw [inv_one, one_mul] at hrat
        have := congrArg (fun x ↦ (s3Supp x).card) hrat
        rw [(s3s_triple_cards (n := n) (j := 0) hσ hσ hσ).1,
          (s3s_triple_cards (n := m) (j := j) hσ' hτ hρ).2.2] at this; omega
  · have hdisj : Disjoint S₁ S₂ := by
      rw [Finset.disjoint_left]
      intro x hx1 hx2
      obtain ⟨⟨j₁, τ₁, ρ₁⟩, hq1, rfl⟩ := Finset.mem_image.mp hx1
      obtain ⟨⟨j₂, τ₂, ρ₂⟩, hq2, h2⟩ := Finset.mem_image.mp hx2
      simp only [P, Tr, Finset.mem_product, Finset.mem_range, Finset.mem_filter,
        Finset.mem_univ, true_and] at hq1 hq2
      have := congrArg (fun y ↦ (s3Supp y).card) h2
      rw [(s3s_triple_cards (n := n) (j := j₁) hσ hq1.2.1 hq1.2.2).2.1,
        (s3s_triple_cards (n := n) (j := j₂) hσ hq2.2.1 hq2.2.2).2.2] at this
      omega
    have hPcard : P.card = 9 * (n + 3) := by
      simp only [P, Tr, Finset.card_product, Finset.card_range, isTransp_card]; ring
    have hcard1 : S₁.card = P.card := by
      rw [Finset.card_image_of_injOn]
      rintro ⟨j₁, τ₁, ρ₁⟩ hq1 ⟨j₂, τ₂, ρ₂⟩ hq2 heq
      simp only [Finset.mem_coe, P, Tr, Finset.mem_product, Finset.mem_range, Finset.mem_filter,
        Finset.mem_univ, true_and] at hq1 hq2
      have hsupp := congrArg s3Supp heq
      rw [(s3s_triple_supp (n := n) (j := j₁) hσ hq1.2.1 hq1.2.2).2.1,
        (s3s_triple_supp (n := n) (j := j₂) hσ hq2.2.1 hq2.2.2).2.1] at hsupp
      have hmem : 2 * kIdx n j₁ ∈ ({2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
        hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
            one_ne_zero, or_false]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
      have hj : j₁ = j₂ := (kIdx_inj hq1.1 hq2.1 (by omega)).2
      subst hj
      have hτ : τ₁ = τ₂ := by
        have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j₁)) heq
        change (if 2 * kIdx n j₁ = 2 * kIdx n j₁ then τ₁ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ + 1 then ρ₁ else 1) =
          (if 2 * kIdx n j₁ = 2 * kIdx n j₁ then τ₂ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ + 1 then ρ₂ else 1) at this
        simpa only [↓reduceIte, Nat.left_eq_add, one_ne_zero, mul_one] using this
      have hρ : ρ₁ = ρ₂ := by
        have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j₁ + 1)) heq
        change (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ then τ₁ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ + 1 then ρ₁ else 1) =
          (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ then τ₂ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ + 1 then ρ₂ else 1) at this
        simpa only [Nat.add_eq_left, one_ne_zero, ↓reduceIte, Nat.add_left_cancel_iff,
            one_mul] using this
      subst hτ; subst hρ; rfl
    have hcard2 : S₂.card = P.card := by
      rw [Finset.card_image_of_injOn]
      rintro ⟨j₁, τ₁, ρ₁⟩ hq1 ⟨j₂, τ₂, ρ₂⟩ hq2 heq
      simp only [Finset.mem_coe, P, Tr, Finset.mem_product, Finset.mem_range, Finset.mem_filter,
        Finset.mem_univ, true_and] at hq1 hq2
      have hlt₁ := lt_two_mul_kIdx n j₁
      have hlt₂ := lt_two_mul_kIdx n j₂
      have hsupp := congrArg s3Supp heq
      rw [(s3s_triple_supp (n := n) (j := j₁) hσ hq1.2.1 hq1.2.2).2.2,
        (s3s_triple_supp (n := n) (j := j₂) hσ hq2.2.1 hq2.2.2).2.2] at hsupp
      have hmem : 2 * kIdx n j₁ ∈ ({n, 2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
        hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
            one_ne_zero, or_false, or_true]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
      have hj : j₁ = j₂ := (kIdx_inj hq1.1 hq2.1 (by omega)).2
      subst hj
      have hτ : τ₁ = τ₂ := by
        have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j₁)) heq
        change (if 2 * kIdx n j₁ = n then σ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ then τ₁ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ + 1 then ρ₁ else 1) =
          (if 2 * kIdx n j₁ = n then σ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ then τ₂ else 1) *
            (if 2 * kIdx n j₁ = 2 * kIdx n j₁ + 1 then ρ₂ else 1) at this
        simpa [show 2 * kIdx n j₁ ≠ n by omega,
          show 2 * kIdx n j₁ ≠ 2 * kIdx n j₁ + 1 by omega] using this
      have hρ : ρ₁ = ρ₂ := by
        have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j₁ + 1)) heq
        change (if 2 * kIdx n j₁ + 1 = n then σ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ then τ₁ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ + 1 then ρ₁ else 1) =
          (if 2 * kIdx n j₁ + 1 = n then σ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ then τ₂ else 1) *
            (if 2 * kIdx n j₁ + 1 = 2 * kIdx n j₁ + 1 then ρ₂ else 1) at this
        simpa [show 2 * kIdx n j₁ + 1 ≠ n by omega,
          show 2 * kIdx n j₁ + 1 ≠ 2 * kIdx n j₁ by omega] using this
      subst hτ; subst hρ; rfl
    rw [Finset.card_union_of_disjoint hdisj, hcard1, hcard2, hPcard]; ring

private theorem s3s_deg_other {v : S3Sum} (hv1 : v ≠ 1)
    (hv_not : ¬∃ n σ, IsTransp σ ∧ v = s3Single n σ) :
    ∃ T : Finset S3Sum, (∀ w, s3sEdge 1 v w → w ∈ T) ∧ T.card ≤ 6 := by
  by_cases hex : ∃ w, s3sEdge 1 v w
  · obtain ⟨w₀, g₀, n₀, j₀, σ₀, τ₀, ρ₀, hj₀, hσ₀, hτ₀, hρ₀, heq₀⟩ := hex
    rcases s3s_pair_cases hσ₀ hτ₀ hρ₀ hv1.symm heq₀ with
      ⟨hrat₀, _, _⟩ | ⟨hrat₀, _, _⟩ | ⟨hrat₀, _, _⟩
    · rw [inv_one, one_mul] at hrat₀
      exact (hv_not ⟨n₀, σ₀, hσ₀, hrat₀⟩).elim
    · let Tr := Finset.univ.filter IsTransp
      let T : Finset S3Sum := (Tr.image fun σ ↦ s3Single n₀ σ) ∪
        (Tr.image fun σ ↦ v * s3Single n₀ σ)
      refine ⟨T, ?_, ?_⟩
      · intro w ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
        rcases s3s_pair_cases hσ hτ hρ hv1.symm heq with
          ⟨hrat, _, _⟩ | ⟨hrat, hpair, rfl⟩ | ⟨hrat, _, _⟩
        · rw [inv_one, one_mul] at hrat
          exact (hv_not ⟨n, σ, hσ, hrat⟩).elim
        · rw [inv_one, one_mul] at hrat hrat₀
          have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
              {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
            rw [← (s3s_triple_supp (n := n) (j := j) hσ hτ hρ).2.1,
              ← (s3s_triple_supp (n := n₀) (j := j₀) hσ₀ hτ₀ hρ₀).2.1, ← hrat, hrat₀]
          have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
            hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
                one_ne_zero, or_false]
          simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
          obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ (by omega)
          have hg : g = 1 ∨ g = v := by
            have := Finset.ext_iff.mp hpair g
            simp only [Finset.mem_insert, Finset.mem_singleton, true_or, iff_true] at this
            exact this
          have hσTr : σ ∈ Tr := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hσ⟩
          rcases hg with rfl | rfl
          · exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨σ, hσTr, by simp only [one_mul]⟩)
          · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨σ, hσTr, rfl⟩)
        · exfalso; rw [inv_one, one_mul] at hrat hrat₀
          have := congrArg (fun x ↦ (s3Supp x).card) (hrat₀.symm.trans hrat)
          rw [(s3s_triple_cards (n := n₀) (j := j₀) hσ₀ hτ₀ hρ₀).2.1,
            (s3s_triple_cards (n := n) (j := j) hσ hτ hρ).2.2] at this; omega
      · calc T.card ≤ (Tr.image fun σ ↦ s3Single n₀ σ).card +
              (Tr.image fun σ ↦ v * s3Single n₀ σ).card := Finset.card_union_le _ _
          _ ≤ Tr.card + Tr.card := Nat.add_le_add Finset.card_image_le Finset.card_image_le
          _ = 6 := by simp only [isTransp_card, Nat.reduceAdd, Tr]
    · refine ⟨{s3Single n₀ σ₀, s3Single (2 * kIdx n₀ j₀) τ₀ * s3Single (2 * kIdx n₀ j₀ + 1) ρ₀},
        ?_, le_trans Finset.card_le_two (by decide)⟩
      intro w ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
      rcases s3s_pair_cases hσ hτ hρ hv1.symm heq with
        ⟨hrat, _, _⟩ | ⟨hrat, _, _⟩ | ⟨hrat, hpair, hw⟩
      · rw [inv_one, one_mul] at hrat
        exact (hv_not ⟨n, σ, hσ, hrat⟩).elim
      · exfalso; rw [inv_one, one_mul] at hrat hrat₀
        have := congrArg (fun x ↦ (s3Supp x).card) (hrat₀.symm.trans hrat)
        rw [(s3s_triple_cards (n := n₀) (j := j₀) hσ₀ hτ₀ hρ₀).2.2,
          (s3s_triple_cards (n := n) (j := j) hσ hτ hρ).2.1] at this; omega
      · rw [inv_one, one_mul] at hrat hrat₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (s3s_triple_supp (n := n) (j := j) hσ hτ hρ).2.2,
            ← (s3s_triple_supp (n := n₀) (j := j₀) hσ₀ hτ₀ hρ₀).2.2, ← hrat, hrat₀]
        have hlt := lt_two_mul_kIdx n j; have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have h1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) := hsupp ▸ by simp
        have h2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) := hsupp.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ (by omega)
        have hveq : s3Single n σ * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ =
            s3Single n σ₀ * s3Single (2 * kIdx n j) τ₀ * s3Single (2 * kIdx n j + 1) ρ₀ :=
          hrat.symm.trans hrat₀
        have hσeq : σ = σ₀ := by
          have := congrArg (fun y : S3Sum ↦ y.val n) hveq
          change (if n = n then σ else 1) * (if n = 2 * kIdx n j then τ else 1) *
              (if n = 2 * kIdx n j + 1 then ρ else 1) =
            (if n = n then σ₀ else 1) * (if n = 2 * kIdx n j then τ₀ else 1) *
              (if n = 2 * kIdx n j + 1 then ρ₀ else 1) at this
          simpa only [↓reduceIte, show n ≠ 2 * kIdx n j by omega, mul_one,
              show n ≠ 2 * kIdx n j + 1 by omega] using this
        have hτeq : τ = τ₀ := by
          have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j)) hveq
          change (if 2 * kIdx n j = n then σ else 1) *
              (if 2 * kIdx n j = 2 * kIdx n j then τ else 1) *
              (if 2 * kIdx n j = 2 * kIdx n j + 1 then ρ else 1) =
            (if 2 * kIdx n j = n then σ₀ else 1) *
              (if 2 * kIdx n j = 2 * kIdx n j then τ₀ else 1) *
              (if 2 * kIdx n j = 2 * kIdx n j + 1 then ρ₀ else 1) at this
          simpa [show 2 * kIdx n j ≠ n by omega,
            show 2 * kIdx n j ≠ 2 * kIdx n j + 1 by omega] using this
        have hρeq : ρ = ρ₀ := by
          have := congrArg (fun y : S3Sum ↦ y.val (2 * kIdx n j + 1)) hveq
          change (if 2 * kIdx n j + 1 = n then σ else 1) *
              (if 2 * kIdx n j + 1 = 2 * kIdx n j then τ else 1) *
              (if 2 * kIdx n j + 1 = 2 * kIdx n j + 1 then ρ else 1) =
            (if 2 * kIdx n j + 1 = n then σ₀ else 1) *
              (if 2 * kIdx n j + 1 = 2 * kIdx n j then τ₀ else 1) *
              (if 2 * kIdx n j + 1 = 2 * kIdx n j + 1 then ρ₀ else 1) at this
          simpa [show 2 * kIdx n j + 1 ≠ n by omega,
            show 2 * kIdx n j + 1 ≠ 2 * kIdx n j by omega] using this
        subst hσeq; subst hτeq; subst hρeq
        have h1mem : (1 : S3Sum) ∈
            ({g * s3Single n σ, g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ} :
              Finset S3Sum) := hpair ▸ by simp only [Finset.mem_insert, Finset.mem_singleton,
                  true_or]
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1mem
        rcases h1mem with h | h
        · have hg : g = s3Single n σ := by
            have := congrArg (fun x ↦ x * s3Single n σ) h
            rw [one_mul, mul_assoc, s3Single_mul_same, hσ.2, s3Single_one, mul_one] at this
            exact this.symm
          simp only [hw, hg, Finset.mem_insert, Finset.mem_singleton, true_or]
        · have hg : g = s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ := by
            have := congrArg
              (fun x ↦ x * (s3Single (2 * kIdx n j + 1) ρ * s3Single (2 * kIdx n j) τ)) h
            have hmul : g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ *
                (s3Single (2 * kIdx n j + 1) ρ * s3Single (2 * kIdx n j) τ) = g := by
              rw [mul_assoc (g * s3Single (2 * kIdx n j) τ),
                ← mul_assoc (s3Single (2 * kIdx n j + 1) ρ), s3Single_mul_same, hρ.2,
                s3Single_one, one_mul, mul_assoc g, s3Single_mul_same, hτ.2, s3Single_one, mul_one]
            rw [one_mul, hmul, s3Single_comm (by omega)] at this
            exact this.symm
          simp only [hw, hg, Finset.mem_insert, Finset.mem_singleton, or_true]
  · exact ⟨∅, fun w hw ↦ (hex ⟨w, hw⟩).elim, by simp only [Finset.card_empty, zero_le]⟩

public theorem s3sTouch_left (h a b c : S3Sum) :
    s3sTouch (h * a) (h * b) (h * c) ↔ s3sTouch a b c := by
  have hedge : s3sEdge (h * a) (h * b) (h * c) ↔ s3sEdge a b c := by
    constructor
    · rintro ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
      refine ⟨h⁻¹ * g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (h * w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Sum, h * w = p ↔ w = h⁻¹ * p := fun p ↦
        ⟨fun hp ↦ by rw [← hp, inv_mul_cancel_left], fun hp ↦ by rw [hp, mul_inv_cancel_left]⟩
      simpa only [mul_assoc, hmul, inv_mul_cancel_left] using hw
    · rintro ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
      refine ⟨h * g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (h⁻¹ * w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Sum, h⁻¹ * w = p ↔ w = h * p := fun p ↦
        ⟨fun hp ↦ by rw [← hp, mul_inv_cancel_left], fun hp ↦ by rw [hp, inv_mul_cancel_left]⟩
      simpa only [mul_assoc, hmul] using hw
  simp only [s3sTouch, ne_eq, mul_right_inj, hedge]

public theorem s3sTouch_right (h a b c : S3Sum) :
    s3sTouch (a * h) (b * h) (c * h) ↔ s3sTouch a b c := by
  have hedge : s3sEdge (a * h) (b * h) (c * h) ↔ s3sEdge a b c := by
    constructor
    · rintro ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
      refine ⟨g * h⁻¹, n, j, h.val n * σ * (h.val n)⁻¹,
        h.val (2 * kIdx n j) * τ * (h.val (2 * kIdx n j))⁻¹,
        h.val (2 * kIdx n j + 1) * ρ * (h.val (2 * kIdx n j + 1))⁻¹, hj,
        by simpa only [ne_eq, inv_inv] using (isTransp_conj (h.val n)⁻¹ σ).mpr hσ,
        by simpa only [ne_eq, inv_inv] using (isTransp_conj (h.val (2 * kIdx n j))⁻¹ τ).mpr hτ,
        by simpa using (isTransp_conj (h.val (2 * kIdx n j + 1))⁻¹ ρ).mpr hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w * h)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Sum, w * h = p ↔ w = p * h⁻¹ := fun p ↦
        ⟨fun hp ↦ by rw [← hp, mul_inv_cancel_right], fun hp ↦ by rw [hp, inv_mul_cancel_right]⟩
      have h1 : g * h⁻¹ * s3Single n (h.val n * σ * (h.val n)⁻¹) = g * s3Single n σ * h⁻¹ := by
        have hc : h * s3Single n σ * h⁻¹ = s3Single n (h.val n * σ * (h.val n)⁻¹) := by
          have hc0 := s3Single_conj h⁻¹ n σ
          have hinv1 : (h⁻¹).val n = (h.val n)⁻¹ := rfl
          rw [inv_inv, hinv1, inv_inv] at hc0
          exact hc0
        rw [← hc]; group
      have h2 : g * h⁻¹ *
          s3Single (2 * kIdx n j) (h.val (2 * kIdx n j) * τ * (h.val (2 * kIdx n j))⁻¹) *
          s3Single (2 * kIdx n j + 1)
            (h.val (2 * kIdx n j + 1) * ρ * (h.val (2 * kIdx n j + 1))⁻¹) =
          g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ * h⁻¹ := by
        have hc1 : h * s3Single (2 * kIdx n j) τ * h⁻¹ =
            s3Single (2 * kIdx n j) (h.val (2 * kIdx n j) * τ * (h.val (2 * kIdx n j))⁻¹) := by
          have hc0 := s3Single_conj h⁻¹ (2 * kIdx n j) τ
          have hinv1 : (h⁻¹).val (2 * kIdx n j) = (h.val (2 * kIdx n j))⁻¹ := rfl
          rw [inv_inv, hinv1, inv_inv] at hc0
          exact hc0
        have hc2 : h * s3Single (2 * kIdx n j + 1) ρ * h⁻¹ =
            s3Single (2 * kIdx n j + 1)
              (h.val (2 * kIdx n j + 1) * ρ * (h.val (2 * kIdx n j + 1))⁻¹) := by
          have hc0 := s3Single_conj h⁻¹ (2 * kIdx n j + 1) ρ
          have hinv1 : (h⁻¹).val (2 * kIdx n j + 1) = (h.val (2 * kIdx n j + 1))⁻¹ := rfl
          rw [inv_inv, hinv1, inv_inv] at hc0
          exact hc0
        rw [← hc1, ← hc2]; group
      simpa only [ne_eq, h1, h2, hmul, mul_inv_cancel_right] using hw
    · rintro ⟨g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩
      refine ⟨g * h, n, j, (h.val n)⁻¹ * σ * h.val n,
        (h.val (2 * kIdx n j))⁻¹ * τ * h.val (2 * kIdx n j),
        (h.val (2 * kIdx n j + 1))⁻¹ * ρ * h.val (2 * kIdx n j + 1), hj,
        (isTransp_conj (h.val n) σ).mpr hσ,
        (isTransp_conj (h.val (2 * kIdx n j)) τ).mpr hτ,
        (isTransp_conj (h.val (2 * kIdx n j + 1)) ρ).mpr hρ, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w * h⁻¹)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      have hmul : ∀ p : S3Sum, w * h⁻¹ = p ↔ w = p * h := fun p ↦
        ⟨fun hp ↦ by rw [← hp, inv_mul_cancel_right], fun hp ↦ by rw [hp, mul_inv_cancel_right]⟩
      have h1 : g * h * s3Single n ((h.val n)⁻¹ * σ * h.val n) = g * s3Single n σ * h := by
        rw [← s3Single_conj h n σ]; group
      have h2 : g * h *
          s3Single (2 * kIdx n j) ((h.val (2 * kIdx n j))⁻¹ * τ * h.val (2 * kIdx n j)) *
          s3Single (2 * kIdx n j + 1)
            ((h.val (2 * kIdx n j + 1))⁻¹ * ρ * h.val (2 * kIdx n j + 1)) =
          g * s3Single (2 * kIdx n j) τ * s3Single (2 * kIdx n j + 1) ρ * h := by
        rw [← s3Single_conj h (2 * kIdx n j) τ, ← s3Single_conj h (2 * kIdx n j + 1) ρ]; group
      simpa only [ne_eq, h1, h2, hmul] using hw
  simp only [s3sTouch, ne_eq, mul_left_inj, hedge]

private theorem s3sEdge_ne {u v w : S3Sum} (h : s3sEdge u v w) : u ≠ v ∧ u ≠ w ∧ v ≠ w := by
  obtain ⟨g, n, j, σ, τ, ρ, _, hσ, hτ, hρ, heq⟩ := h
  obtain ⟨hne1, hne2, hne3⟩ := s3s_triple_ne (g := g) (n := n) (j := j) hσ hτ hρ
  have h3 : ({u, v, w} : Finset S3Sum).card = 3 := by
    rw [heq, Finset.card_insert_of_notMem (by simp [hne1, hne2]), Finset.card_pair hne3]
  refine ⟨fun he ↦ ?_, fun he ↦ ?_, fun he ↦ ?_⟩
  · subst he; have : ({u, u, w} : Finset S3Sum).card ≤ 2 := by
      rw [Finset.insert_eq_of_mem (by simp)]; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, u} : Finset S3Sum).card ≤ 2 := by
      have he : ({u, v, u} : Finset S3Sum) = {v, u} := by ext z; simp only [Finset.mem_insert,
          Finset.mem_singleton, or_comm, true_or, Finset.insert_eq_of_mem]
      rw [he]; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, v} : Finset S3Sum).card ≤ 2 := by
      have he : ({u, v, v} : Finset S3Sum) = {u, v} := by ext z; simp only [Finset.mem_singleton,
          Finset.insert_eq_of_mem, Finset.mem_insert]
      rw [he]; exact Finset.card_le_two
    omega

private theorem s3Sum_ind {P : S3Sum → Prop} (h1 : P 1)
    (hstep : ∀ x n σ, IsTransp σ → P x → P (x * s3Single n σ)) (x : S3Sum) : P x := by
  have hgen : ∀ x n γ, P x → P (x * s3Single n γ) := fun x n γ hx ↦ by
    rcases s3_gen_transp γ with rfl | htr | ⟨τ₁, τ₂, hτ1, hτ2, rfl⟩
    · simpa only [s3Single_one, mul_one] using hx
    · exact hstep x n γ htr hx
    · rw [← s3Single_mul_same, ← mul_assoc]
      exact hstep _ n τ₂ hτ2 (hstep x n τ₁ hτ1 hx)
  suffices h : ∀ (S : Finset ℕ) (x : S3Sum), s3Supp x ⊆ S → P x from h (s3Supp x) x Subset.rfl
  intro S
  induction S using Finset.induction with
  | empty =>
    intro x hx
    have hx1 : x = 1 := Subtype.ext (funext fun k ↦ by
      by_contra hne; exact Finset.notMem_empty k (hx (mem_s3Supp.mpr hne)))
    rwa [hx1]
  | insert a s ha ih =>
    intro x hx
    let y := x * s3Single a (x.val a)⁻¹
    have hy_sub : s3Supp y ⊆ s := by
      intro k hk
      have hky : y.val k ≠ 1 := mem_s3Supp.mp hk
      by_cases hka : k = a
      · subst hka
        exfalso; apply hky
        change x.val k * (if k = k then (x.val k)⁻¹ else 1) = 1
        simp only [ne_eq, ↓reduceIte, mul_inv_cancel]
      · have hkx : k ∈ s3Supp x := mem_s3Supp.mpr fun h1 ↦ hky (by
          change x.val k * (if k = a then (x.val a)⁻¹ else 1) = 1; simp [h1, hka])
        exact (Finset.mem_insert.mp (hx hkx)).resolve_left hka
    have hx_eq : x = y * s3Single a (x.val a) := by
      dsimp only [ne_eq, y]
      rw [mul_assoc, s3Single_mul_same, inv_mul_cancel, s3Single_one, mul_one]
    rw [hx_eq]
    exact hgen y a (x.val a) (ih y hy_sub)

private theorem s3sTouch_coordwise (f : S3Sum ≃ S3Sum)
    (hf : ∀ a b c, s3sTouch (f a) (f b) (f c) ↔ s3sTouch a b c)
    (hf1 : f 1 = 1) :
    (∀ x k, (f x).val k = (f (s3Single k (x.val k))).val k) ∧ (∀ x, s3Supp (f x) = s3Supp x) := by
  have hf_edge : ∀ a b c, s3sEdge (f a) (f b) (f c) ↔ s3sEdge a b c := by
    intro a b c
    constructor
    · intro h
      obtain ⟨h1, h2, h3⟩ := s3sEdge_ne h
      exact ((hf a b c).mp ⟨h1, h2, h3, h⟩).2.2.2
    · intro h
      obtain ⟨h1, h2, h3⟩ := s3sEdge_ne h
      exact ((hf a b c).mpr ⟨h1, h2, h3, h⟩).2.2.2
  have hstep_tr : ∀ (x : S3Sum) (n : ℕ) (σ : S3), IsTransp σ →
      ∃ σ', IsTransp σ' ∧ f (x * s3Single n σ) = f x * s3Single n σ' := by
    intro x n σ hσ
    let φ : S3Sum ≃ S3Sum := (Equiv.mulLeft x).trans (f.trans (Equiv.mulLeft (f x)⁻¹))
    have hφ : ∀ a b c, s3sEdge (φ a) (φ b) (φ c) ↔ s3sEdge a b c := fun a b c ↦ by
      have hL : ∀ (h u v w : S3Sum), s3sEdge (h * u) (h * v) (h * w) ↔ s3sEdge u v w := by
        intro h u v w
        constructor
        · intro he; obtain ⟨h1, h2, h3⟩ := s3sEdge_ne he
          exact ((s3sTouch_left h u v w).mp ⟨h1, h2, h3, he⟩).2.2.2
        · intro he; obtain ⟨h1, h2, h3⟩ := s3sEdge_ne he
          exact ((s3sTouch_left h u v w).mpr ⟨h1, h2, h3, he⟩).2.2.2
      change s3sEdge ((f x)⁻¹ * f (x * a)) ((f x)⁻¹ * f (x * b)) ((f x)⁻¹ * f (x * c)) ↔ _
      rw [hL, hf_edge, hL]
    have hφ1 : φ 1 = 1 := by change (f x)⁻¹ * f (x * 1) = 1; simp only [mul_one, inv_mul_cancel]
    set v := φ (s3Single n σ)
    have hv1 : v ≠ 1 := by
      rw [← hφ1]; exact φ.injective.ne fun h ↦ by
        have := congrArg (fun z ↦ (s3Supp z).card) h
        rw [s3Supp_single hσ.1, s3Supp_one, Finset.card_singleton, Finset.card_empty] at this
        omega
    have hex_tr : ∃ m σ', IsTransp σ' ∧ v = s3Single m σ' := by
      by_contra hnot
      obtain ⟨T, hT, hTle⟩ := s3s_deg_other hv1 hnot
      obtain ⟨hS, hSc⟩ := s3s_deg_single n hσ
      exact not_card_witness_le φ hφ (fun w hw ↦ (hS w).mp hw)
        (fun w hw ↦ hT w (by simpa only [hφ1, v] using hw)) (by omega)
    obtain ⟨m, σ', hσ', hv_eq⟩ := hex_tr
    have hcard_eq : 18 * (n + 3) = 18 * (m + 3) := by
      obtain ⟨hSn, hcn⟩ := s3s_deg_single n hσ
      obtain ⟨hSm, hcm⟩ := s3s_deg_single m hσ'
      rw [← hcn, ← hcm]
      exact card_witness_eq φ hφ hSn (fun w ↦ by simpa [hφ1, v, hv_eq] using hSm w)
    have hnm : n = m := by omega
    subst hnm
    refine ⟨σ', hσ', ?_⟩
    have hv_def : (f x)⁻¹ * f (x * s3Single n σ) = s3Single n σ' := hv_eq
    have := congrArg (fun z ↦ f x * z) hv_def
    simpa only [← mul_assoc, mul_inv_cancel, one_mul] using this
  have hstep_gen : ∀ (x : S3Sum) (n : ℕ) (γ : S3) (k : ℕ), k ≠ n →
      (f (x * s3Single n γ)).val k = (f x).val k := by
    intro x n γ k hkn
    rcases s3_gen_transp γ with rfl | htr | ⟨τ₁, τ₂, h1, h2, rfl⟩
    · simp only [ne_eq, s3Single_one, mul_one]
    · obtain ⟨σ', _, heq⟩ := hstep_tr x n γ htr
      rw [heq]; change (f x).val k * (if k = n then σ' else 1) = (f x).val k
      simp only [ne_eq, hkn, ↓reduceIte, mul_one]
    · rw [← s3Single_mul_same, ← mul_assoc]
      obtain ⟨σ₂, _, heq2⟩ := hstep_tr (x * s3Single n τ₁) n τ₂ h2
      obtain ⟨σ₁, _, heq1⟩ := hstep_tr x n τ₁ h1
      rw [heq2, heq1]
      change (f x).val k * (if k = n then σ₁ else 1) * (if k = n then σ₂ else 1) = (f x).val k
      simp only [ne_eq, hkn, ↓reduceIte, mul_one]
  have hcoord_eq : ∀ (x y : S3Sum) (k : ℕ), x.val k = y.val k → (f x).val k = (f y).val k := by
    intro x y k hxy
    have hd : (x⁻¹ * y).val k = 1 := by
      change (x.val k)⁻¹ * y.val k = 1; rw [hxy, inv_mul_cancel]
    have haux : ∀ (z : S3Sum), z.val k = 1 → (f (x * z)).val k = (f x).val k := by
      suffices ∀ (S : Finset ℕ) (z : S3Sum), s3Supp z ⊆ S → k ∉ S →
          (f (x * z)).val k = (f x).val k by
        intro z hz
        exact this (s3Supp z) z Subset.rfl (fun hm ↦ mem_s3Supp.mp hm hz)
      intro S
      induction S using Finset.induction with
      | empty =>
        intro z hz _
        have hz1 : z = 1 := Subtype.ext (funext fun m ↦ by
          by_contra hne; exact Finset.notMem_empty m (hz (mem_s3Supp.mpr hne)))
        simp only [ne_eq, hz1, mul_one]
      | insert a s ha ih =>
        intro z hz hk
        have hka : k ≠ a := fun h ↦ hk (h ▸ Finset.mem_insert_self a s)
        have hks : k ∉ s := fun h ↦ hk (Finset.mem_insert_of_mem h)
        let z' := z * s3Single a (z.val a)⁻¹
        have hz'_sub : s3Supp z' ⊆ s := by
          intro m hm
          have hmz' : z'.val m ≠ 1 := mem_s3Supp.mp hm
          by_cases hma : m = a
          · subst hma; exfalso; apply hmz'
            change z.val m * (if m = m then (z.val m)⁻¹ else 1) = 1; simp only [ne_eq, ↓reduceIte,
                mul_inv_cancel]
          · have hmz : m ∈ s3Supp z := mem_s3Supp.mpr fun h1 ↦ hmz' (by
              change z.val m * (if m = a then (z.val a)⁻¹ else 1) = 1; simp [h1, hma])
            exact (Finset.mem_insert.mp (hz hmz)).resolve_left hma
        have hz_eq : z = z' * s3Single a (z.val a) := by
          dsimp [z']; rw [mul_assoc, s3Single_mul_same, inv_mul_cancel, s3Single_one, mul_one]
        rw [hz_eq, ← mul_assoc, hstep_gen (x * z') a (z.val a) k hka]
        exact ih z' hz'_sub hks
    have hmul : x * (x⁻¹ * y) = y := mul_inv_cancel_left x y
    simpa only [ne_eq, hmul] using (haux (x⁻¹ * y) hd).symm
  have hcw : ∀ x k, (f x).val k = (f (s3Single k (x.val k))).val k := fun x k ↦
    hcoord_eq x (s3Single k (x.val k)) k (by simp only [ne_eq, s3Single_apply, ↓reduceIte])
  exact ⟨hcw, fun x ↦ by
    ext k
    simp only [mem_s3Supp]
    constructor
    · intro hfx hx1
      have := hcoord_eq x 1 k hx1
      rw [hf1] at this
      exact hfx this
    · intro hxk hfx1
      have h1 : (f (s3Single k (x.val k))).val k = 1 := by rw [← hcw x k]; exact hfx1
      have hfeq : f (s3Single k (x.val k)) = 1 := Subtype.ext (funext fun m ↦ by
        by_cases hmk : m = k
        · subst hmk; exact h1
        · have := hcoord_eq (s3Single k (x.val k)) 1 m (by simp [s3Single_apply, hmk]; rfl)
          rw [hf1] at this; exact this)
      have := f.injective (hfeq.trans hf1.symm)
      have hval := congrArg (fun z : S3Sum ↦ z.val k) this
      change (if k = k then x.val k else 1) = (1 : S3) at hval
      exact hxk (by simpa only [ne_eq, ↓reduceIte] using hval)⟩

public theorem s3Sum_kill_step (idx : ℕ × {g : S3 // g ≠ 1}) (D T : Finset S3Sum) :
    ∃ (w : S3Sum) (C : Finset S3Sum),
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ ({x : S3Sum | (s3Supp x).card = 1} : Set S3Sum)) ∧
      (∀ t₁ ∈ T, ∀ t₂ ∈ T, ∀ d ∈ D, ¬s3sTouch (t₁ * w) (t₂ * w) d) ∧
      (∀ t ∈ T, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ¬s3sTouch (t * w) d₁ d₂) ∧
      (∀ v ∈ C, v ∉ D) ∧
      (∀ v ∈ C, ∀ t ∈ T, v = t * w → t ∈ ({x : S3Sum | (s3Supp x).card = 1} : Set S3Sum)) ∧
      (∀ f : S3Sum ≃ S3Sum,
        ((∀ x k, (f x).val k = (f (s3Single k (x.val k))).val k) ∧
          (∀ x, s3Supp (f x) = s3Supp x) ∧
          (f (s3Single idx.1 idx.2.val)).val idx.1 ≠ idx.2.val) → f w ∈ C) := by
  rcases idx with ⟨n, g⟩
  let M : ℕ := D.sup (fun x ↦ (s3Supp x).sup id + 1) +
    T.sup (fun x ↦ (s3Supp x).sup id + 1) + n + 1
  let s0 : S3 := Equiv.swap 0 1
  let w : S3Sum := s3Single n g.val * s3Single M s0 * s3Single (M + 1) s0 *
    s3Single (M + 2) s0 * s3Single (M + 3) s0
  let A : Finset S3 := Finset.univ.filter fun τ : S3 ↦ τ ≠ 1 ∧ τ ≠ g.val
  let B : Finset S3 := Finset.univ.filter fun τ : S3 ↦ τ ≠ 1
  let Q := A ×ˢ (B ×ˢ (B ×ˢ (B ×ˢ B)))
  let C : Finset S3Sum := Q.image fun q ↦
    s3Single n q.1 * s3Single M q.2.1 * s3Single (M + 1) q.2.2.1 *
      s3Single (M + 2) q.2.2.2.1 * s3Single (M + 3) q.2.2.2.2
  have ht_lt : ∀ t ∈ T, ∀ k ∈ s3Supp t, k < M := fun t ht k hk ↦ by
    have h1 : k ≤ (s3Supp t).sup id := Finset.le_sup (f := id) hk
    have h2 := Finset.le_sup (f := fun x : S3Sum ↦ (s3Supp x).sup id + 1) ht
    omega
  have hd_lt : ∀ d ∈ D, ∀ k ∈ s3Supp d, k < M := fun d hd k hk ↦ by
    have h1 : k ≤ (s3Supp d).sup id := Finset.le_sup (f := id) hk
    have h2 := Finset.le_sup (f := fun x : S3Sum ↦ (s3Supp x).sup id + 1) hd
    omega
  have h4card : ({M, M + 1, M + 2, M + 3} : Finset ℕ).card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp),
      Finset.card_insert_of_notMem (by simp), Finset.card_pair (by omega)]
  have hw_val_ge : ∀ k ∈ ({M, M + 1, M + 2, M + 3} : Finset ℕ), w.val k = s0 := by
    intro k hk
    simp only [Finset.mem_insert, Finset.mem_singleton] at hk
    change (if k = n then g.val else 1) * (if k = M then s0 else 1) *
      (if k = M + 1 then s0 else 1) * (if k = M + 2 then s0 else 1) *
      (if k = M + 3 then s0 else 1) = s0
    rcases hk with rfl | rfl | rfl | rfl <;>
      simp [show M ≠ n by omega, show M + 1 ≠ n by omega, show M + 2 ≠ n by omega,
        show M + 3 ≠ n by omega]
  have hcard4 : ∀ t ∈ T, ∀ d ∈ D, 4 ≤ (s3Supp ((t * w)⁻¹ * d)).card := by
    intro t ht d hd
    have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆ s3Supp ((t * w)⁻¹ * d) := by
      intro k hk
      have htk : t.val k = 1 := by
        by_contra hne
        have := ht_lt t ht k (mem_s3Supp.mpr hne)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
      have hdk : d.val k = 1 := by
        by_contra hne
        have := hd_lt d hd k (mem_s3Supp.mpr hne)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
      rw [mem_s3Supp]
      change (t.val k * w.val k)⁻¹ * d.val k ≠ 1
      rw [htk, hdk, hw_val_ge k hk, one_mul, mul_one]
      exact inv_ne_one.mpr isTransp_swap01.1
    exact h4card ▸ Finset.card_le_card hsub
  have hcard_tw : ∀ t ∈ T, 4 ≤ (s3Supp (t * w)).card := by
    intro t ht
    have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆ s3Supp (t * w) := by
      intro k hk
      have htk : t.val k = 1 := by
        by_contra hne
        have := ht_lt t ht k (mem_s3Supp.mpr hne)
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
      rw [mem_s3Supp]
      change t.val k * w.val k ≠ 1
      rw [htk, hw_val_ge k hk, one_mul]
      exact isTransp_swap01.1
    exact h4card ▸ Finset.card_le_card hsub
  have hdiff_le3 : ∀ a b c : S3Sum, s3sTouch a b c → (s3Supp (a⁻¹ * b)).card ≤ 3 := by
    intro a b c ⟨hab, _, _, g', n', j', σ, τ, ρ, _, hσ, hτ, hρ, heq⟩
    rcases s3s_pair_cases hσ hτ hρ hab heq with ⟨hr, _, _⟩ | ⟨hr, _, _⟩ | ⟨hr, _, _⟩
    · rw [hr, (s3s_triple_cards (n := n') (j := j') hσ hτ hρ).1]; omega
    · rw [hr, (s3s_triple_cards (n := n') (j := j') hσ hτ hρ).2.1]; omega
    · rw [hr, (s3s_triple_cards (n := n') (j := j') hσ hτ hρ).2.2]
  refine ⟨w, C,
    fun t ht hm ↦ by
      have := hcard4 t ht (t * w) hm
      rw [inv_mul_cancel, s3Supp_one, Finset.card_empty] at this; omega,
    fun t ht hres ↦ by
      have := hcard_tw t ht
      change (s3Supp (t * w)).card = 1 at hres; omega,
    fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_,
    fun v hv hm ↦ ?_, fun v hv t ht hvt ↦ ?_, fun f ⟨hcw, hsupp, hneq⟩ ↦ ?_⟩
  · have hswap : s3sTouch (t₁ * w) d (t₂ * w) := by
      obtain ⟨h1, h2, h3, g', n', j', σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩ := htouch
      refine ⟨h2, h1, h3.symm, g', n', j', σ, τ, ρ, hj, hσ, hτ, hρ, ?_⟩
      rw [← heq]; congr 1; exact Finset.pair_comm _ _
    have := hdiff_le3 _ _ _ hswap; have := hcard4 t₁ ht₁ d hd; omega
  · have := hdiff_le3 _ _ _ htouch; have := hcard4 t ht d₁ hd₁; omega
  · obtain ⟨⟨a0, b0, b1, b2, b3⟩, hq, rfl⟩ := Finset.mem_image.mp hv
    simp only [Q, A, B, Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and] at hq
    have hMmem : M ∈ s3Supp (s3Single n a0 * s3Single M b0 * s3Single (M + 1) b1 *
        s3Single (M + 2) b2 * s3Single (M + 3) b3) := by
      rw [mem_s3Supp]
      change (if M = n then a0 else 1) * (if M = M then b0 else 1) *
        (if M = M + 1 then b1 else 1) * (if M = M + 2 then b2 else 1) *
        (if M = M + 3 then b3 else 1) ≠ 1
      simp [show M ≠ n by omega, hq.2.1]
    exact absurd (hd_lt _ hm M hMmem) (by omega)
  · obtain ⟨⟨a0, b0, b1, b2, b3⟩, hq, rfl⟩ := Finset.mem_image.mp hv
    simp only [Q, A, B, Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and] at hq
    have htsupp : s3Supp t = {n} := by
      ext k
      simp only [mem_s3Supp, Finset.mem_singleton]
      constructor
      · intro htk
        have hklt := ht_lt t ht k (mem_s3Supp.mpr htk)
        by_contra hkn
        have hval := congrArg (fun z : S3Sum ↦ z.val k) hvt
        change (if k = n then a0 else 1) * (if k = M then b0 else 1) *
            (if k = M + 1 then b1 else 1) * (if k = M + 2 then b2 else 1) *
            (if k = M + 3 then b3 else 1) =
          t.val k * ((if k = n then g.val else 1) * (if k = M then s0 else 1) *
            (if k = M + 1 then s0 else 1) * (if k = M + 2 then s0 else 1) *
            (if k = M + 3 then s0 else 1)) at hval
        simp only [hkn, show k ≠ M by omega, show k ≠ M + 1 by omega,
          show k ≠ M + 2 by omega, show k ≠ M + 3 by omega, ite_false, mul_one] at hval
        exact htk hval.symm
      · intro hkn
        rw [hkn]
        have hval := congrArg (fun z : S3Sum ↦ z.val n) hvt
        change (if n = n then a0 else 1) * (if n = M then b0 else 1) *
            (if n = M + 1 then b1 else 1) * (if n = M + 2 then b2 else 1) *
            (if n = M + 3 then b3 else 1) =
          t.val n * ((if n = n then g.val else 1) * (if n = M then s0 else 1) *
            (if n = M + 1 then s0 else 1) * (if n = M + 2 then s0 else 1) *
            (if n = M + 3 then s0 else 1)) at hval
        simp only [ite_true, show n ≠ M by omega, show n ≠ M + 1 by omega,
          show n ≠ M + 2 by omega, show n ≠ M + 3 by omega, ite_false, mul_one] at hval
        intro ht1
        rw [ht1, one_mul] at hval
        exact hq.1.2 hval
    change (s3Supp t).card = 1
    rw [htsupp, Finset.card_singleton]
  · have hnM : n < M := by omega
    have hw_supp : s3Supp w = {n, M, M + 1, M + 2, M + 3} := by
      ext k
      simp only [mem_s3Supp, Finset.mem_insert, Finset.mem_singleton]
      change (if k = n then g.val else 1) * (if k = M then s0 else 1) *
        (if k = M + 1 then s0 else 1) * (if k = M + 2 then s0 else 1) *
        (if k = M + 3 then s0 else 1) ≠ 1 ↔ _
      by_cases h0 : k = n
      · rw [h0]; simp [show n ≠ M by omega, show n ≠ M + 1 by omega,
          show n ≠ M + 2 by omega, show n ≠ M + 3 by omega, g.property]
      · by_cases h1 : k = M
        · rw [h1]; simp [show M ≠ n by omega, s0, isTransp_swap01.1]
        · by_cases h2 : k = M + 1
          · rw [h2]; simp [show M + 1 ≠ n by omega, s0, isTransp_swap01.1]
          · by_cases h3 : k = M + 2
            · rw [h3]; simp [show M + 2 ≠ n by omega, s0, isTransp_swap01.1]
            · by_cases h4 : k = M + 3
              · rw [h4]; simp [show M + 3 ≠ n by omega, s0, isTransp_swap01.1]
              · simp only [h0, ↓reduceIte, h1, mul_one, h2, h3, h4, ne_eq, not_true_eq_false,
                  or_self]
    have hfw_supp : s3Supp (f w) = {n, M, M + 1, M + 2, M + 3} := (hsupp w).trans hw_supp
    have hwn : w.val n = g.val := by
      change (if n = n then g.val else 1) * (if n = M then s0 else 1) *
        (if n = M + 1 then s0 else 1) * (if n = M + 2 then s0 else 1) *
        (if n = M + 3 then s0 else 1) = g.val
      simp [show n ≠ M by omega, show n ≠ M + 1 by omega,
        show n ≠ M + 2 by omega, show n ≠ M + 3 by omega]
    have hfwn : (f w).val n ≠ g.val := by rw [hcw w n, hwn]; exact hneq
    refine Finset.mem_image.mpr
      ⟨((f w).val n, (f w).val M, (f w).val (M + 1), (f w).val (M + 2), (f w).val (M + 3)),
        ?_, ?_⟩
    · have hne1 : ∀ k ∈ ({n, M, M + 1, M + 2, M + 3} : Finset ℕ), (f w).val k ≠ 1 := fun k hk ↦
        mem_s3Supp.mp (hfw_supp ▸ hk)
      simp [Q, A, B, hfwn, hne1 n (by simp), hne1 M (by simp), hne1 (M + 1) (by simp),
        hne1 (M + 2) (by simp), hne1 (M + 3) (by simp)]
    · refine Subtype.ext (funext fun k ↦ ?_)
      change (if k = n then (f w).val n else 1) * (if k = M then (f w).val M else 1) *
        (if k = M + 1 then (f w).val (M + 1) else 1) *
        (if k = M + 2 then (f w).val (M + 2) else 1) *
        (if k = M + 3 then (f w).val (M + 3) else 1) = (f w).val k
      by_cases h0 : k = n
      · rw [h0]; simp [show n ≠ M by omega, show n ≠ M + 1 by omega,
          show n ≠ M + 2 by omega, show n ≠ M + 3 by omega]
      · by_cases h1 : k = M
        · rw [h1]; simp [show M ≠ n by omega]
        · by_cases h2 : k = M + 1
          · rw [h2]; simp [show M + 1 ≠ n by omega]
          · by_cases h3 : k = M + 2
            · rw [h3]; simp [show M + 2 ≠ n by omega]
            · by_cases h4 : k = M + 3
              · rw [h4]; simp [show M + 3 ≠ n by omega]
              · simp only [h0, h1, h2, h3, h4, ite_false, mul_one]
                by_contra hne
                have hk := mem_s3Supp.mpr (Ne.symm hne)
                rw [hfw_supp] at hk
                simp only [Finset.mem_insert, h0, h1, h2, h3, Finset.mem_singleton, h4,
                    or_self] at hk

/-- Internal helper `S3SumData` for `AgyHomeoContactGroups`. -/
@[expose] public def S3SumData : BiHyperData where
  G := S3Sum
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := countable_s3Sum
  instInf := Infinite.of_injective (fun n : ℕ ↦ s3Single n (Equiv.swap 0 1)) fun m n h ↦ by
    have := congrArg s3Supp h
    rw [s3Supp_single isTransp_swap01.1, s3Supp_single isTransp_swap01.1] at this
    exact Finset.singleton_injective this
  Touch := s3sTouch
  touch_ne _ _ _ h := ⟨h.1, h.2.1, h.2.2.1⟩
  touch_symm12 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩ := h
    exact ⟨h1.symm, h3, h2, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, by rw [← heq, Finset.insert_comm]⟩
  touch_symm23 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩ := h
    exact ⟨h2, h1, h3.symm, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, by
      rw [← heq]; congr 1; exact Finset.pair_comm _ _⟩
  touch_left := s3sTouch_left
  touch_right := s3sTouch_right
  connected P hP a b := by
    have hstep : ∀ (x : S3Sum) (n : ℕ) (σ : S3), IsTransp σ → P x → P (x * s3Single n σ) := by
      intro x n σ hσ hx
      have hne := s3s_triple_ne (g := x) (n := n) (j := 0) hσ isTransp_swap01 isTransp_swap01
      exact (hP x (x * s3Single n σ)
        ⟨x * s3Single (2 * kIdx n 0) (Equiv.swap 0 1) *
          s3Single (2 * kIdx n 0 + 1) (Equiv.swap 0 1),
          hne.1, hne.2.1, hne.2.2, x, n, 0, σ, Equiv.swap 0 1, Equiv.swap 0 1,
          by omega, hσ, isTransp_swap01, isTransp_swap01, rfl⟩).mp hx
    have hstep_iff : ∀ (x : S3Sum) (n : ℕ) (σ : S3), IsTransp σ →
        (P x ↔ P 1) → (P (x * s3Single n σ) ↔ P 1) := by
      intro x n σ hσ hx
      have hne := s3s_triple_ne (g := x) (n := n) (j := 0) hσ isTransp_swap01 isTransp_swap01
      exact (hP x (x * s3Single n σ)
        ⟨x * s3Single (2 * kIdx n 0) (Equiv.swap 0 1) *
          s3Single (2 * kIdx n 0 + 1) (Equiv.swap 0 1),
          hne.1, hne.2.1, hne.2.2, x, n, 0, σ, Equiv.swap 0 1, Equiv.swap 0 1,
          by omega, hσ, isTransp_swap01, isTransp_swap01, rfl⟩).symm.trans hx
    have h0 : ∀ x : S3Sum, P x ↔ P 1 := s3Sum_ind Iff.rfl hstep_iff
    exact (h0 a).trans (h0 b).symm
  Reserved := {x : S3Sum | (s3Supp x).card = 1}
  one_not_mem_reserved h := by simp only [mem_ofPred_eq, s3Supp_one, Finset.card_empty,
      zero_ne_one] at h
  avoid_comm D T := by
    let M : ℕ := D.sup (fun x ↦ (s3Supp x).sup id + 1) +
      T.sup (fun x ↦ (s3Supp x).sup id + 1) + 1
    let s0 : S3 := Equiv.swap 0 1
    let w : S3Sum := s3Single M s0 * s3Single (M + 1) s0 * s3Single (M + 2) s0 * s3Single (M + 3) s0
    have ht_lt : ∀ t ∈ T, ∀ k ∈ s3Supp t, k < M := fun t ht k hk ↦ by
      have h1 : k ≤ (s3Supp t).sup id := Finset.le_sup (f := id) hk
      have h2 := Finset.le_sup (f := fun x : S3Sum ↦ (s3Supp x).sup id + 1) ht
      omega
    have hd_lt : ∀ d ∈ D, ∀ k ∈ s3Supp d, k < M := fun d hd k hk ↦ by
      have h1 : k ≤ (s3Supp d).sup id := Finset.le_sup (f := id) hk
      have h2 := Finset.le_sup (f := fun x : S3Sum ↦ (s3Supp x).sup id + 1) hd
      omega
    have hw_val : ∀ k : ℕ,
        w.val k = if k ∈ ({M, M + 1, M + 2, M + 3} : Finset ℕ) then s0 else 1 := by
      intro k
      change (if k = M then s0 else 1) * (if k = M + 1 then s0 else 1) *
        (if k = M + 2 then s0 else 1) * (if k = M + 3 then s0 else 1) = _
      simp only [Finset.mem_insert, Finset.mem_singleton]
      by_cases h0 : k = M <;> by_cases h1 : k = M + 1 <;>
        by_cases h2 : k = M + 2 <;> by_cases h3 : k = M + 3 <;>
        simp [h0, h1, h2, h3]
    have h4card : ({M, M + 1, M + 2, M + 3} : Finset ℕ).card = 4 := by
      rw [Finset.card_insert_of_notMem (by simp),
        Finset.card_insert_of_notMem (by simp), Finset.card_pair (by omega)]
    have hcard4 : ∀ t ∈ T, ∀ d ∈ D, 4 ≤ (s3Supp ((t * w)⁻¹ * d)).card := by
      intro t ht d hd
      have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆ s3Supp ((t * w)⁻¹ * d) := by
        intro k hk
        have htk : t.val k = 1 := by
          by_contra hne
          have := ht_lt t ht k (mem_s3Supp.mpr hne)
          simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
        have hdk : d.val k = 1 := by
          by_contra hne
          have := hd_lt d hd k (mem_s3Supp.mpr hne)
          simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
        rw [mem_s3Supp]
        change (t.val k * w.val k)⁻¹ * d.val k ≠ 1
        rw [htk, hdk, hw_val k, if_true_of hk, one_mul, mul_one]
        exact inv_ne_one.mpr isTransp_swap01.1
      exact h4card ▸ Finset.card_le_card hsub
    have hcard_tw : ∀ t ∈ T, 4 ≤ (s3Supp (t * w)).card := by
      intro t ht
      have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆ s3Supp (t * w) := by
        intro k hk
        have htk : t.val k = 1 := by
          by_contra hne
          have := ht_lt t ht k (mem_s3Supp.mpr hne)
          simp only [Finset.mem_insert, Finset.mem_singleton] at hk; omega
        rw [mem_s3Supp]
        change t.val k * w.val k ≠ 1
        rw [htk, hw_val k, if_true_of hk, one_mul]
        exact isTransp_swap01.1
      exact h4card ▸ Finset.card_le_card hsub
    have hdiff_le3 : ∀ a b c : S3Sum, s3sTouch a b c → (s3Supp (a⁻¹ * b)).card ≤ 3 := by
      intro a b c ⟨hab, _, _, g, n, j, σ, τ, ρ, _, hσ, hτ, hρ, heq⟩
      rcases s3s_pair_cases hσ hτ hρ hab heq with ⟨hr, _, _⟩ | ⟨hr, _, _⟩ | ⟨hr, _, _⟩
      · rw [hr, (s3s_triple_cards (n := n) (j := j) hσ hτ hρ).1]; omega
      · rw [hr, (s3s_triple_cards (n := n) (j := j) hσ hτ hρ).2.1]; omega
      · rw [hr, (s3s_triple_cards (n := n) (j := j) hσ hτ hρ).2.2]
    refine ⟨w, fun t ht ↦ Subtype.ext (funext fun k ↦ ?_),
      fun t ht hm ↦ by
        have := hcard4 t ht (t * w) hm
        rw [inv_mul_cancel, s3Supp_one, Finset.card_empty] at this; omega,
      fun t ht hres ↦ by
        have := hcard_tw t ht
        change (s3Supp (t * w)).card = 1 at hres; omega,
      fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_⟩
    · change t.val k * w.val k = w.val k * t.val k
      by_cases htk : t.val k = 1
      · simp only [ne_eq, htk, one_mul, mul_one]
      · have hlt := ht_lt t ht k (mem_s3Supp.mpr htk)
        have hnot : k ∉ ({M, M + 1, M + 2, M + 3} : Finset ℕ) := by simp; omega
        rw [hw_val k, if_false_of hnot]; simp only [ne_eq, mul_one, one_mul]
    · have hswap : s3sTouch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, heq⟩ := htouch
        refine ⟨h2, h1, h3.symm, g, n, j, σ, τ, ρ, hj, hσ, hτ, hρ, ?_⟩
        rw [← heq]; congr 1; exact Finset.pair_comm _ _
      have := hdiff_le3 _ _ _ hswap
      have := hcard4 t₁ ht₁ d hd
      omega
    · have := hdiff_le3 _ _ _ htouch
      have := hcard4 t ht d₁ hd₁
      omega
  KillIdx := ℕ × {g : S3 // g ≠ 1}
  instCountKill := inferInstance
  Kills idx f :=
    (∀ x k, (f x).val k = (f (s3Single k (x.val k))).val k) ∧
    (∀ x, s3Supp (f x) = s3Supp x) ∧
    (f (s3Single idx.1 idx.2.val)).val idx.1 ≠ idx.2.val
  catch_all f hf hf1 hne := by
    obtain ⟨hcw, hsupp⟩ := s3sTouch_coordwise f hf hf1
    by_contra hall
    push Not at hall
    apply hne
    refine Equiv.ext fun x ↦ Subtype.ext (funext fun k ↦ ?_)
    rw [hcw x k]
    by_cases h1 : x.val k = 1
    · rw [h1, s3Single_one, hf1]; exact h1.symm
    · exact hall (k, ⟨x.val k, h1⟩) hcw hsupp
  kill_step := s3Sum_kill_step


end TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups
