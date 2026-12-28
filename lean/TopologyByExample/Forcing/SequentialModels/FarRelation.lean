/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.SetTheory.Cardinal.Aleph
import TopologyByExample.Spaces.OmegaOne
import Mathlib.Data.Nat.Nth
import Mathlib.Topology.UrysohnsLemma

/-!
# Pairs of sets of natural numbers with disjoint closures

A sequence in a compact Hausdorff space gives a relation between sets of natural numbers: `A` and
`B` are far from each other if the sets of the terms with index in `A` and in `B` have disjoint
closures. This relation has the usual properties of a proximity. If the sequence has no convergent
subsequence, then every infinite set is split into two infinite parts by a pair of far sets; we say
that the relation is splitting. A free sequence of length `ω₁` in the closure of the sequence can be
described by `ω₁` pairs of far sets with a finite intersection property.

So countably tight compact Hausdorff spaces are sequentially compact if every splitting relation of
this kind has a free sequence. The last statement is about sets of natural numbers only.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample

/-- The countable ordinals. -/
abbrev CountableOrdinal : Type := (Ordinal.omega (1 : Ordinal.{0})).ToType

/-- A relation between sets of natural numbers which has the properties of being far in a
proximity: it is symmetric, holds only between disjoint sets, is inherited by subsets, is closed
under finite unions, and between two far sets there is a set `C` which is far from the first one
and whose complement is far from the second one. -/
structure IsFar (R : Set ℕ → Set ℕ → Prop) : Prop where
  /-- The relation is symmetric. -/
  symm : ∀ ⦃A B⦄, R A B → R B A
  /-- Far sets are disjoint. -/
  disjoint : ∀ ⦃A B⦄, R A B → Disjoint A B
  /-- Subsets of far sets are far. -/
  mono : ∀ ⦃A A' B⦄, A ⊆ A' → R A' B → R A B
  /-- A finite union of sets which are far from `B` is far from `B`. -/
  union : ∀ ⦃A A' B⦄, R A B → R A' B → R (A ∪ A') B
  /-- Two far sets are separated by a set and its complement. -/
  between : ∀ ⦃A B⦄, R A B → ∃ C, R A C ∧ R Cᶜ B

/-- Every infinite set is split into two infinite parts by some pair of far sets. -/
@[expose] def IsSplittingFar (R : Set ℕ → Set ℕ → Prop) : Prop :=
  ∀ b : Set ℕ, b.Infinite → ∃ A B, R A B ∧ (b ∩ A).Infinite ∧ (b ∩ B).Infinite

/-- The pairs `(A ξ, B ξ)` of far sets form a free sequence: for each `η` all the sets `B ξ` with
`ξ ≤ η` together with all the sets `A ξ` with `ξ > η` have the finite intersection property. -/
@[expose] def IsFreeSequenceOfPairs (R : Set ℕ → Set ℕ → Prop)
    (A B : CountableOrdinal → Set ℕ) : Prop :=
  (∀ ξ, R (A ξ) (B ξ)) ∧ ∀ η, ∀ s t : Finset CountableOrdinal,
    (∀ ξ ∈ s, ξ ≤ η) → (∀ ξ ∈ t, η < ξ) → ∃ n, (∀ ξ ∈ s, n ∈ B ξ) ∧ ∀ ξ ∈ t, n ∈ A ξ

/-- Every splitting relation has a free sequence of length `ω₁`. -/
@[expose] def SplittingFarHasFreeSequence : Prop :=
  ∀ R : Set ℕ → Set ℕ → Prop, IsFar R → IsSplittingFar R → ∃ A B, IsFreeSequenceOfPairs R A B

variable {X : Type*} [TopologicalSpace X]

/-- Two sets of indices are far if the corresponding sets of terms have disjoint closures. -/
@[expose] def closureFar (u : ℕ → X) (A B : Set ℕ) : Prop :=
  Disjoint (closure (u '' A)) (closure (u '' B))

/-- In a compact Hausdorff space disjointness of closures has the properties of being far. -/
theorem isFar_closureFar [CompactSpace X] [T2Space X] (u : ℕ → X) : IsFar (closureFar u) where
  symm _ _ h := Disjoint.symm h
  disjoint A B h := disjoint_left.mpr fun n hA hB ↦ disjoint_left.mp h
    (subset_closure (mem_image_of_mem u hA)) (subset_closure (mem_image_of_mem u hB))
  mono _ _ _ hA h := Disjoint.mono_left (closure_mono (image_mono hA)) h
  union A A' B h h' := by
    unfold closureFar
    rw [image_union, closure_union]
    exact Disjoint.union_left h h'
  between A B h := by
    obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
      isClosed_closure h
    have hle (c : ℝ) : IsClosed {x | f x ≤ c} := isClosed_le f.continuous continuous_const
    have hge (c : ℝ) : IsClosed {x | c ≤ f x} := isClosed_le continuous_const f.continuous
    refine ⟨{n | 1 / 2 ≤ f (u n)}, disjoint_left.mpr fun x hx hx' ↦ ?_,
      disjoint_left.mpr fun x hx hx' ↦ ?_⟩
    · have h0 : f x = 0 := hf0 hx
      have h1 : 1 / 2 ≤ f x :=
        closure_minimal (by rintro _ ⟨n, hn, rfl⟩; exact hn) (hge (1 / 2)) hx'
      norm_num [h0] at h1
    · have h0 : f x = 1 := hf1 hx'
      have h1 : f x ≤ 1 / 2 :=
        closure_minimal (by
          rintro _ ⟨n, hn, rfl⟩
          exact (not_le.mp (show ¬ 1 / 2 ≤ f (u n) from hn)).le) (hle (1 / 2)) hx
      norm_num [h0] at h1

/-- A sequence without convergent subsequence in a compact Hausdorff space gives a splitting
relation. -/
theorem isSplittingFar_closureFar [CompactSpace X] [T2Space X] {u : ℕ → X}
    (hu : ¬ ∃ x, ∃ f : ℕ → ℕ, StrictMono f ∧ Tendsto (u ∘ f) atTop (𝓝 x)) :
    IsSplittingFar (closureFar u) := by
  intro b hb
  let e := Nat.nth (· ∈ b)
  have he : StrictMono e := Nat.nth_strictMono hb
  have heb (n : ℕ) : e n ∈ b := Nat.nth_mem_of_infinite hb n
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (map (u ∘ e) atTop)
  obtain ⟨w, hw, hzw⟩ : ∃ w, ClusterPt w (map (u ∘ e) atTop) ∧ w ≠ z := by
    by_contra! h
    exact hu ⟨z, e, he, isCompact_univ.le_nhds_of_unique_clusterPt (by simp)
      fun y _ hy ↦ h y hy⟩
  obtain ⟨O, hzO, hO, O', hwO, hO', hd⟩ := exists_open_nhds_disjoint_closure hzw.symm
  have hinf {y : X} (hy : ClusterPt y (map (u ∘ e) atTop)) {O : Set X} (hO : IsOpen O)
      (hyO : y ∈ O) : (b ∩ {n | u n ∈ O}).Infinite := by
    have h : ∃ᶠ n in atTop, u (e n) ∈ O := MapClusterPt.frequently hy (hO.mem_nhds hyO)
    refine ((Nat.frequently_atTop_iff_infinite.mp h).image he.injective.injOn).mono ?_
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨heb n, hn⟩
  exact ⟨_, _, hd.mono (closure_mono (image_preimage_subset u O))
    (closure_mono (image_preimage_subset u O')), hinf hz hO hzO, hinf hw hO' hwO⟩

private theorem exists_bound {I : Set CountableOrdinal} (hI : I.Countable) :
    ∃ ξ, ∀ η ∈ I, η < ξ := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (s := I) hI
  obtain ⟨c, hc⟩ : ∃ c : OmegaOne, c ∉ Iic b := by
    by_contra! h
    exact not_countable_univ ((OmegaOne.countable_Iic b).mono fun c _ ↦ h c)
  exact ⟨c, fun η hη ↦ (hb hη).trans_lt (not_le.mp hc)⟩

/-- In a countably tight compact space there is no free sequence of pairs of length `ω₁`. -/
theorem not_isFreeSequenceOfPairs [CompactSpace X] [CountablyTightSpace X] (u : ℕ → X)
    (A B : CountableOrdinal → Set ℕ) : ¬ IsFreeSequenceOfPairs (closureFar u) A B := by
  classical
  rintro ⟨hfar, hfin⟩
  have : Nonempty CountableOrdinal := inferInstanceAs (Nonempty OmegaOne)
  let C (η ξ : CountableOrdinal) : Set X := closure (u '' if ξ ≤ η then B ξ else A ξ)
  have hC (η : CountableOrdinal) : (⋂ ξ, C η ξ).Nonempty := by
    refine CompactSpace.iInter_nonempty (fun ξ ↦ isClosed_closure) fun s ↦ ?_
    obtain ⟨n, h, h'⟩ := hfin η (s.filter (· ≤ η)) (s.filter (η < ·)) (by simp) (by simp)
    refine ⟨u n, mem_iInter₂.mpr fun ξ hξ ↦ subset_closure (mem_image_of_mem u ?_)⟩
    split_ifs with hle
    · exact h ξ (Finset.mem_filter.mpr ⟨hξ, hle⟩)
    · exact h' ξ (Finset.mem_filter.mpr ⟨hξ, not_le.mp hle⟩)
  choose y hy using hC
  have hyB {ξ η : CountableOrdinal} (h : ξ ≤ η) : y η ∈ closure (u '' B ξ) := by
    simpa [C, h] using mem_iInter.mp (hy η) ξ
  have hyA {ξ η : CountableOrdinal} (h : η < ξ) : y η ∈ closure (u '' A ξ) := by
    simpa [C, h.not_ge] using mem_iInter.mp (hy η) ξ
  have hx : (⋂ ξ, closure (y '' Ici ξ)).Nonempty := by
    refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _
      (fun ξ ζ ↦ ⟨max ξ ζ, ?_, ?_⟩) (fun ξ ↦ (nonempty_Ici.image y).closure)
      (fun ξ ↦ isClosed_closure.isCompact) fun ξ ↦ isClosed_closure
    · exact closure_mono (image_mono (Ici_subset_Ici.mpr (le_max_left _ _)))
    · exact closure_mono (image_mono (Ici_subset_Ici.mpr (le_max_right _ _)))
  obtain ⟨x, hx⟩ := hx
  have hxr : x ∈ closure (range y) := by
    obtain ⟨ξ⟩ : Nonempty CountableOrdinal := inferInstance
    exact closure_mono (image_subset_range _ _) (mem_iInter.mp hx ξ)
  obtain ⟨D, hD, hDc, hxD⟩ := CountablyTightSpace.out _ x hxr
  obtain ⟨I, hI, rfl⟩ : ∃ I : Set CountableOrdinal, I.Countable ∧ y '' I = D := by
    obtain ⟨I, -, hb⟩ := (surjOn_iff_exists_bijOn_subset (s := univ)).mp
      (show SurjOn y univ D by simpa [SurjOn] using hD)
    exact ⟨I, countable_of_injective_of_countable_image hb.injOn (hb.image_eq ▸ hDc), hb.image_eq⟩
  obtain ⟨ξ, hξ⟩ := exists_bound hI
  refine disjoint_left.mp (hfar ξ) (closure_minimal ?_ isClosed_closure hxD)
    (closure_minimal ?_ isClosed_closure (mem_iInter.mp hx ξ))
  · rintro _ ⟨η, hη, rfl⟩
    exact hyA (hξ η hη)
  · rintro _ ⟨η, hη, rfl⟩
    exact hyB hη

/-- If every splitting relation has a free sequence, then every countably tight compact Hausdorff
space is sequentially compact. -/
theorem seqCompactSpace_of_splittingFarHasFreeSequence (h : SplittingFarHasFreeSequence)
    [CompactSpace X] [T2Space X] [CountablyTightSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  by_contra hu
  obtain ⟨A, B, hAB⟩ := h _ (isFar_closureFar u) (isSplittingFar_closureFar
    fun ⟨x, f, hf, hx⟩ ↦ hu ⟨x, mem_univ x, f, hf, hx⟩)
  exact not_isFreeSequenceOfPairs u A B hAB

end TopologyByExample
