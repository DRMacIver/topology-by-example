/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Transferring all five α-properties at a point

An injection may leave extra points outside its range. If the inverse
image alone determines convergence, those extra points may all be kept
when amalgamating rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

/-- The selection problem at a single point, with the same hypotheses as
the global property. -/
def Selects (k : Kind) (x : X) : Prop :=
  ∀ s : ℕ → Set X,
    (∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n)) →
    (k = .half → Pairwise (Disjoint on s)) →
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges x A ∧ Captures s A k

variable {x : X} {y : Y} {f : Y → X}

omit [TopologicalSpace X] in
private theorem large_inter {S A : Set X} (hs : S.Infinite) (hf : (S \ A).Finite) :
    (S ∩ A).Infinite :=
  (hs.sdiff hf).mono (by intro z hz; exact ⟨hz.1, by by_contra hn; exact hz.2 ⟨hz.1, hn⟩⟩)

omit [TopologicalSpace X] in
private theorem capture_almost {s : ℕ → Set X} {A : Set X} (hs : ∀ n, (s n).Infinite)
    (hf : ∀ n, (s n \ A).Finite) : Captures s A k := by
  have hm (n) := large_inter (hs n) (hf n)
  cases k
  · exact hf
  · exact all_infinite hf
  · exact hm
  · exact all_infinite hm
  · exact all_infinite fun n ↦ (hm n).nonempty

/-- A countable local base suffices, independently of the other points. -/
theorem selects_of_countable (h : (𝓝 x).IsCountablyGenerated) : Selects k x := by
  intro s hs _
  obtain ⟨A, ha, hc, hi, hu, hf⟩ := diagonal x s hs fun _ _ ↦ by
    unfold nhdsWithin
    infer_instance
  exact ⟨A, ha, hc, hi, hu, capture_almost (fun n ↦ (hs n).2.1) hf⟩

