/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Closed

/-!
# Avoiding branches on a set of row labels

A code at n can meet a branch Q only if n belongs to Q and the code agrees with Q
below n. Call a branch active if its trace contains an infinite set orthogonal to G.
Finitely many active labels can be deleted. Otherwise take a Cantor accumulation
point of the active labels and choose one point from each of infinitely many traces.
Each choice disagrees with the limit somewhere below its own index, but agrees with
the limit on a growing initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha.RowGraphs

open Transversal.Separation CardinalCharacteristics

variable {G H K : Set (Set ℕ)}

/-- The union of a finite family of labels in an ideal lies in the ideal. -/
private theorem finite_sUnion (hl : Triple.WeakLaw H) (hk : K.Finite) (hs : K ⊆ H) :
    ⋃₀ K ∈ H := by
  induction K, hk using Set.Finite.induction_on with
  | empty =>
    rw [sUnion_empty]
    exact hl.finite finite_empty
  | @insert Q K _ _ ih =>
    rw [sUnion_insert]
    exact hl.union (hs (mem_insert _ _)) (ih ((subset_insert _ _).trans hs))

/-- Failure of double orthogonality gives an infinite orthogonal subset. -/
private theorem orth_subset {E : Set ℕ} (h : E ∉ orth (orth G)) :
    ∃ Z ⊆ E, Z.Infinite ∧ Z ∈ orth G := by
  change ¬ ∀ A ∈ orth G, (E ∩ A).Finite at h
  push Not at h
  obtain ⟨A, ha, hi⟩ := h
  exact ⟨E ∩ A, inter_subset_left, hi,
    fun _ hb ↦ (ha _ hb).subset (inter_subset_inter inter_subset_right Subset.rfl)⟩

/-- Two different labels disagree at some coordinate. -/
private theorem disagreement {Q P : Set ℕ} (h : Q ≠ P) :
    ∃ j, ¬ (j ∈ Q ↔ j ∈ P) := by
  by_contra! he
  exact h (Set.ext he)

/-- Every initial segment of an accumulation point in Cantor space is shared by
a different member of the family. -/
private theorem accumulating_label (hk : K.Infinite) :
    ∃ P : Set ℕ, ∀ i : ℕ, ∃ Q ∈ K, Q ≠ P ∧ ∀ j < i, (j ∈ Q ↔ j ∈ P) := by
  let e : Set ℕ ≃ (ℕ → Bool) :=
    Set.memEquiv.trans (Equiv.arrowCongr (Equiv.refl ℕ) Equiv.propEquivBool)
  obtain ⟨x, hx⟩ := (hk.image e.injective.injOn).exists_accPt_principal
  obtain ⟨P, rfl⟩ := e.surjective x
  refine ⟨P, fun i ↦ ?_⟩
  have ho : IsOpen ((Iio i).pi fun j ↦ {e P j}) :=
    isOpen_set_pi (finite_Iio i) fun _ _ ↦ isOpen_discrete _
  obtain ⟨_, ⟨ha, Q, hQ, rfl⟩, hn⟩ := accPt_iff_nhds.mp hx _
    (ho.mem_nhds fun _ _ ↦ rfl)
  exact ⟨Q, hQ, fun he ↦ hn (congrArg e he),
    fun j hj ↦ Iff.of_eq (Equiv.propEquivBool.injective (ha j hj))⟩

