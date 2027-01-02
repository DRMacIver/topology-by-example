/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Diagonal
public import TopologyByExample.Theorems.AlphaControl.Series

/-!
# Two canonical complete sets

For each finite union of closed pieces, mark the first prefix of the
input which misses that union. There are finitely many marks exactly
when one of the closed pieces contains the input. Applying the same
construction to each row yields the next completeness result.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function PiNat TallIdeal

namespace TopologyByExample.Alpha.Control

/-- Binary strings with finite support. -/
def finiteBits : Set (ℕ → Bool) := {z | (decode z).Finite}

/-- Binary matrices with finite support in each row. -/
def finiteRows : Set (ℕ × ℕ → Bool) := {z | ∀ i, {j | z (i, j) = true}.Finite}

namespace Marks

private def miss (C : ℕ → Set Param) (p : Param) (i j : ℕ) : Prop :=
  Disjoint (cylinder p j) (⋃ k ≤ i, C k)

private def marked (C : ℕ → Set Param) (p : Param) (a : ℕ × ℕ) : Prop :=
  miss C p a.1 a.2 ∧ ∀ j < a.2, ¬ miss C p a.1 j

open scoped Classical in
private theorem continuous_marked (C : ℕ → Set Param) (a : ℕ × ℕ) :
    Continuous (fun p ↦ decide (marked C p a)) := by
  apply continuous_of_prefix a.2
  intro p q hq
  have he (j : ℕ) (hj : j ≤ a.2) : miss C q a.1 j ↔ miss C p a.1 j := by
    have hq' : q ∈ cylinder p j := fun _ hi ↦ hq _ (hi.trans_le hj)
    unfold miss
    rw [mem_cylinder_iff_eq.mp hq']
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_iff, decide_eq_true_iff]
  unfold marked
  rw [he _ le_rfl]
  refine and_congr_right fun _ ↦ forall_congr' fun j ↦ forall_congr' fun hj ↦ ?_
  exact not_congr (he j (le_of_lt hj))

private theorem marked_finite_iff {C : ℕ → Set Param} (hc : ∀ i, IsClosed (C i))
    (p : Param) : {a | marked C p a}.Finite ↔ p ∈ ⋃ i, C i := by
  classical
  constructor
  · intro hf
    by_contra hn
    obtain ⟨n, hn'⟩ := (hf.image Prod.fst).bddAbove
    have hm : ∃ j, miss C p (n + 1) j :=
      cylinder_avoids ((finite_Iic (n + 1)).isClosed_biUnion fun i _ ↦ hc i)
        (fun h ↦ hn (let ⟨i, _, hi⟩ := mem_iUnion₂.mp h; mem_iUnion.mpr ⟨i, hi⟩))
    exact Nat.not_succ_le_self n (hn' ⟨(n + 1, Nat.find hm),
      ⟨Nat.find_spec hm, fun _ hj ↦ Nat.find_min hm hj⟩, rfl⟩)
  intro hp
  obtain ⟨n, hn⟩ := mem_iUnion.mp hp
  refine (finite_Iio n).of_injOn (f := Prod.fst) ?_ ?_
  · intro a ha
    exact lt_of_not_ge fun h ↦ disjoint_left.mp ha.1 (self_mem_cylinder _ _)
      (mem_iUnion₂.mpr ⟨n, h, hn⟩)
  rintro ⟨i, j⟩ hj ⟨k, l⟩ hl he
  change i = k at he
  subst k
  exact Prod.ext rfl (le_antisymm (le_of_not_gt fun h ↦ hj.2 l h hl.1)
    (le_of_not_gt fun h ↦ hl.2 j h hj.1))

end Marks

/-- Finite support of a binary string is Fσ-complete. -/
theorem finiteBits_complete : FSigmaComplete finiteBits := by
  classical
  constructor
  · refine ⟨boundedTest id univ, boundedTest_closed _ _, ?_⟩
    ext z
    change (decode z).Finite ↔ _
    rw [← finite_iff_boundedTest, image_id, inter_univ]
  rintro A ⟨C, hc, rfl⟩
  let g (p : Param) (a : ℕ × ℕ) := decide (Marks.marked C p a)
  have hg : Continuous g := continuous_pi (Marks.continuous_marked C)
  refine ⟨bitImage Nat.pairEquiv ∘ g, (continuous_bitImage Nat.pairEquiv.injective).comp hg, ?_⟩
  ext p
  change _ ↔ (decode (bitImage Nat.pairEquiv (g p))).Finite
  rw [decode_bitImage, finite_image_iff Nat.pairEquiv.injective.injOn]
  simpa only [g, decide_eq_true_eq] using (Marks.marked_finite_iff hc p).symm

/-- Finite support in every row is Fσδ-complete. -/
theorem finiteRows_complete : FSigmaDeltaComplete finiteRows := by
  constructor
  · refine ⟨fun i ↦ {z | {j | z (i, j) = true}.Finite}, fun i ↦ ?_, ?_⟩
    · exact Reduces.fSigma ⟨fun z j ↦ z (i, j),
        continuous_pi fun _ ↦ continuous_apply _, rfl⟩ finiteBits_complete.1
    ext z
    simp only [finiteRows, mem_ofPred_eq, mem_iInter]
  rintro A ⟨C, hc, rfl⟩
  choose g hg he using fun i ↦ finiteBits_complete.2 _ (hc i)
  refine ⟨fun p a ↦ g a.1 p a.2, continuous_pi fun a ↦
    (continuous_apply a.2).comp (hg a.1), ?_⟩
  ext p
  rw [mem_iInter]
  exact forall_congr' fun i ↦ by rw [he i]; rfl

end TopologyByExample.Alpha.Control