/-- Selections restrict to an injection which preserves and reflects convergence of sets. -/
theorem Selects.restrict (h : Selects k x) (hi : Injective f)
    (hc : ∀ T : Set Y, Converges x (f '' T) ↔ Converges y T) : Selects k y := by
  intro s hs hd
  obtain ⟨A, ha, hA, hinf, ht, hk⟩ := h (fun n ↦ f '' s n)
    (fun n ↦ ⟨(hs n).1.image f, (hs n).2.1.image hi.injOn, (hc _).mpr (hs n).2.2⟩)
    (fun he _ _ hij ↦ disjoint_image_of_injective hi (hd he hij))
  rw [← image_iUnion] at ha
  have he := image_preimage_eq_of_subset (ha.trans (image_subset_range _ _))
  exact ⟨f ⁻¹' A, (image_subset_image_iff hi).mp (by rwa [he]), hA.preimage hi,
    .of_image f (by rwa [he]), (hc _).mp (by rwa [he]), captures_image hi (by rwa [he])⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem extend_capture (hi : Injective f) {s : ℕ → Set X} {T : Set Y} {A : Set X}
    (hs : ∀ n, (s n).Infinite) (he : ∀ n, f ⁻¹' (s n \ A) = (f ⁻¹' s n) \ T)
    (ha : ∀ n, s n \ A ⊆ range f) (ht : f '' T ⊆ A)
    (e : ℕ ≃ {n | (f ⁻¹' s n).Infinite})
    (hc : Captures (fun n ↦ f ⁻¹' s (e n)) T k) : Captures s A k := by
  have inj : Injective (fun n ↦ (e n).val) := Subtype.val_injective.comp e.injective
  have almost (n) (hn : ((f ⁻¹' s n) \ T).Finite) : (s n \ A).Finite := by
    rw [← he] at hn
    simpa only [image_preimage_eq_of_subset (ha n)] using hn.image f
  have lift (n) : f '' ((f ⁻¹' s n) ∩ T) ⊆ s n ∩ A := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨hz.1, ht (mem_image_of_mem _ hz.2)⟩
  cases k <;> simp only [Captures] at hc ⊢
  · intro n
    apply almost
    by_cases hn : (f ⁻¹' s n).Infinite
    · obtain ⟨i, hi'⟩ := e.surjective ⟨n, hn⟩
      simpa only [hi'] using hc i
    exact (not_infinite.mp hn).subset sdiff_subset
  · apply (hc.image inj.injOn).mono
    rintro _ ⟨i, hi', rfl⟩
    exact almost _ hi'
  · intro n
    by_cases hn : (f ⁻¹' s n).Infinite
    · obtain ⟨i, hi'⟩ := e.surjective ⟨n, hn⟩
      have h := hc i
      rw [hi'] at h
      exact (h.image hi.injOn).mono (lift n)
    exact large_inter (hs n) (almost n ((not_infinite.mp hn).subset sdiff_subset))
  · apply (hc.image inj.injOn).mono
    rintro _ ⟨i, hi', rfl⟩
    exact (Set.Infinite.image hi.injOn hi').mono (lift _)
  · apply (hc.image inj.injOn).mono
    rintro _ ⟨i, hi', rfl⟩
    exact ((show ((f ⁻¹' s (e i)) ∩ T).Nonempty from hi').image f).mono (lift _)

/-- When elements outside the range contribute no obstruction to convergence,
one can take them all in the amalgamation. -/
theorem Selects.extend (h : Selects k y) (hi : Injective f)
    (hc : ∀ S : Set X, Converges x S ↔ Converges y (f ⁻¹' S)) : Selects k x := by
  intro s hs hd
  let R := (⋃ n, s n) \ range f
  have hR : Converges x R := by
    apply (hc _).mpr
    intro U _
    exact finite_empty.subset fun z hz ↦ (hz.1.2 (mem_range_self z)).elim
  have hu : (⋃ n, s n).Countable := countable_iUnion fun n ↦ (hs n).1
  let I := {n | (f ⁻¹' s n).Infinite}
  by_cases hI : I.Finite
  · let A := R ∪ ⋃ n ∈ I, s n
    have ha : A ⊆ ⋃ n, s n :=
      union_subset sdiff_subset (iUnion₂_subset fun n _ ↦ subset_iUnion s n)
    have hf (n) : (s n \ A).Finite := by
      by_cases hn : n ∈ I
      · exact finite_empty.subset fun _ hz ↦
          (hz.2 (Or.inr (mem_iUnion₂.mpr ⟨n, hn, hz.1⟩))).elim
      have ht : (f ⁻¹' s n).Finite := not_infinite.mp hn
      refine (ht.image f).subset fun z hz ↦ ?_
      have hmem : z ∈ range f := by
        by_contra hn'
        exact hz.2 (Or.inl ⟨mem_iUnion.mpr ⟨n, hz.1⟩, hn'⟩)
      exact (image_preimage_eq_inter_range (f := f) (t := s n)).symm ▸
        (show z ∈ s n ∩ range f from ⟨hz.1, hmem⟩)
    have hm (n) := large_inter (hs n).2.1 (hf n)
    refine ⟨A, ha, hu.mono ha, (hm 0).mono inter_subset_right, ?_, ?_⟩
    · intro U hU
      simp only [A, union_sdiff_distrib, iUnion_sdiff]
      exact (hR U hU).union (hI.biUnion fun i _ ↦ (hs i).2.2 U hU)
    exact capture_almost (fun n ↦ (hs n).2.1) hf
  have : Infinite I := (show I.Infinite from hI).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ I) := nonempty_equiv_of_countable
  let t (n) := f ⁻¹' s (e n)
  obtain ⟨T, hT, -, ht, hv, hk⟩ := h t
    (fun n ↦ ⟨(hs _).1.preimage hi, (e n).property, (hc _).mp (hs _).2.2⟩)
    fun he _ _ hne ↦ (hd he ((Subtype.val_injective.comp e.injective).ne hne)).preimage f
  let A := f '' T ∪ R
  have ha : A ⊆ ⋃ n, s n := by
    refine union_subset ?_ sdiff_subset
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hT hz)
    exact mem_iUnion.mpr ⟨e n, hn⟩
  have he : f ⁻¹' A = T := by
    ext z
    simp [A, R, hi.mem_set_image]
  refine ⟨A, ha, hu.mono ha, (ht.image hi.injOn).mono subset_union_left,
    (hc _).mpr (by rwa [he]), extend_capture hi (fun n ↦ (hs n).2.1) ?_ ?_
      subset_union_left e hk⟩
  · intro n
    rw [preimage_sdiff, he]
  intro n z hz
  by_contra hn
  exact hz.2 (Or.inr ⟨mem_iUnion.mpr ⟨n, hz.1⟩, hn⟩)

/-- The two single-point tests are equivalent when the inverse image
under the injection detects convergence. -/
theorem selects_iff (hi : Injective f)
    (hc : ∀ S : Set X, Converges x S ↔ Converges y (f ⁻¹' S)) :
    Selects k x ↔ Selects k y :=
  ⟨fun h ↦ h.restrict hi fun T ↦ by rw [hc, preimage_image_eq _ hi],
    fun h ↦ h.extend hi hc⟩

end TopologyByExample.Alpha
