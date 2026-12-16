/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.SparseTwin010

/-!
# `TopologyByExample.Theorems.MADPositive`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MADDiagonal
section _Consolidated_001

/-!
# A countable diagonal meeting prescribed sets infinitely

This is the sequential form of the diagonal selection in van Douwen,
*An anti-Hausdorff Fréchet space in which convergent sequences have unique
limits*, Lemma 7.2. Unlike an ordinary pseudointersection, the selected set
must still meet every one of countably many compatible test sets infinitely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- A decreasing sequence admits a pseudointersection meeting every compatible test set. -/
theorem exists_almostSubset_meeting_infinite {Q K : ℕ → Set ℕ}
    (hQ : Antitone Q) (hK : ∀ k n, (K k ∩ Q n).Infinite) :
    ∃ E : Set ℕ, (∀ n, E ⊆* Q n) ∧ ∀ k, (K k ∩ E).Infinite := by
  classical
  choose a ha hlarge using fun (n : ℕ) (k : Fin (n + 1)) ↦ (hK k.val n).exists_gt n
  let E : Set ℕ := ⋃ n, range (a n)
  refine ⟨E, ?_, ?_⟩
  · intro m
    apply ((finite_Iio m).biUnion fun n _ ↦ finite_range (a n)).subset
    rintro x ⟨hx, hnot⟩
    obtain ⟨n, k, rfl⟩ := mem_iUnion.mp hx
    have hnm : n < m := lt_of_not_ge fun hmn ↦ hnot (hQ hmn (ha n k).2)
    exact mem_iUnion₂.mpr ⟨n, hnm, mem_range_self k⟩
  · intro k
    apply infinite_of_forall_exists_gt
    intro b
    let n := max b k
    let i : Fin (n + 1) := ⟨k, Nat.lt_succ_of_le (le_max_right b k)⟩
    exact ⟨a n i, ⟨(ha n i).1, mem_iUnion.mpr ⟨n, mem_range_self i⟩⟩,
      (le_max_left b k).trans_lt (hlarge n i)⟩

end TopologyByExample.MADSlicing

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.MADPositive
section _Consolidated_002

/-!
# Positive sets for an almost-disjoint family

A set is positive when infinitely many family members meet it infinitely.
The definitions retain the actual sets and the existing almost-disjoint
family interface. Maximality controls the complementary finite-support case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Family members meeting a given set infinitely. -/
def support (𝒜 : Set (Set ℕ)) (S : Set ℕ) : Set (Set ℕ) :=
  {A | A ∈ 𝒜 ∧ (A ∩ S).Infinite}

/-- Positivity means infinitely many members have infinite intersection. -/
def Positive (𝒜 : Set (Set ℕ)) (S : Set ℕ) : Prop := (support 𝒜 S).Infinite

/-- Supported members belong to the original family. -/
theorem support_subset (𝒜 : Set (Set ℕ)) (S : Set ℕ) : support 𝒜 S ⊆ 𝒜 :=
  fun _ h ↦ h.1

/-- Enlarging the tested set preserves each infinite intersection. -/
theorem support_mono {𝒜 : Set (Set ℕ)} {S T : Set ℕ} (hST : S ⊆ T) :
    support 𝒜 S ⊆ support 𝒜 T :=
  fun _ h ↦ ⟨h.1, h.2.mono (inter_subset_inter_right _ hST)⟩

/-- Almost inclusion also preserves each supported member. -/
theorem support_mono_almost {𝒜 : Set (Set ℕ)} {S T : Set ℕ} (hST : S ⊆* T) :
    support 𝒜 S ⊆ support 𝒜 T := by
  intro A hA
  refine ⟨hA.1, AlmostSubset.infinite ?_ hA.2⟩
  exact hST.subset (by intro x hx; exact ⟨hx.1.2, fun h ↦ hx.2 ⟨hx.1.1, h⟩⟩)

/-- Positivity is upward closed under almost inclusion. -/
theorem Positive.mono_almost {𝒜 : Set (Set ℕ)} {S T : Set ℕ}
    (hS : Positive 𝒜 S) (hST : S ⊆* T) : Positive 𝒜 T :=
  hS.mono (support_mono_almost hST)

/-- The whole underlying set is positive for any infinite family of infinite sets. -/
theorem positive_univ {𝒜 : Set (Set ℕ)} (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (hInf : 𝒜.Infinite) : Positive 𝒜 univ := by
  have he : support 𝒜 univ = 𝒜 := by
    ext A
    simp only [support, mem_ofPred_eq, inter_univ]
    exact ⟨And.left, fun h ↦ ⟨h, h𝒜.infinite_members A h⟩⟩
  simpa only [Positive, he] using hInf

/-- A positive tested set is infinite. -/
theorem Positive.infinite {𝒜 : Set (Set ℕ)} {S : Set ℕ}
    (hS : Positive 𝒜 S) : S.Infinite := by
  obtain ⟨A, hA⟩ := hS.nonempty
  exact hA.2.mono inter_subset_right

/-- The supported members cover all but finitely many points for a maximal family. -/
theorem almostSubset_sUnion_support {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (S : Set ℕ) : S ⊆* ⋃₀ support 𝒜 S := by
  by_contra h
  obtain ⟨A, hA, hAS⟩ := h𝒜.meets_infinite (S \ ⋃₀ support 𝒜 S) h
  have hmem : A ∈ support 𝒜 S :=
    ⟨hA, hAS.mono (inter_subset_inter_right _ sdiff_subset)⟩
  have he : A ∩ (S \ ⋃₀ support 𝒜 S) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    rintro x ⟨hxA, _, hx⟩
    exact hx (mem_sUnion.mpr ⟨A, hmem, hxA⟩)
  exact hAS (he ▸ finite_empty)

end TopologyByExample.MADSlicing

end
end
end _Consolidated_002
