/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LabelledAutomorphisms.Bits
import Mathlib.Tactic.Lemma

/-!
# Generic inputs for an automorphism modulo finite sets

A generic subset of the integers splits any fixed infinite set. Surjectivity
modulo finite sets lets us transfer this statement to the image of a generic
input, without any regularity hypothesis on the lift. Consequently, if a
continuous function gives the right value at a generic point of a cylinder,
only finitely many output bits of interest can be constant on the cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled

open Set Filter Topology PN

variable {Φ : Set ℕ → Set ℕ} {B : Set ℕ}

lemma lift_diff (hΦ : LiftedHom Φ) (X Y : Set ℕ) : Φ (X \ Y) =* Φ X \ Φ Y := by
  have h := (hΦ.inter X Yᶜ).trans ((AlmostEq.refl _).inter (hΦ.compl Y))
  have hu : Φ X =* Φ X ∩ Φ univ := by simpa using hΦ.inter X univ
  have he : Φ X ∩ (Φ univ \ Φ Y) = (Φ X ∩ Φ univ) \ Φ Y := by
    ext k
    exact and_assoc.symm
  rw [he] at h
  exact h.trans (hu.symm.diff (AlmostEq.refl _))

private lemma residual_hit {S : Set ℕ} (hS : S.Infinite) (b : Prop) :
    {x : Set ℕ | {j ∈ S | j ∈ x ↔ b}.Infinite} ∈ residual _ := by
  classical
  let O (m : ℕ) := {x : Set ℕ | ∃ j ∈ S, m < j ∧ (j ∈ x ↔ b)}
  have hO (m : ℕ) : O m ∈ residual _ := by
    apply residual_of_dense_open
    · rw [isOpen_iff_forall_mem_open]
      rintro x ⟨j, hj, hm, hx⟩
      refine ⟨{y | j ∈ y ↔ b}, fun y hy ↦ ⟨j, hj, hm, hy⟩, ?_, hx⟩
      by_cases hb : b
      · simpa only [hb, iff_true] using isOpen_mem j
      · simpa only [hb, iff_false] using isOpen_not_mem j
    · rw [dense_iff_inter_open]
      rintro U hu ⟨x, hx⟩
      obtain ⟨k, hk⟩ := exists_cyl_subset hu hx
      obtain ⟨j, hj, hlt⟩ := hS.exists_gt (max m k)
      let y := {i | if i = j then b else i ∈ x}
      refine ⟨y, hk (mem_cyl_iff.mpr fun i hi ↦ ?_), j, hj, (le_max_left _ _).trans_lt hlt, ?_⟩
      · have hij : i ≠ j := ((mem_Iio.mp hi).trans ((le_max_right _ _).trans_lt hlt)).ne
        simp [y, hij]
      · simp [y]
  refine mem_of_superset (countable_iInter_mem.mpr hO) fun x hx hf ↦ ?_
  obtain ⟨m, hm⟩ := hf.bddAbove
  obtain ⟨j, hj, hlt, hb⟩ := mem_iInter.mp hx m
  exact hlt.not_ge (hm ⟨hj, hb⟩)

lemma split_image_residual (hΦ : LiftedAut Φ) {T : Set ℕ} (hT : T ⊆ Φ B) :
    {x | T.Infinite → (T ∩ Φ (x ∩ B)).Infinite ∧ (T \ Φ (x ∩ B)).Infinite} ∈ residual _ := by
  by_cases ht : T.Infinite
  · obtain ⟨S, hs⟩ := hΦ.surjective T
    let Z := S ∩ B
    have hz : Φ Z =* T :=
      ((hΦ.inter S B).trans (hs.inter (AlmostEq.refl _))).trans
        (by rw [inter_eq_left.mpr hT]; exact AlmostEq.refl _)
    have hi : Z.Infinite := fun hf ↦ ht (hz.symm.finite_of_finite (hΦ.finite _ hf))
    have h₁ : {x : Set ℕ | (Z ∩ x).Infinite} ∈ residual _ := by
      simpa only [iff_true] using! residual_hit hi True
    have h₂ : {x : Set ℕ | (Z \ x).Infinite} ∈ residual _ := by
      simpa only [iff_false] using! residual_hit hi False
    filter_upwards [h₁, h₂] with x hx hx'
    refine fun _ ↦ ⟨fun hf ↦ hx ?_, fun hf ↦ hx' ?_⟩
    · have h := (hΦ.inter Z (x ∩ B)).trans (hz.inter (AlmostEq.refl _))
      exact (hΦ.injective _ (h.finite_of_finite hf)).subset fun _ h ↦ ⟨h.1, h.2, h.1.2⟩
    · have h := (lift_diff hΦ.toLiftedHom Z (x ∩ B)).trans (hz.diff (AlmostEq.refl _))
      exact (hΦ.injective _ (h.finite_of_finite hf)).subset fun _ h ↦ ⟨h.1, fun h' ↦ h.2 h'.1⟩
  · exact univ_mem' fun _ h ↦ (ht h).elim

/-- For a fixed continuous candidate and cylinder, almost all bits have an active
coordinate if the candidate is correct at a generic point of that cylinder. -/
lemma active_residual (hΦ : LiftedAut Φ) (B : Set ℕ) {F : Set ℕ → Set ℕ}
    (hc : Continuous F) (w : ℕ × Finset ℕ) :
    {x | x ∈ window w → F x =* Φ (x ∩ B) →
      {n ∈ Φ B | ¬ ∃ d, Active F w n d}.Finite} ∈ residual _ := by
  let P := {n ∈ Φ B | ∀ y ∈ window w, n ∈ F y}
  let Q := {n ∈ Φ B | ∀ y ∈ window w, n ∉ F y}
  have hp : P ⊆ Φ B := fun _ h ↦ h.1
  have hq : Q ⊆ Φ B := fun _ h ↦ h.1
  filter_upwards [split_image_residual hΦ hp, split_image_residual hΦ hq] with x hx hx'
  intro hw he
  have hpf : P.Finite := by
    by_contra hi
    exact (hx hi).2 ((almostEq_iff.mp he).1.subset fun _ h ↦ ⟨h.1.2 x hw, h.2⟩)
  have hqf : Q.Finite := by
    by_contra hi
    exact (hx' hi).1 ((almostEq_iff.mp he).2.subset fun _ h ↦ ⟨h.2, h.1.2 x hw⟩)
  refine (hpf.union hqf).subset fun n hn ↦ ?_
  have hcst := fun y hy ↦ constant_of_not_active hc hn.2 hw (y := y) hy
  by_cases h : n ∈ F x
  · exact Or.inl ⟨hn.1, fun y hy ↦ (hcst y hy).mp h⟩
  · exact Or.inr ⟨hn.1, fun y hy he' ↦ h ((hcst y hy).mpr he')⟩

end TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled
