/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Denumerable
public import TopologyByExample.Theorems.MADPCollection

/-!
# `TopologyByExample.Theorems.MADLabelled`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MADRestriction
section _Consolidated_001

/-!
# Removing unsupported subfamilies while preserving positivity

The splitting argument removes the union of the finitely many members of a
subfamily meeting a tested set infinitely. Almost disjointness preserves
positivity for the ambient family, while the selected subfamily loses all
infinite intersections. A positive diagonal can also be restricted to the
first member of its decreasing sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Removing finitely many almost-disjoint family members preserves positivity. -/
theorem Positive.sdiff_sUnion {𝒜 F : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) {S : Set ℕ} (hS : Positive 𝒜 S)
    (hF : F.Finite) (hFA : F ⊆ 𝒜) : Positive 𝒜 (S \ ⋃₀ F) := by
  apply (hS.sdiff hF).mono
  rintro A ⟨hAS, hnot⟩
  refine ⟨hAS.1, ?_⟩
  have hsmall := finite_inter_sUnion h𝒜 hF hFA hAS.1 hnot
  apply (hAS.2.sdiff hsmall).mono
  rintro x ⟨hx, hnot⟩
  exact ⟨hx.1, hx.2, fun h ↦ hnot ⟨hx.1, h⟩⟩

