/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScaleCodes
public import TopologyByExample.Theorems.ScaleImageControl
public import TopologyByExample.Theorems.MonotoneImages

/-!
# Bounded continuous images on a common scale tail

An unbounded increasing scale exceeds the compact-core control function on
an infinite set of indices. Every tuple of later scale points and finite-support
points satisfies the sparse-prefix condition eventually along those indices.
For increasing output functions this gives an eventual bound on the image of
one common tail in every finite power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Finite-support sequences satisfy the sparse-prefix condition eventually for any cutoffs. -/
theorem finiteSupport_sparse_eventually {x : ℕ → Bool} (hx : x ∈ finiteSupport)
    (g : ℕ → ℕ) :
    ∀ᶠ n in atTop, ((Finset.range (g n)).filter fun k ↦ x k = true).card ≤ n := by
  classical
  filter_upwards [eventually_ge_atTop hx.toFinset.card] with n hn
  apply (Finset.card_le_card ?_).trans hn
  intro k hk
  exact hx.mem_toFinset.mpr (Finset.mem_filter.mp hk).2

/-- A scale tail together with all finite-support points. -/
def tailPoints (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) : Set (ℕ → Bool) :=
  finiteSupport ∪ range (fun b : Ici a ↦ rangeCode (f b.val))

/-- A tuple belongs to the common tail when each coordinate does. -/
def tailTuples {ι : Type*} (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) :
    Set (ι → withFiniteSupport f) := {x | ∀ i, (x i).val ∈ tailPoints f a}

/-- All finite-power tail images of a continuous increasing-output map have a common bound. -/
theorem exists_bounded_tail_image {ι : Type*} [Finite ι]
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f))
    (Ψ : (ι → withFiniteSupport f) → ℕ → ℕ) (hΨ : Continuous Ψ)
    (hmono : ∀ x, Monotone (Ψ x)) :
    ∃ a : BoundingIndex, IsEventuallyBounded (Ψ '' tailTuples f a) := by
  classical
  obtain ⟨g, hg⟩ := exists_sparse_prefix_control (finiteSupport_subset_withFiniteSupport f) Ψ hΨ
  have hex : ∃ a, ¬f a ≤ᶠ[atTop] g := by
    by_contra! h
    exact hunbounded ⟨g, by rintro _ ⟨a, rfl⟩; exact h a⟩
  obtain ⟨a, ha⟩ := hex
  let I : Set ℕ := {n | g n < f a n}
  have hI : I.Infinite := by
    apply Nat.frequently_atTop_iff_infinite.mp
    change ¬(∀ᶠ n in atTop, f a n ≤ g n) at ha
    simpa only [Filter.Frequently, not_lt] using ha
  refine ⟨a, isEventuallyBounded_of_monotone_of_bound_on_infinite hI ?_ g ?_⟩
  · rintro _ ⟨x, _, rfl⟩
    exact hmono x
  · rintro _ ⟨x, hx, rfl⟩
    have hi (i : ι) : ∀ᶠ n in atTop, n ∈ I →
        ((Finset.range (g n)).filter fun k ↦ (x i).val k = true).card ≤ n := by
      rcases hx i with hfin | ⟨b, hb⟩
      · exact (finiteSupport_sparse_eventually hfin g).mono fun _ hn _ ↦ hn
      · have he : ∀ᶠ n in atTop, f a n ≤ f b.val n := by
          have hba : a ≤ b.val := b.property
          rcases hba.eq_or_lt with he | he
          · exact Eventually.of_forall fun _ ↦ he ▸ le_rfl
          · exact (hinc a b.val he).mono fun _ hn ↦ hn.le
        filter_upwards [he] with n hn hI
        rw [← hb]
        exact rangeCode_sparse_prefix (hf b.val) (hI.trans_le hn)
    filter_upwards [eventually_all.mpr hi] with n hn hI
    exact hg x n (fun i ↦ hn i hI)

end TopologyByExample.ScaleSets
