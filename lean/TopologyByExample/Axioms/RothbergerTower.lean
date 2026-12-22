/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Rothberger's theorem on the first uncountable cardinal

If the pseudointersection number is ℵ₁, so is the tower number. When the bounding number
is larger, a countable diagonal can be made to meet every finite intersection of the
original family infinitely often. This permits a recursion of length ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample.CardinalCharacteristics

namespace RothbergerTower

variable {F : Set (Set ℕ)}

/-- Meeting every finite intersection infinitely often. -/
private def Positive (F : Set (Set ℕ)) (A : Set ℕ) : Prop :=
  ∀ J : Finset F, (A ∩ ⋂ x ∈ J, (x : Set ℕ)).Infinite

private theorem Positive.infinite {A : Set ℕ} (h : Positive F A) : A.Infinite :=
  (h ∅).mono inter_subset_left

private theorem Positive.inter {A : Set ℕ} (h : Positive F A) (x : F) :
    Positive F (A ∩ x) := by
  classical
  intro J
  refine (h (insert x J)).mono fun n hn ↦ ?_
  exact ⟨⟨hn.1, mem_iInter₂.mp hn.2 x (Finset.mem_insert_self _ _)⟩,
    mem_iInter₂.mpr fun y hy ↦ mem_iInter₂.mp hn.2 y (Finset.mem_insert_of_mem hy)⟩