/-- Branch avoidance requires only that a set orthogonal to G can meet infinitely
many terms of any sequence of infinite sets orthogonal to G. -/
theorem avoid_branches_of_selection
    (hsel : ∀ r : ℕ → Set ℕ, (∀ n, r n ∈ orth G ∧ (r n).Infinite) →
      ∃ A ∈ orth G, {n | (r n ∩ A).Nonempty}.Infinite)
    (hs : orth (orth G) ⊆ H) (hl : Triple.WeakLaw H) {E : Set ℕ} (he : E ∉ H)
    (c : ℕ → Set ℕ) :
    ∃ Z ⊆ E, Z.Infinite ∧ Z ∈ orth G ∧ ∀ Q ∈ H,
      {n ∈ Z | n ∈ Q ∧ ∀ i < n, (i ∈ c n ↔ i ∈ Q)}.Finite := by
  let L (Q : Set ℕ) := {n ∈ E | n ∈ Q ∧ ∀ i < n, (i ∈ c n ↔ i ∈ Q)}
  let F := {Q ∈ H | L Q ∉ orth (orth G)}
  by_cases hf : F.Finite
  · have hu := finite_sUnion hl hf (sep_subset _ _)
    have hout : E \ ⋃₀ F ∉ orth (orth G) := by
      intro hm
      exact he (hl.lower (fun _ hn ↦ or_iff_not_imp_right.mpr fun h ↦ ⟨hn, h⟩)
        (hl.union (hs hm) hu))
    obtain ⟨Z, hz, hi, ho⟩ := orth_subset hout
    refine ⟨Z, hz.trans sdiff_subset, hi, ho, fun Q hQ ↦ ?_⟩
    by_cases h : L Q ∈ orth (orth G)
    · exact (h _ ho).subset fun _ hn ↦ ⟨⟨(hz hn.1).1, hn.2⟩, hn.1⟩
    exact finite_empty.subset fun _ hn ↦ (hz hn.1).2 (mem_sUnion.mpr ⟨Q, ⟨hQ, h⟩, hn.2.1⟩)
  obtain ⟨P, hp⟩ := accumulating_label hf
  choose Q hQ hne hagree using hp
  choose d hd using fun i ↦ disagreement (hne i)
  choose W hw hi ho using fun i ↦ orth_subset (hQ i).2
  let r (i : ℕ) := W i \ Iic (max i (d i))
  obtain ⟨A, ha, hm⟩ := hsel r fun i ↦
    ⟨fun _ hb ↦ (ho i _ hb).subset (inter_subset_inter sdiff_subset Subset.rfl),
      (hi i).sdiff (finite_Iic _)⟩
  let I := {i | (r i ∩ A).Nonempty}
  choose f hfr hfa using fun i : I ↦ i.property
  have hlarge (i : I) : i.val < f i ∧ d i < f i :=
    max_lt_iff.mp (lt_of_not_ge (hfr i).2)
  have hcode (i : I) : f i ∈ L (Q i) := hw i (hfr i).1
  refine ⟨range f, range_subset_iff.mpr fun i ↦ (hcode i).1, ?_, ?_, fun R _ ↦ ?_⟩
  · refine infinite_iff_exists_gt.mpr fun n ↦ ?_
    obtain ⟨i, hi', hn⟩ := hm.exists_gt n
    exact ⟨_, mem_range_self (⟨i, hi'⟩ : I), hn.trans (hlarge ⟨i, hi'⟩).1⟩
  · exact fun _ hb ↦ (ha _ hb).subset
      (inter_subset_inter (range_subset_iff.mpr hfa) Subset.rfl)
  by_cases hr : R = P
  · subst R
    refine finite_empty.subset ?_
    rintro _ ⟨⟨i, rfl⟩, -, h⟩
    exact hd i (((hcode i).2.2 _ (hlarge i).2).symm.trans (h _ (hlarge i).2))
  obtain ⟨j, hj⟩ := disagreement hr
  refine (((finite_Iic j).preimage Subtype.val_injective.injOn).image f).subset ?_
  rintro _ ⟨⟨i, rfl⟩, -, h⟩
  refine ⟨i, show i.val ≤ j from le_of_not_gt fun hji ↦ ?_, rfl⟩
  have hlt := hji.trans (hlarge i).1
  exact hj (((h j hlt).symm.trans ((hcode i).2.2 j hlt)).trans (hagree i j hji))

/-- Below the bounding number every assignment of codes admits an infinite
orthogonal set on which each branch in the ideal is met only finitely often. -/
theorem avoid_branches (hc : #G < boundingNumber)
    (hs : orth (orth G) ⊆ H) (hl : Triple.WeakLaw H) {E : Set ℕ} (he : E ∉ H)
    (c : ℕ → Set ℕ) :
    ∃ Z ⊆ E, Z.Infinite ∧ Z ∈ orth G ∧ ∀ Q ∈ H,
      {n ∈ Z | n ∈ Q ∧ ∀ i < n, (i ∈ c n ↔ i ∈ Q)}.Finite := by
  refine avoid_branches_of_selection ?_ hs hl he c
  intro r hr
  obtain ⟨A, -, ha, ho⟩ := WideDiscrete.thin (s := r) (fun _ ↦ to_countable _)
    (fun B : G ↦ B.valᶜ) (fun B n ↦ by rw [sdiff_compl]; exact (hr n).1 _ B.property) hc
  refine ⟨A, ?_, Set.infinite_univ.mono fun n _ ↦ ?_⟩
  · intro B hb
    simpa only [sdiff_compl] using ho ⟨B, hb⟩
  obtain ⟨x, hx, hn⟩ := ((hr n).2.sdiff (ha n)).nonempty
  exact ⟨x, hx, by_contra fun h ↦ hn ⟨hx, h⟩⟩

end TopologyByExample.Alpha.RowGraphs
