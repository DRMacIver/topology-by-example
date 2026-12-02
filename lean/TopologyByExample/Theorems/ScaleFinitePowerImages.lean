/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScaleTails
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Bounded images of every finite power of a scale space

A continuous map is bounded on one common scale tail. The remaining tuples
have a coordinate fixed at an earlier scale point, so their images are
bounded by induction on the number of coordinates. There are fewer than b
such slices, and the defining minimum of b combines their bounds. This proves
the full finite-power image theorem for the actual scale plus finite supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Every continuous image of any finite power of the scale space is eventually bounded. -/
theorem finite_power_images_bounded_aux
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f)) (n : ℕ) :
    ∀ (ι : Type) [Fintype ι], Fintype.card ι = n →
      ∀ Ψ : (ι → withFiniteSupport f) → ℕ → ℕ, Continuous Ψ → IsEventuallyBounded (range Ψ) := by
  classical
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro ι _ hcard Ψ hΨ
    let A := withFiniteSupport f
    let Φ (x : ι → A) := increasingMajorant (Ψ x)
    have hΦ : Continuous Φ := continuous_increasingMajorant.comp hΨ
    obtain ⟨a, gtail, htail⟩ := exists_bounded_tail_image f hf hinc hunbounded Φ hΦ
      (fun x ↦ (strictMono_increasingMajorant (Ψ x)).monotone)
    let K := ι × Iio a
    let J (k : K) := {j : ι // j ≠ k.1}
    let p (k : K) : A := ⟨rangeCode (f k.2.val), Or.inr (mem_range_self _)⟩
    let q (k : K) (z : J k → A) : ι → A :=
      (Homeomorph.funSplitAt A k.1).symm (p k, z)
    have hq (k : K) : Continuous (q k) :=
      (Homeomorph.funSplitAt A k.1).symm.continuous.comp
        (continuous_const.prodMk continuous_id)
    have hs (k : K) : IsEventuallyBounded (range (Φ ∘ q k)) := by
      have hJ : Fintype.card (J k) < n := by
        rw [← hcard]
        exact Fintype.card_subtype_lt (x := k.1) (not_not_intro rfl)
      exact ih (Fintype.card (J k)) hJ (J k) rfl (Φ ∘ q k) (hΦ.comp (hq k))
    choose g hg using hs
    have hK : #K < boundingNumber := by
      change #(ι × Iio a) < boundingNumber
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      exact Cardinal.mul_lt_of_lt aleph0_lt_boundingNumber.le
        (Cardinal.mk_le_aleph0.trans_lt aleph0_lt_boundingNumber) (cardinal_initial_boundingIndex a)
    obtain ⟨gbad, hbad⟩ := isEventuallyBounded_of_cardinal_lt
      (Cardinal.mk_range_le.trans_lt hK : #(range g) < boundingNumber)
    apply isEventuallyBounded_range_of_majorant Ψ
    refine ⟨fun m ↦ max (gtail m) (gbad m), ?_⟩
    rintro _ ⟨x, rfl⟩
    by_cases hx : x ∈ tailTuples f a
    · exact (htail _ (mem_image_of_mem Φ hx)).mono fun m hm ↦ hm.trans (le_max_left _ _)
    · have hxi : ∃ i, (x i).val ∉ tailPoints f a := by
        simpa only [tailTuples, mem_ofPred_eq, not_forall] using hx
      obtain ⟨i, hi⟩ := hxi
      have hex : ∃ b : Iio a, (x i).val = rangeCode (f b.val) := by
        rcases (x i).property with hfin | ⟨b, hb⟩
        · exact False.elim (hi (Or.inl hfin))
        · have hba : b < a := by
            by_contra! hab
            exact hi (Or.inr ⟨⟨b, hab⟩, hb⟩)
          exact ⟨⟨b, hba⟩, hb.symm⟩
      obtain ⟨b, hb⟩ := hex
      let k : K := (i, b)
      let z : J k → A := fun j ↦ x j.val
      have hp : x i = p k := Subtype.ext hb
      have hqx : q k z = x := by
        have he : (Homeomorph.funSplitAt A i) x = (p k, z) := Prod.ext hp rfl
        exact (congrArg (Homeomorph.funSplitAt A i).symm he).symm.trans
          ((Homeomorph.funSplitAt A i).symm_apply_apply x)
      have hslice : Φ x ≤ᶠ[atTop] g k := by
        have hh := hg k (Φ (q k z)) (mem_range_self z)
        rwa [hqx] at hh
      exact (hslice.trans (hbad (g k) (mem_range_self k))).mono
        fun m hm ↦ hm.trans (le_max_right _ _)

/-- The finite-power image theorem without a chosen cardinality presentation of the index set. -/
theorem finite_power_images_bounded {ι : Type} [Finite ι]
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f))
    (Ψ : (ι → withFiniteSupport f) → ℕ → ℕ) (hΨ : Continuous Ψ) :
    IsEventuallyBounded (range Ψ) := by
  let : Fintype ι := Fintype.ofFinite ι
  exact finite_power_images_bounded_aux f hf hinc hunbounded (Fintype.card ι) ι rfl Ψ hΨ

end TopologyByExample.ScaleSets
