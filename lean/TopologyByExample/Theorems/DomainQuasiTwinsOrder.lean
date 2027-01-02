/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainQuasiTwins
import Mathlib.Tactic.Linarith

/-!
# The order and local bases in the space of tagged products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.QuasiTwins

variable {A : Set Label}

theorem isOpen_lt (r : ℝ) : IsOpen {x : Space A | x.t < r} :=
  fun _ h ↦ ⟨r, 0, ∅, h, by simp, fun _ hx ↦ hx.1⟩

theorem isOpen_coord (i : ℕ) (T : Finset (Alphabet i)) :
    IsOpen {x : Space A | x.T i ⊆ T} :=
  fun x h ↦ ⟨1, i+1, ∅, x.high, by simp, fun _ hx ↦ (hx.2.1 i (Nat.lt_succ_self i)).trans h⟩

theorem isOpen_omit (p : A × Bool) : IsOpen {x : Space A | p ∉ x.R} := by
  intro x hx
  exact ⟨1, 0, {p}, x.high, by simpa using hx, fun _ h ↦ h.2.2 _ (Finset.mem_singleton_self _)⟩

/-- The parameter, the letter sets and the tags all decrease under specialisation. -/
theorem spec {x y : Space A} :
    SpecLE x y ↔ y.t ≤ x.t ∧ (∀ i, y.T i ⊆ x.T i) ∧ y.R ⊆ x.R := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    refine ⟨le_of_not_gt fun hxy ↦ lt_irrefl y.t (h _ (isOpen_lt y.t) hxy),
      fun i ↦ h _ (isOpen_coord i _) (Finset.Subset.refl _), ?_⟩
    intro p hp
    by_contra hpx
    exact h _ (isOpen_omit p) hpx hp
  · rintro ⟨ht, hT, hR⟩ U hu hx
    obtain ⟨_, _, _, hr, hf, hs⟩ := hu x hx
    exact hs ⟨ht.trans_lt hr, fun i _ ↦ hT i, fun p hp h ↦ hf p hp (hR h)⟩

/-- The three coordinates are determined by the neighbourhood filter. -/
theorem t0Space : T0Space (Space A) := by
  refine (t0Space_iff_inseparable _).mpr fun x y h ↦ ?_
  obtain ⟨a, b, c⟩ := spec.mp (specLE_iff_specializes.mpr h.specializes)
  obtain ⟨d, e, f⟩ := spec.mp (specLE_iff_specializes.mpr h.symm.specializes)
  exact Space.ext (le_antisymm a d)
    (funext fun i ↦ Finset.Subset.antisymm (b i) (e i)) (subset_antisymm c f)

theorem cap_mono (i : ℕ) : Monotone (cap i) :=
  fun _ _ h ↦ Nat.pow_le_pow_right (by omega)
    (Nat.floor_mono (mul_le_mul_of_nonneg_left h (by positivity)))

theorem cap_proper (x : Space A) (i : ℕ) : x.T i ≠ Finset.univ := by
  intro h
  have hb := (x.bound i).trans (cap_mono i x.high.le)
  rw [h] at hb
  unfold cap at hb
  rw [mul_one, ← Nat.cast_add_one, Nat.floor_natCast] at hb
  simp [Alphabet] at hb

private def available (x : Space A) : Set (A × Bool) :=
  {p | (∀ i, p.1.val i ∈ x.T i) ∧ p ∉ x.R}

private theorem countable_available (h : Thin A) (x : Space A) : (available x).Countable := by
  let B := {a : A | ∀ i, a.val i ∈ x.T i}
  have hc : B.Countable := by
    apply ((h x.T (cap_proper x)).preimage (f := (Subtype.val : A → Label))
      Subtype.val_injective).mono
    exact fun a ha ↦ ⟨a.property, ha⟩
  apply (hc.prod (to_countable (univ : Set Bool))).mono
  exact fun _ hp ↦ ⟨hp.1, trivial⟩

/-- All tags that may require explicit exclusion at a point form
a countable set. The other exclusions follow from the letter tests. -/
theorem firstCountable (h : Thin A) : FirstCountableTopology (Space A) := by
  classical
  constructor
  intro x
  have : Countable (available x) := (countable_available h x).to_subtype
  let B (p : ℕ × Finset (available x)) := N x (x.t + 1 / (p.1 + 1 : ℝ)) p.1
    (p.2.image Subtype.val)
  suffices (𝓝 x).HasBasis (fun _ ↦ True) B from this.isCountablyGenerated
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨r, n, F, hr, hf, hs⟩ := basic hu
    have need (p : F) : ∃ k : ℕ, ∃ G : Finset (available x),
        ∀ y : Space A, (∀ i < k, y.T i ⊆ x.T i) → (∀ q ∈ G, q.val ∉ y.R) → p.val ∉ y.R := by
      by_cases ha : ∀ i, p.val.1.val i ∈ x.T i
      · let q : available x := ⟨p, ha, hf p p.property⟩
        exact ⟨0, {q}, fun _ _ ht ↦ ht q (Finset.mem_singleton_self _)⟩
      push Not at ha
      obtain ⟨i, hi⟩ := ha
      exact ⟨i+1, ∅, fun y hy _ hm ↦
        hi (hy i (Nat.lt_succ_self i) (y.fits _ hm i))⟩
    choose k G hg using need
    let I : Finset F := Finset.univ
    have ht : ∀ᶠ m : ℕ in atTop, 1 / (m + 1 : ℝ) < r - x.t :=
      tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (sub_pos.mpr hr))
    obtain ⟨m, hm, hmn, hmk⟩ :=
      (ht.and ((eventually_ge_atTop n).and (eventually_ge_atTop (I.sup k)))).exists
    refine ⟨(m, I.biUnion G), trivial, fun y hy ↦ hs ⟨hy.1.trans ?_,
      fun i hi ↦ hy.2.1 i (hi.trans_le hmn), fun p hp ↦ ?_⟩⟩
    · exact (lt_sub_iff_add_lt'.mp hm)
    · let j : F := ⟨p, hp⟩
      have hj : j ∈ I := Finset.mem_univ _
      exact hg j y (fun i hi ↦ hy.2.1 i (hi.trans_le ((Finset.le_sup hj).trans hmk)))
        fun q hq ↦ hy.2.2 _ (Finset.mem_image.mpr
          ⟨q, Finset.mem_biUnion.mpr ⟨j, hj, hq⟩, rfl⟩)
  · rintro ⟨⟨m, G⟩, _, hs⟩
    refine mem_of_superset ((isOpen_N _ _ _ _).mem_nhds ?_) hs
    refine ⟨lt_add_of_pos_right _ (by positivity), fun _ _ ↦ Finset.Subset.refl _, ?_⟩
    intro p hp
    obtain ⟨q, _, rfl⟩ := Finset.mem_image.mp hp
    exact q.property.2

end TopologyByExample.QuasiTwins