private theorem positive_univ (hs : HasSFIP F) : Positive F univ := by
  classical
  intro J
  have hsub : ((J.image Subtype.val : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ F := by
    intro x hx
    obtain ⟨y, -, rfl⟩ := Finset.mem_image.mp hx
    exact y.property
  exact (hs _ hsub).mono fun n hn ↦ ⟨mem_univ _,
    mem_iInter₂.mpr fun x hx ↦ mem_iInter₂.mp hn _ (Finset.mem_image_of_mem _ hx)⟩

/-- Bound the first hits of each test set in the successive finite intersections. -/
private theorem positive_diagonal (hs : HasSFIP F) (hb : #(Finset F) < boundingNumber)
    {ι : Type} [LinearOrder ι] [Countable ι] (T : ι → Set ℕ)
    (hp : ∀ i, Positive F (T i)) (ht : ∀ i j, i ≤ j → T j ⊆* T i) :
    ∃ A : Set ℕ, Positive F A ∧ ∀ i, A ⊆* T i := by
  classical
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨univ, positive_univ hs, isEmptyElim⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  let D (n : ℕ) := ⋂ k ≤ n, T (e k)
  have hd (n : ℕ) : Positive F (D n) := by
    obtain ⟨i, hi⟩ := ((Finset.range (n + 1)).image e).exists_le
    have hsub : T i ⊆* D n := almostSubset_biInter (finite_Iic n) fun k hk ↦
      ht _ _ (hi _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))))
    intro J
    refine AlmostSubset.infinite ?_ (hp i J)
    exact hsub.subset fun _ h ↦ ⟨h.1.1, fun hD ↦ h.2 ⟨hD, h.1.2⟩⟩
  choose f hf hgt using fun (J : Finset F) (n : ℕ) ↦ (hd n J).exists_gt n
  obtain ⟨b, hbound⟩ := isEventuallyBounded_of_cardinal_lt
    (show #(range f) < boundingNumber from mk_range_le.trans_lt hb)
  let A := ⋃ n, D n ∩ Iic (b n)
  refine ⟨A, fun J ↦ infinite_of_forall_exists_gt fun m ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨n, hle, hmn⟩ := ((hbound (f J) (mem_range_self J)).and
      (eventually_ge_atTop m)).exists
    exact ⟨f J n, ⟨mem_iUnion.mpr ⟨n, (hf J n).1, hle⟩, (hf J n).2⟩, hmn.trans_lt (hgt J n)⟩
  · obtain ⟨k, rfl⟩ := he i
    refine ((finite_Iio k).biUnion fun n _ ↦ finite_Iic (b n)).subset ?_
    rintro x ⟨hx, hnot⟩
    obtain ⟨n, hn, hle⟩ := mem_iUnion.mp hx
    have hnk : n < k := lt_of_not_ge fun h ↦ hnot (mem_iInter₂.mp hn k h)
    exact mem_iUnion₂.mpr ⟨n, hnk, hle⟩

private theorem tower_of_no_pseudointersection (hs : HasSFIP F)
    (hn : ¬HasPseudoIntersection F) (hb : #(Finset F) < boundingNumber) (e : OmegaOne ≃ F) :
    ∃ T : OmegaOne → Set ℕ, IsTower T := by
  classical
  let Good (i : OmegaOne) (t : Iio i → Set ℕ) (A : Set ℕ) :=
    Positive F A ∧ A ⊆ (e i : Set ℕ) ∧ ∀ j, A ⊆* t j ∧ (t j \ A).Infinite
  let T : OmegaOne → Set ℕ :=
    wellFounded_lt.fix fun i rec ↦ Classical.epsilon (Good i (fun j ↦ rec j.val j.property))
  have hgood (i : OmegaOne) : Good i (fun j ↦ T j.val) (T i) := by
    induction i using WellFoundedLT.induction with
    | _ i ih =>
      have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
      obtain ⟨A, hA, hsub⟩ := positive_diagonal hs hb (fun j : Iio i ↦ T j.val)
        (fun j ↦ (ih j.val j.property).1) (by
          intro j k hjk
          rcases hjk.eq_or_lt with rfl | hlt
          · exact .rfl
          exact ((ih k.val k.property).2.2 ⟨j.val, hlt⟩).1)
      obtain ⟨x, hx, hmiss⟩ : ∃ x ∈ F, ¬ A ⊆* x := by
        by_contra! hall
        exact hn ⟨A, hA.infinite, hall⟩
      have heq : T i = Classical.epsilon (Good i (fun j ↦ T j.val)) := by
        unfold T
        rw [WellFounded.fix_eq]
      rw [heq]
      apply Classical.epsilon_spec
      refine ⟨(A ∩ x) ∩ (e i : Set ℕ), (hA.inter ⟨x, hx⟩).inter (e i), inter_subset_right, ?_⟩
      intro j
      constructor
      · exact AlmostSubset.subset_trans (fun _ h ↦ h.1.1) (hsub j)
      · apply (hsub j).infinite_sdiff
        refine (not_almostSubset_iff.mp hmiss).mono ?_
        rintro _ ⟨ha, hx⟩
        exact ⟨ha, fun hm ↦ hx hm.1.2⟩
  refine ⟨T, fun i ↦ (hgood i).1.infinite, ?_, fun i j h ↦ ((hgood j).2.2 ⟨i, h⟩).2, ?_⟩
  · intro i j h
    rcases h.eq_or_lt with rfl | hlt
    · exact .rfl
    exact ((hgood j).2.2 ⟨i, hlt⟩).1
  · intro A hA
    by_contra! hall
    refine hn ⟨A, hA, fun x hx ↦ ?_⟩
    obtain ⟨i, he⟩ := e.surjective ⟨x, hx⟩
    exact (hall i).trans_subset (by simpa only [he] using (hgood i).2.1)

end RothbergerTower

/-- At ℵ₁ the pseudointersection and tower numbers agree. -/
theorem pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq :
    pseudoIntersectionNumber = aleph 1 ↔ towerNumber = aleph 1 := by
  constructor
  · intro hp
    refine le_antisymm ?_ aleph_one_le_towerNumber
    by_contra! h
    obtain ⟨F, hs, hn, hc⟩ := pseudoIntersectionNumber_exists_witness
    have hω : #OmegaOne = aleph 1 := by
      change #(Ordinal.omega 1).ToType = _
      rw [mk_toType, Ordinal.card_omega]
    obtain ⟨e⟩ := Cardinal.eq.mp (hω.trans (hc.trans hp).symm)
    have : Infinite F := aleph0_le_mk_iff.mp ((hc.trans hp).symm ▸ aleph0_lt_aleph_one.le)
    have hb : #(Finset F) < boundingNumber := by
      rw [mk_finset_of_infinite, hc, hp]
      exact h.trans_le towerNumber_le_boundingNumber
    obtain ⟨_, ht⟩ := RothbergerTower.tower_of_no_pseudointersection hs hn hb e
    exact h.not_ge ((towerNumber_le_mk ht).trans hω.le)
  · intro ht
    exact le_antisymm (pseudoIntersectionNumber_le_towerNumber.trans ht.le)
      aleph_one_le_pseudoIntersectionNumber

end TopologyByExample.CardinalCharacteristics
