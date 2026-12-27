/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaNarrow.Group

/-!
# No branch of compatible finite-to-one initial segments

Open subgroup cosets in an ambient group can test agreement on initial segments.
No single element of the ambient group can pass every finite-fiber test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OmegaNarrow

open Order

/-- Some fiber of an integer-valued function on ω₁ is already infinite on a
countable initial segment. -/
theorem infinite_fiber (f : OmegaOne → Z) :
    ∃ a z, {t | t < a ∧ f t = z}.Infinite := by
  let : Countable Z := inferInstanceAs (Countable ℤ)
  have h : ∃ z : Z, {t | f t = z}.Infinite := by
    by_contra! he
    apply (not_countable_univ (α := OmegaOne))
    refine (countable_iUnion fun z ↦ (he z).countable).mono ?_
    exact fun t _ ↦ mem_iUnion.mpr ⟨f t, rfl⟩
  obtain ⟨z, hz⟩ := h
  obtain ⟨s, hs, hc, hi⟩ := hz.exists_subset_countable_infinite
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hc
  obtain ⟨a, ha⟩ := exists_gt b
  exact ⟨a, z, hi.mono fun t ht ↦ ⟨(hb ht).trans_lt ha, hs ht⟩⟩

/-- Witnesses for finite fibers at every stage cannot agree on common domains. -/
theorem no_branch (x : OmegaOne → G) (hx : ∀ a, FiniteFibers a (x a))
    (hc : ∀ a b, a ≤ b → (x a)⁻¹ * x b ∈ tail a) : False := by
  obtain ⟨a, z, hi⟩ := infinite_fiber fun t ↦ coords (x (succ t)) t
  apply hi
  refine (hx a z).subset ?_
  rintro t ⟨ht, he⟩
  exact ⟨ht, (agree (hc _ _ (succ_le_of_lt ht)) (lt_succ t)).symm.trans he⟩

variable {H : Type*} [Group H] (φ : G →* H) (U : OmegaOne → Subgroup H)

/-- The cosets up to stage `a` admit a common witness with finite fibers below `a`. -/
def Good (h : H) (a : OmegaOne) : Prop :=
  ∃ x, FiniteFibers a x ∧ ∀ b ≤ a, h⁻¹ * φ x ∈ U b

theorem point_good {a b : OmegaOne} (hab : a ≤ b) : Good φ U (φ (point b)) a :=
  ⟨point b, point_finite hab, fun i _ ↦ by rw [inv_mul_cancel]; exact (U i).one_mem⟩

theorem good_iff {h k : H} {a : OmegaOne} (hk : ∀ b ≤ a, h⁻¹ * k ∈ U b) :
    Good φ U h a ↔ Good φ U k a := by
  constructor
  · rintro ⟨x, hx, he⟩
    refine ⟨x, hx, fun i hi ↦ ?_⟩
    simpa only [mul_inv_rev, inv_inv, mul_assoc, mul_inv_cancel_left] using
      (U i).mul_mem ((U i).inv_mem (hk i hi)) (he i hi)
  · rintro ⟨x, hx, he⟩
    refine ⟨x, hx, fun i hi ↦ ?_⟩
    simpa only [mul_assoc, mul_inv_cancel_left] using (U i).mul_mem (hk i hi) (he i hi)

theorem exists_failure (hu : ∀ a x, φ x ∈ U a → x ∈ tail a) (h : H) :
    {a | ¬ Good φ U h a}.Nonempty := by
  by_contra hn
  have hgood (a : OmegaOne) : Good φ U h a := by
    by_contra hg
    exact hn ⟨a, hg⟩
  unfold Good at hgood
  choose x hx he using hgood
  apply no_branch x hx
  intro a b hab
  apply hu
  rw [map_mul, map_inv]
  simpa only [mul_inv_rev, inv_inv, mul_assoc, mul_inv_cancel_left] using
    (U a).mul_mem ((U a).inv_mem (he a a le_rfl)) (he b a hab)

end TopologyByExample.OmegaNarrow
