/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Forcing.CoherentNormality.Certificates
import TopologyByExample.OpenProblems.Resolved.TowerCH
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# TBE-OP-2626. Linear refinements when the bounding number exceeds ℵ₁

Refine the family in order type ω₁. Keep each new set positive, in the sense
that it meets every finite intersection of the original family in an infinite set.
At a countable limit the bounding number permits a diagonal choice that is still
positive. Thus when the tower number is ℵ₁ and the bounding number is larger, the
linear refinement number exceeds the pseudointersection number.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2626

open CardinalCharacteristics Forcing.CoherentNormality

private def Positive (a : OmegaOne → Set ℕ) (X : Set ℕ) : Prop :=
  ∀ G : Finset OmegaOne, {x ∈ X | ∀ i ∈ G, x ∈ a i}.Infinite

private theorem diagonal (h : ℵ₁ < CardinalCharacteristics.boundingNumber)
    {a : OmegaOne → Set ℕ} (h₀ : Positive a univ)
    {ι : Type} [LinearOrder ι] [Countable ι] (T : ι → Set ℕ)
    (hp : ∀ i, Positive a (T i)) (hd : ∀ i j, i < j → (T j \ T i).Finite) :
    ∃ S : Set ℕ, Positive a S ∧ ∀ i, (S \ T i).Finite := by
  classical
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨univ, h₀, fun i ↦ isEmptyElim i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  let D (n : ℕ) := (Finset.range (n + 1)).image e
  have pos (n) : Positive a (⋂ i ∈ D n, T i) := by
    intro G
    have hn : (D n).Nonempty := ⟨e n, Finset.mem_image_of_mem e (Finset.mem_range.mpr (by lia))⟩
    let j := (D n).max' hn
    have hf : (⋃ i ∈ D n, T j \ T i).Finite := by
      refine (D n).finite_toSet.biUnion fun i hi ↦ ?_
      rcases ((D n).le_max' i hi).lt_or_eq with h | h
      · exact hd i j h
      change i = j at h
      simp [h]
    refine ((hp j G).sdiff hf).mono ?_
    rintro x ⟨⟨hx, hG⟩, hn⟩
    exact ⟨mem_iInter₂.mpr fun i hi ↦ by_contra fun hh ↦
      hn (mem_iUnion₂.mpr ⟨i, hi, hx, hh⟩), hG⟩
  choose f hf hf' using fun (G : Finset OmegaOne) (n : ℕ) ↦ (pos n G).exists_gt n
  have hc : #(range f) < CardinalCharacteristics.boundingNumber := by
    have : Infinite OmegaOne := aleph0_le_mk_iff.mp
      (OrdinalCardinalities.omegaOne.symm ▸ aleph0_le_aleph 1)
    exact mk_range_le.trans_lt ((mk_finset_of_infinite OmegaOne).trans
      OrdinalCardinalities.omegaOne ▸ h)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hc
  let S (n : ℕ) := (⋂ i ∈ D n, T i) ∩ Iic (g n)
  refine ⟨⋃ n, S n, fun G ↦ infinite_iff_exists_gt.mpr fun m ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨n, hn, hm⟩ := ((hg _ (mem_range_self G)).and (eventually_ge_atTop m)).exists
    exact ⟨f G n, ⟨mem_iUnion.mpr ⟨n, (hf G n).1, hn⟩, (hf G n).2⟩, hm.trans_lt (hf' G n)⟩
  obtain ⟨k, rfl⟩ := he i
  refine ((finite_Iio k).biUnion fun n _ ↦ (finite_Iic (g n)).subset
    (show S n ⊆ _ from inter_subset_right)).subset ?_
  rintro x ⟨hx, hxi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  refine mem_iUnion₂.mpr ⟨n, ?_, hn⟩
  exact not_le.mp fun hkn ↦ hxi (mem_iInter₂.mp hn.1 (e k)
    (Finset.mem_image_of_mem e (Finset.mem_range.mpr (Nat.lt_succ_of_le hkn))))

private def Refines (F : Set (Set ℕ)) : Prop :=
  ∃ r : Set ℕ → Set ℕ, (∀ A ∈ F, r A ⊆ A ∧ (r A).Infinite) ∧
    ∀ A ∈ F, ∀ B ∈ F, (r A \ r B).Finite ∨ (r B \ r A).Finite

private theorem refine_family (h : ℵ₁ < CardinalCharacteristics.boundingNumber)
    {F : Set (Set ℕ)} (hf : HasSFIP F) (hc : #F = ℵ₁) : Refines F := by
  classical
  obtain ⟨e⟩ := Cardinal.eq.mp (OrdinalCardinalities.omegaOne.trans hc.symm)
  let a : OmegaOne → Set ℕ := fun i ↦ (e i).val
  have h₀ : Positive a univ := by
    intro G
    have hsub : (↑(G.image a) : Set (Set ℕ)) ⊆ F := by
      intro A ha
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ha
      exact (e i).property
    exact (hf _ hsub).mono fun _ hx ↦ ⟨trivial, fun i hi ↦
      mem_iInter₂.mp hx (a i) (Finset.mem_image_of_mem a hi)⟩
  let R (i : OmegaOne) (T : Iio i → Set ℕ) (X : Set ℕ) :=
    Positive a X ∧ X ⊆ a i ∧ ∀ j, (X \ T j).Finite
  have step (i : OmegaOne) (T : Iio i → Set ℕ)
      (ih : ∀ j : Iio i, R j.val
        (fun k ↦ T ⟨k.val, lt_trans (show k.val < j.val from k.property) j.property⟩)
        (T j)) :
      ∃ X, R i T X := by
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    obtain ⟨S, hs, ht⟩ := diagonal h h₀ T (fun j ↦ (ih j).1)
      (fun j k hj ↦ (ih k).2.2 ⟨j.val, hj⟩)
    refine ⟨S ∩ a i, fun G ↦ ?_, inter_subset_right, fun j ↦ (ht j).subset
      (sdiff_subset_sdiff_left inter_subset_left)⟩
    apply (hs (insert i G)).mono
    intro x hx
    exact ⟨⟨hx.1, hx.2 i (Finset.mem_insert_self ..)⟩,
      fun j hj ↦ hx.2 _ (Finset.mem_insert_of_mem hj)⟩
  obtain ⟨T, ht⟩ := TowerRecursion.exists_transfinite R step
  let r (A : Set ℕ) := if ha : A ∈ F then T (e.symm ⟨A, ha⟩) else ∅
  have er (i) : r (a i) = T i := by simp [r, a, (e i).property]
  have range_a (A) (ha : A ∈ F) : ∃ i, a i = A :=
    ⟨e.symm ⟨A, ha⟩, by simp [a]⟩
  refine ⟨r, fun A ha ↦ ?_, fun A ha B hb ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := range_a _ ha
    rw [er]
    exact ⟨(ht i).2.1, ((ht i).1 ∅).mono (sep_subset _ _)⟩
  obtain ⟨i, rfl⟩ := range_a _ ha
  obtain ⟨j, rfl⟩ := range_a _ hb
  rw [er, er]
  rcases lt_trichotomy i j with hij | rfl | hji
  · exact .inr ((ht j).2.2 ⟨i, hij⟩)
  · simp
  exact .inl ((ht i).2.2 ⟨j, hji⟩)

/-- The linear refinement number cannot equal the pseudointersection number when
the tower number is ℵ₁ and the bounding number is larger. -/
public theorem disproved (h : JointHypotheses) :
    ¬ SelectionAndReals.PseudoIntersectionEqualsLinearlyRefinablePStar := by
  have hp := aleph_one_le_pseudoIntersectionNumber.antisymm
    (pseudoIntersectionNumber_le_towerNumber.trans h.2.2.1.le)
  have hb := aleph_one_le_boundingNumber.lt_of_ne h.2.2.2.2.1.symm
  let S := {κ : Cardinal.{0} | ∃ F, HasSFIP F ∧ ¬ Refines F ∧ #F = κ}
  change ¬ pseudoIntersectionNumber = sInf S
  rw [← hp]
  intro he
  have hne : S.Nonempty := by
    by_contra! hh
    rw [hh, Cardinal.sInf_empty] at he
    exact (aleph_pos 1).ne' he
  obtain ⟨F, hf, hnot, hc⟩ := show sInf S ∈ S from csInf_mem hne
  exact hnot (refine_family hb hf (hc.trans he.symm))

end TopologyByExample.OpenProblems.Resolved.TbeOp2626
