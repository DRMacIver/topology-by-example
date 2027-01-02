/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionTower
public import TopologyByExample.Axioms.PseudoIntersectionAlephOne

/-!
# Simultaneous thinning of countably many rows below the tower number

A condition consists of one infinite set of retained indices for
each of countably many slots. One can meet fewer than 𝔱 dense
thinning requirements modulo finite exceptions in each slot.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace Fusion

variable {I : Type}

private theorem lower [LinearOrder I] (hi : #I < towerNumber)
    (F : I → Set ℕ) (hf : ∀ i, (F i).Infinite)
    (hd : ∀ i j, i < j → F j ⊆* F i) :
    ∃ S : Set ℕ, S.Infinite ∧ ∀ i, S ⊆* F i := by
  classical
  have hs : HasSFIP (range F) := by
    intro G hg
    rcases G.eq_empty_or_nonempty with rfl | hne
    · simpa using (infinite_univ (α := ℕ))
    choose a ha using fun A : G ↦ (show ∃ i, F i = A.val from hg A.property)
    obtain ⟨z, -, hz⟩ := Finset.exists_max_image G.attach a (by simpa using hne)
    have hfin (A : Set ℕ) (hA : A ∈ G) : (F (a z) \ A).Finite := by
      rw [← show F (a ⟨A, hA⟩) = A from ha _]
      rcases (hz ⟨A, hA⟩ (Finset.mem_attach _ _)).eq_or_lt with he | hl
      · rw [he, sdiff_self]
        exact finite_empty
      exact almostSubset_iff.mp (hd _ _ hl)
    refine ((hf (a z)).sdiff (G.finite_toSet.biUnion hfin)).mono fun n hn ↦ ?_
    exact mem_iInter₂.mpr fun A hA ↦ by_contra fun h ↦ hn.2 (mem_iUnion₂.mpr ⟨A, hA, hn.1, h⟩)
  obtain ⟨S, hS, hsf⟩ := hasPseudoIntersection_of_mk_lt hs
    (mk_range_le.trans_lt (hi.trans_eq pseudoIntersectionNumber_eq_towerNumber.symm))
  exact ⟨S, hS, fun i ↦ hsf _ (mem_range_self i)⟩

private def Decreasing [LinearOrder I] (F : I → ℕ → Set ℕ) : Prop :=
  (∀ i n, (F i n).Infinite) ∧ ∀ i j, i < j → ∀ n, F j n ⊆* F i n

private theorem lower_array [LinearOrder I] (hi : #I < towerNumber) {F : I → ℕ → Set ℕ}
    (hd : Decreasing F) :
    ∃ S : ℕ → Set ℕ, (∀ n, (S n).Infinite) ∧ ∀ i n, S n ⊆* F i n := by
  choose S hS he using fun n ↦ lower hi (fun i ↦ F i n) (fun i ↦ hd.1 i n)
    (fun i j h ↦ hd.2 i j h n)
  exact ⟨S, hS, fun i n ↦ he n i⟩

/-- Meet fewer than 𝔱 dense requirements on countably many infinite
sets of integers. At the end each earlier set contains almost all of
the final set in its slot. -/
theorem simultaneous (hi : #I < towerNumber) (P : I → (ℕ → Set ℕ) → Prop)
    (hd : ∀ i (A : ℕ → Set ℕ), (∀ n, (A n).Infinite) →
      ∃ B : ℕ → Set ℕ, (∀ n, (B n).Infinite) ∧ (∀ n, B n ⊆ A n) ∧ P i B) :
    ∃ S : ℕ → Set ℕ, (∀ n, (S n).Infinite) ∧
      ∀ i, ∃ B : ℕ → Set ℕ, P i B ∧ ∀ n, S n ⊆* B n := by
  classical
  let : LinearOrder I := linearOrderOfSTO WellOrderingRel
  have hw : WellFoundedLT I := IsWellOrder.wf (r := WellOrderingRel)
  have step (i : I) (F : Iio i → ℕ → Set ℕ) :
      ∃ B : ℕ → Set ℕ, (∀ n, (B n).Infinite) ∧ P i B ∧
        (Decreasing F → ∀ j n, B n ⊆* F j n) := by
    by_cases h : Decreasing F
    · obtain ⟨A, ha, hA⟩ := lower_array ((mk_subtype_le _).trans_lt hi) h
      obtain ⟨B, hb, hB, hp⟩ := hd i A ha
      exact ⟨B, hb, hp, fun _ j n ↦ (almostSubset_of_subset (hB n)).trans (hA j n)⟩
    obtain ⟨B, hb, -, hp⟩ := hd i (fun _ ↦ univ) (fun _ ↦ infinite_univ)
    exact ⟨B, hb, hp, fun h' ↦ (h h').elim⟩
  choose b hb hp hle using step
  let f (i : I) (r : ∀ j, j < i → ℕ → Set ℕ) := b i (fun j ↦ r j j.property)
  let u := wellFounded_lt.fix f
  have he (i : I) : u i = b i (fun j ↦ u j) := WellFounded.fix_eq _ _ i
  have hu (i : I) (n : ℕ) : (u i n).Infinite := by
    rw [he]
    exact hb _ _ _
  have hum (i : I) : ∀ j, j < i → ∀ n, u i n ⊆* u j n := by
    induction i using (wellFounded_lt (α := I)).induction with
    | h i ih =>
      have h : Decreasing (fun j : Iio i ↦ u j) :=
        ⟨fun j ↦ hu j, fun a c h ↦ ih c c.property a h⟩
      intro j hj n
      rw [he i]
      exact hle i _ h ⟨j, hj⟩ n
  obtain ⟨S, hS, hsf⟩ := lower_array hi (F := u) ⟨hu, fun i j h ↦ hum j i h⟩
  exact ⟨S, hS, fun i ↦ ⟨u i, by rw [he]; exact hp _ _, hsf i⟩⟩

end Fusion

end TopologyByExample.Alpha