/-- A subfamily failing positivity can be made entirely unsupported on a positive subset. -/
theorem exists_positive_unsupported {𝒜 ℬ : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (hBA : ℬ ⊆ 𝒜) {S : Set ℕ}
    (hS : Positive 𝒜 S) (hnot : ¬Positive ℬ S) :
    ∃ T ⊆ S, Positive 𝒜 T ∧ support ℬ T = ∅ := by
  let F := support ℬ S
  have hF : F.Finite := not_infinite.mp hnot
  refine ⟨S \ ⋃₀ F, sdiff_subset,
    hS.sdiff_sUnion h𝒜 hF (fun _ h ↦ hBA h.1), ?_⟩
  apply eq_empty_iff_forall_notMem.mpr
  intro A hA
  have hAF : A ∈ F := support_mono sdiff_subset hA
  apply hA.2
  have he : A ∩ (S \ ⋃₀ F) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    rintro x ⟨hxA, _, hx⟩
    exact hx (mem_sUnion.mpr ⟨A, hAF, hxA⟩)
  exact he ▸ finite_empty

/-- The positive pseudointersection can lie inside the sequence's first set. -/
theorem PositivePCollection.exists_subset_first {𝒜 : Set (Set ℕ)}
    (h𝒜 : PositivePCollection 𝒜) {Q : ℕ → Set ℕ} (hQ : Antitone Q)
    (hpos : ∀ n, Positive 𝒜 (Q n)) :
    ∃ S ⊆ Q 0, Positive 𝒜 S ∧ ∀ n, S ⊆* Q n := by
  obtain ⟨S, hS, hSQ⟩ := h𝒜 Q hQ hpos
  have hSinter : S ⊆* S ∩ Q 0 := by
    exact (hSQ 0).subset (by rintro x ⟨hxS, hx⟩; exact ⟨hxS, fun h ↦ hx ⟨hxS, h⟩⟩)
  exact ⟨S ∩ Q 0, inter_subset_right, hS.mono_almost hSinter,
    fun n ↦ AlmostSubset.subset_trans inter_subset_left (hSQ n)⟩

/-- Every ambient-positive subset of a fixed set is positive for the selected subfamily. -/
def Captures (𝒜 ℬ : Set (Set ℕ)) (T : Set ℕ) : Prop :=
  ∀ S ⊆ T, Positive 𝒜 S → Positive ℬ S

/-- A capturing property persists on smaller underlying sets. -/
theorem Captures.mono {𝒜 ℬ : Set (Set ℕ)} {S T : Set ℕ}
    (h : Captures 𝒜 ℬ T) (hST : S ⊆ T) : Captures 𝒜 ℬ S :=
  fun _ hU hpos ↦ h _ (hU.trans hST) hpos

/-- Every family captures itself on each set. -/
theorem captures_self (𝒜 : Set (Set ℕ)) (T : Set ℕ) : Captures 𝒜 𝒜 T :=
  fun _ _ h ↦ h

end TopologyByExample.MADSlicing

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.MADSplitting
section _Consolidated_002

/-!
# Splitting positive almost-disjoint families

Membership of a natural number gives a binary partition of a family of
subsets of the naturals. A decreasing avoidance construction cannot eliminate
one side of each partition while retaining a positive pseudointersection:
two distinct surviving members differ at one of those coordinates.
This proves the splitting step of van Douwen's Lemma 7.4 with actual subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- One side of the partition according to membership of a natural number. -/
def piece (ℬ : Set (Set ℕ)) (n : ℕ) (b : Bool) : Set (Set ℕ) :=
  {A | A ∈ ℬ ∧ (if b then n ∈ A else n ∉ A)}

/-- Each partition piece is a subfamily. -/
theorem piece_subset (ℬ : Set (Set ℕ)) (n : ℕ) (b : Bool) : piece ℬ n b ⊆ ℬ :=
  fun _ h ↦ h.1

/-- The true side is the complement of the false side within the family. -/
theorem piece_true_eq_sdiff (ℬ : Set (Set ℕ)) (n : ℕ) :
    piece ℬ n true = ℬ \ piece ℬ n false := by
  ext A
  simp [piece]

/-- On a smaller positive set, a membership partition captures all positive tests on both sides. -/
theorem exists_capturing_split {𝒜 ℬ : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (hP : PositivePCollection 𝒜)
    (hBA : ℬ ⊆ 𝒜) {S : Set ℕ} (hS : Positive 𝒜 S) (hcap : Captures 𝒜 ℬ S) :
    ∃ n T, T ⊆ S ∧ Positive 𝒜 T ∧ ∀ b, Captures 𝒜 (piece ℬ n b) T := by
  classical
  by_contra hnone
  let State := {T : Set ℕ // T ⊆ S ∧ Positive 𝒜 T}
  have hbad (n : ℕ) (t : State) :
      ∃ b Y, Y ⊆ t.val ∧ Positive 𝒜 Y ∧ ¬Positive (piece ℬ n b) Y := by
    by_contra h
    apply hnone
    refine ⟨n, t.val, t.property.1, t.property.2, ?_⟩
    intro b Y hY hpos
    by_contra hn
    exact h ⟨b, Y, hY, hpos, hn⟩
  have hstep (n : ℕ) (t : State) : ∃ b, ∃ u : State,
      u.val ⊆ t.val ∧ support (piece ℬ n b) u.val = ∅ := by
    obtain ⟨b, Y, hY, hpos, hn⟩ := hbad n t
    obtain ⟨U, hUY, hU, hempty⟩ := exists_positive_unsupported h𝒜
      ((piece_subset ℬ n b).trans hBA) hpos hn
    exact ⟨b, ⟨U, (hUY.trans hY).trans t.property.1, hU⟩, hUY.trans hY, hempty⟩
  choose bit next hsub hempty using hstep
  let t : ℕ → State := Nat.rec ⟨S, subset_rfl, hS⟩ fun n u ↦ next n u
  have hanti : Antitone (fun n ↦ (t n).val) :=
    antitone_nat_of_succ_le fun n ↦ hsub n (t n)
  obtain ⟨Q, hQfirst, hQ, hQt⟩ := hP.exists_subset_first hanti
    (fun n ↦ (t n).property.2)
  have hQS : Q ⊆ S := hQfirst
  have hB := hcap Q hQS hQ
  obtain ⟨A, hA, C, hC, hAC⟩ := hB.nontrivial
  have hsmall := h𝒜.finite_inter (hBA hA.1) (hBA hC.1) hAC
  obtain ⟨n, hnA, hnAC⟩ := ((h𝒜.infinite_members A (hBA hA.1)).sdiff hsmall).nonempty
  have hnC : n ∉ C := fun h ↦ hnAC ⟨hnA, h⟩
  have hNo (Z : Set ℕ) (hZ : Z ∈ support (piece ℬ n (bit n (t n))) Q) : False := by
    have hZ' := support_mono_almost (hQt (n + 1)) hZ
    have he : support (piece ℬ n (bit n (t n))) (t (n + 1)).val = ∅ := hempty n (t n)
    rw [he] at hZ'
    exact hZ'
  cases hb : bit n (t n) with
  | false => exact hNo C ⟨by simp [piece, hb, hC.1, hnC], hC.2⟩
  | true => exact hNo A ⟨by simp [piece, hb, hA.1, hnA], hA.2⟩

end TopologyByExample.MADSlicing

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.MADSlicing
section _Consolidated_003

/-!
# Countably many capturing slices of a maximal almost-disjoint family

Repeated binary splitting produces disjoint subfamilies. A positive
pseudointersection of the underlying sets preserves every capturing property,
so each positive subset meets infinitely many members of every labelled slice.
This is the countable slicing construction in van Douwen's Lemma 7.5.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Enlarging the family preserves support. -/
theorem support_family_mono {𝒜 ℬ : Set (Set ℕ)} (h : 𝒜 ⊆ ℬ) (S : Set ℕ) :
    support 𝒜 S ⊆ support ℬ S := fun _ hA ↦ ⟨h hA.1, hA.2⟩

/-- Enlarging the family preserves positivity. -/
theorem Positive.family_mono {𝒜 ℬ : Set (Set ℕ)} {S : Set ℕ}
    (hS : Positive 𝒜 S) (h : 𝒜 ⊆ ℬ) : Positive ℬ S :=
  hS.mono (support_family_mono h S)

/-- A capturing property persists on an almost contained underlying set. -/
theorem Captures.mono_almost {𝒜 ℬ : Set (Set ℕ)} {S T : Set ℕ}
    (h : Captures 𝒜 ℬ T) (hST : S ⊆* T) : Captures 𝒜 ℬ S := by
  intro U hUS hU
  have hu : U ⊆* U ∩ T := by
    exact hST.subset (by rintro x ⟨hx, hn⟩; exact ⟨hUS hx, fun ht ↦ hn ⟨hx, ht⟩⟩)
  exact (h (U ∩ T) inter_subset_right (hU.mono_almost hu)).mono_almost
    (almostSubset_of_subset inter_subset_left)

/-- An infinite maximal almost-disjoint family has disjoint capturing subfamilies. -/
theorem exists_disjoint_capturing_slices {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (hInf : 𝒜.Infinite) :
    ∃ Y : Set ℕ, Positive 𝒜 Y ∧ ∃ C : ℕ → Set (Set ℕ),
      (∀ n, C n ⊆ 𝒜) ∧ Pairwise (fun m n ↦ Disjoint (C m) (C n)) ∧
      ∀ n, Captures 𝒜 (C n) Y := by
  classical
  let State := {p : Set (Set ℕ) × Set ℕ //
    p.1 ⊆ 𝒜 ∧ Positive 𝒜 p.2 ∧ Captures 𝒜 p.1 p.2}
  have hP := positivePCollection_of_maximal h𝒜
  have hstep (s : State) : ∃ u : State,
      u.val.1 ⊆ s.val.1 ∧ u.val.2 ⊆ s.val.2 ∧
      Captures 𝒜 (s.val.1 \ u.val.1) u.val.2 := by
    obtain ⟨n, T, hT, hp, hc⟩ := exists_capturing_split h𝒜.toIsAlmostDisjointFamily
      hP s.property.1 s.property.2.1 s.property.2.2
    refine ⟨⟨(piece s.val.1 n false, T),
      (piece_subset _ _ _).trans s.property.1, hp, hc false⟩,
      piece_subset _ _ _, hT, ?_⟩
    simpa only [piece_true_eq_sdiff] using hc true
  choose next hB hY hc using hstep
  let s : ℕ → State := Nat.rec
    ⟨(𝒜, univ), subset_rfl, positive_univ h𝒜.toIsAlmostDisjointFamily hInf,
      captures_self _ _⟩ fun _ u ↦ next u
  have hBA : Antitone (fun n ↦ (s n).val.1) :=
    antitone_nat_of_succ_le fun n ↦ hB (s n)
  have hYA : Antitone (fun n ↦ (s n).val.2) :=
    antitone_nat_of_succ_le fun n ↦ hY (s n)
  obtain ⟨Y, hpos, hsub⟩ := hP (fun n ↦ (s n).val.2) hYA
    (fun n ↦ (s n).property.2.1)
  let C : ℕ → Set (Set ℕ) := fun n ↦ (s n).val.1 \ (s (n + 1)).val.1
  refine ⟨Y, hpos, C, fun n ↦ sdiff_subset.trans (s n).property.1, ?_, ?_⟩
  · intro m n hmn
    apply disjoint_left.mpr
    rintro A hAm hAn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hAm.2 (hBA (Nat.succ_le_of_lt h) hAn.1)
    · exact hAn.2 (hBA (Nat.succ_le_of_lt h) hAm.1)
  · intro n
    exact (hc (s n)).mono_almost (hsub (n + 1))

/-- Label a family by disjoint subfamilies, sending the unused members to zero. -/
def sliceLabel (C : ℕ → Set (Set ℕ)) (A : Set ℕ) : ℕ := by
  classical
  exact if h : ∃ n, A ∈ C n then h.choose else 0

/-- A member of a disjoint slice receives that slice's label. -/
theorem sliceLabel_eq {C : ℕ → Set (Set ℕ)}
    (hC : Pairwise (fun m n ↦ Disjoint (C m) (C n)))
    {A : Set ℕ} {n : ℕ} (hA : A ∈ C n) : sliceLabel C A = n := by
  classical
  have hex : ∃ k, A ∈ C k := ⟨n, hA⟩
  rw [sliceLabel, dite_eq_left hex]
  by_contra hn
  exact disjoint_left.mp (hC hn) hex.choose_spec hA

/-- A positive restriction admits countably many labelled slices, each capturing all positives. -/
theorem exists_slicing {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (hInf : 𝒜.Infinite) :
    ∃ Y : Set ℕ, Positive 𝒜 Y ∧ ∃ L : Set ℕ → ℕ,
      ∀ n, Captures 𝒜 {A | A ∈ 𝒜 ∧ L A = n} Y := by
  obtain ⟨Y, hY, C, hCA, hd, hc⟩ := exists_disjoint_capturing_slices h𝒜 hInf
  refine ⟨Y, hY, sliceLabel C, ?_⟩
  intro n S hS hpos
  exact (hc n S hS hpos).family_mono
    (fun A hA ↦ ⟨hCA n hA, sliceLabel_eq hd hA⟩)

end TopologyByExample.MADSlicing

end
end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.MADPullback
section _Consolidated_004

/-!
# Restricting and enumerating a maximal almost-disjoint family

An enumeration of an infinite subset pulls its supported family back to the
naturals. Almost disjointness makes this pullback injective on supported
members. The resulting family is again maximal, and positivity is preserved
exactly by the enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Function

namespace TopologyByExample.MADSlicing

variable {𝒜 : Set (Set ℕ)} {Y : Set ℕ} {e : ℕ → ℕ}

/-- Pull back precisely those family members meeting the enumerated set infinitely. -/
def pullbackFamily (𝒜 : Set (Set ℕ)) (Y : Set ℕ) (e : ℕ → ℕ) : Set (Set ℕ) :=
  (fun A ↦ e ⁻¹' A) '' support 𝒜 Y

/-- The image of a pulled-back intersection is the original intersection with the image. -/
theorem image_preimage_inter (A S : Set ℕ) :
    e '' ((e ⁻¹' A) ∩ S) = A ∩ e '' S := by
  ext x
  constructor
  · rintro ⟨n, ⟨hnA, hnS⟩, rfl⟩
    exact ⟨hnA, mem_image_of_mem _ hnS⟩
  · rintro ⟨hxA, n, hnS, rfl⟩
    exact ⟨n, ⟨hxA, hnS⟩, rfl⟩

/-- Infinite intersections are preserved by an injective enumeration. -/
theorem infinite_preimage_inter_iff (he : Injective e) (A S : Set ℕ) :
    ((e ⁻¹' A) ∩ S).Infinite ↔ (A ∩ e '' S).Infinite := by
  rw [← image_preimage_inter]
  exact (infinite_image_iff he.injOn).symm

/-- A supported family member pulls back to an infinite set. -/
theorem infinite_preimage_of_support (he : Injective e) (hr : range e = Y)
    {A : Set ℕ} (hA : A ∈ support 𝒜 Y) : (e ⁻¹' A).Infinite := by
  have h := (infinite_preimage_inter_iff he A univ).mpr
    (by simpa only [image_univ, hr] using hA.2)
  simpa only [inter_univ] using h

/-- Almost disjointness makes the pullback injective on supported members. -/
theorem preimage_injOn_support (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) :
    InjOn (fun A ↦ e ⁻¹' A) (support 𝒜 Y) := by
  intro A hA B hB hab
  by_contra hn
  have hinf : (e ⁻¹' (A ∩ B)).Infinite := by
    simpa only [preimage_inter, hab, inter_self] using
      infinite_preimage_of_support he hr hB
  exact hinf ((h𝒜.finite_inter hA.1 hB.1 hn).preimage he.injOn)

/-- Pulling back a supported family preserves almost disjointness. -/
theorem almostDisjoint_pullbackFamily (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) :
    IsAlmostDisjointFamily (pullbackFamily 𝒜 Y e) := by
  constructor
  · rintro B ⟨A, hA, rfl⟩
    exact infinite_preimage_of_support he hr hA
  · rintro B ⟨A, hA, rfl⟩ D ⟨C, hC, rfl⟩ hne
    have hAC : A ≠ C := fun h ↦ hne (congrArg (fun E ↦ e ⁻¹' E) h)
    simpa only [preimage_inter] using
      (h𝒜.finite_inter hA.1 hC.1 hAC).preimage he.injOn

/-- The support after pullback is exactly the image of the original support. -/
theorem support_pullbackFamily (he : Injective e) (hr : range e = Y) (S : Set ℕ) :
    support (pullbackFamily 𝒜 Y e) S =
      (fun A ↦ e ⁻¹' A) '' support 𝒜 (e '' S) := by
  ext B
  constructor
  · rintro ⟨⟨A, hA, rfl⟩, hAS⟩
    exact ⟨A, ⟨hA.1, (infinite_preimage_inter_iff he A S).mp hAS⟩, rfl⟩
  · rintro ⟨A, hA, rfl⟩
    have hAY : A ∈ support 𝒜 Y :=
      support_mono (hr ▸ image_subset_range e S) hA
    exact ⟨⟨A, hAY, rfl⟩, (infinite_preimage_inter_iff he A S).mpr hA.2⟩

/-- The enumerated positive sets are exactly the positive sets of the pulled-back family. -/
theorem positive_pullbackFamily_iff (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) (S : Set ℕ) :
    Positive (pullbackFamily 𝒜 Y e) S ↔ Positive 𝒜 (e '' S) := by
  unfold Positive
  rw [support_pullbackFamily he hr]
  exact infinite_image_iff ((preimage_injOn_support h𝒜 he hr).mono
    (support_mono (hr ▸ image_subset_range e S)))

/-- Maximality survives restriction to an infinite set and its enumeration. -/
theorem maximal_pullbackFamily (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) :
    IsMaximalAlmostDisjointFamily (pullbackFamily 𝒜 Y e) := by
  refine ⟨almostDisjoint_pullbackFamily h𝒜.toIsAlmostDisjointFamily he hr, ?_⟩
  intro S hS
  obtain ⟨A, hA, hAS⟩ := h𝒜.meets_infinite (e '' S) (hS.image he.injOn)
  have hAY : A ∈ support 𝒜 Y :=
    support_mono (hr ▸ image_subset_range e S) ⟨hA, hAS⟩
  exact ⟨e ⁻¹' A, ⟨A, hAY, rfl⟩, (infinite_preimage_inter_iff he A S).mpr hAS⟩

end TopologyByExample.MADSlicing

end
end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.MADLabelled
section _Consolidated_005

/-!
# An actual labelled maximal almost-disjoint family

The positive restriction from the splitting argument is enumerated by the
naturals, and its family and labels are transported along that enumeration.
The resulting maximal almost-disjoint family has every label represented
infinitely often on the support of every positive set. No existence or
labelling hypothesis is added to the construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Function

namespace TopologyByExample.MADSlicing

/-- The label of the original supported member, with a default off the pulled-back family. -/
def pullbackLabel (𝒜 : Set (Set ℕ)) (Y : Set ℕ) (e : ℕ → ℕ)
    (L : Set ℕ → ℕ) (B : Set ℕ) : ℕ := by
  classical
  exact if h : B ∈ pullbackFamily 𝒜 Y e then L h.choose else 0

/-- Pullback preserves the label of each supported member of an almost-disjoint family. -/
theorem pullbackLabel_preimage {𝒜 : Set (Set ℕ)} {Y : Set ℕ} {e : ℕ → ℕ}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (he : Injective e) (hr : range e = Y)
    (L : Set ℕ → ℕ) {A : Set ℕ} (hA : A ∈ support 𝒜 Y) :
    pullbackLabel 𝒜 Y e L (e ⁻¹' A) = L A := by
  classical
  have hB : e ⁻¹' A ∈ pullbackFamily 𝒜 Y e := ⟨A, hA, rfl⟩
  rw [pullbackLabel, dite_eq_left hB]
  exact congrArg L ((preimage_injOn_support h𝒜 he hr)
    hB.choose_spec.1 hA hB.choose_spec.2)

/-- Enumerating the positive restriction turns all its capturing labels into global slices. -/
theorem exists_globally_sliced_family :
    ∃ 𝒜 : Set (Set ℕ), IsMaximalAlmostDisjointFamily 𝒜 ∧ 𝒜.Infinite ∧
      ∃ L : Set ℕ → ℕ, ∀ n, Captures 𝒜 {A | A ∈ 𝒜 ∧ L A = n} univ := by
  classical
  obtain ⟨𝒜, hInf, h𝒜⟩ := exists_infinite_maximalAlmostDisjointFamily
  obtain ⟨Y, hY, L, hc⟩ := exists_slicing h𝒜 hInf
  let : Infinite Y := hY.infinite.to_subtype
  let e₀ : ℕ ≃ Y := Classical.choice inferInstance
  let e : ℕ → ℕ := fun n ↦ (e₀ n).val
  have he : Injective e := Subtype.val_injective.comp e₀.injective
  have hr : range e = Y := by
    ext y
    constructor
    · rintro ⟨n, rfl⟩
      exact (e₀ n).property
    · intro hy
      obtain ⟨n, hn⟩ := e₀.surjective ⟨y, hy⟩
      exact ⟨n, congrArg Subtype.val hn⟩
  let ℬ := pullbackFamily 𝒜 Y e
  let K := pullbackLabel 𝒜 Y e L
  have hℬ : IsMaximalAlmostDisjointFamily ℬ := maximal_pullbackFamily h𝒜 he hr
  have hℬInf : ℬ.Infinite := by
    have hp : Positive ℬ univ := (positive_pullbackFamily_iff
      h𝒜.toIsAlmostDisjointFamily he hr univ).mpr
      (by simpa only [image_univ, hr] using hY)
    exact hp.mono (support_subset ℬ univ)
  refine ⟨ℬ, hℬ, hℬInf, K, ?_⟩
  intro n S _ hS
  have hS' : Positive 𝒜 (e '' S) :=
    (positive_pullbackFamily_iff h𝒜.toIsAlmostDisjointFamily he hr S).mp hS
  have hp := hc n (e '' S) (hr ▸ image_subset_range e S) hS'
  let 𝒞 : Set (Set ℕ) := {A | A ∈ 𝒜 ∧ L A = n}
  have h𝒞 : IsAlmostDisjointFamily 𝒞 :=
    ⟨fun A hA ↦ h𝒜.infinite_members A hA.1,
      fun _ hA _ hB hne ↦ h𝒜.finite_inter hA.1 hB.1 hne⟩
  have hp' : Positive (pullbackFamily 𝒞 Y e) S :=
    (positive_pullbackFamily_iff h𝒞 he hr S).mpr hp
  apply hp'.family_mono
  rintro B ⟨A, hA, rfl⟩
  have hAY : A ∈ support 𝒜 Y := ⟨hA.1.1, hA.2⟩
  exact ⟨⟨A, hAY, rfl⟩,
    (pullbackLabel_preimage h𝒜.toIsAlmostDisjointFamily he hr L hAY).trans hA.1.2⟩

/-- The set-theoretic data of the van Douwen construction, with its proved slicing property. -/
structure LabelledFamily where
  /-- The actual maximal almost-disjoint family of subsets of the naturals. -/
  family : Set (Set ℕ)
  /-- Maximality in the usual infinite-intersection sense. -/
  maximal : IsMaximalAlmostDisjointFamily family
  /-- Infinitely many family members are present. -/
  infinite : family.Infinite
  /-- The prescribed limit of each family member. -/
  label : Set ℕ → ℕ
  /-- Every positive set is positive for each labelled subfamily. -/
  captures : ∀ n, Captures family {A | A ∈ family ∧ label A = n} univ

/-- A labelled family is obtained from maximality, positive diagonals and repeated splitting. -/
def labelledFamily : LabelledFamily := Classical.choice (by
  obtain ⟨𝒜, hm, hi, L, hc⟩ := exists_globally_sliced_family
  exact ⟨⟨𝒜, hm, hi, L, hc⟩⟩)

/-- Every natural number labels some member of a constructed labelled family. -/
theorem LabelledFamily.label_surjective (d : LabelledFamily) (n : ℕ) :
    ∃ A ∈ d.family, d.label A = n := by
  have hp := d.captures n univ subset_rfl
    (positive_univ d.maximal.toIsAlmostDisjointFamily d.infinite)
  obtain ⟨A, hA⟩ := hp.nonempty
  exact ⟨A, hA.1⟩

end TopologyByExample.MADSlicing

end
end
end _Consolidated_005
