/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianModel
import TopologyByExample.Theorems.ArtinianModelShrink
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.TypeStar

/-!
# A finite retract for compact tests on an Artinian space

The least directed neighbourhood in a suitable finite family gives a
continuous map to the poset of labels. A section is constructed inductively.
On each compact Hausdorff test domain one can enlarge the section and
shrink the inverse images of the labelled opens to exhibit a homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ArtinianSpace

universe u v

variable {X : Type u} [TopologicalSpace X] [AlexandrovDiscrete X]

/-- Every compact subset of a nonempty ultraconnected Alexandrov subspace
has a common specialisation within that subspace. -/
theorem compact_bound {U C : Set X} (hn : U.Nonempty) [UltraconnectedSpace U]
    (hc : IsCompact C) (h : C ⊆ U) : ∃ y ∈ U, ∀ x ∈ C, x ⤳ y := by
  have : Nonempty U := hn.to_subtype
  let B (x : U) := nhdsKer ({x.val} : Set X)
  have hd : Directed (· ⊆ ·) B := by
    intro x y
    obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes x y
    exact ⟨z, specializes_iff_nhdsKer_subset.mp ((subtype_specializes_iff _ _).mp hx),
      specializes_iff_nhdsKer_subset.mp ((subtype_specializes_iff _ _).mp hy)⟩
  obtain ⟨y, hy⟩ := hc.elim_directed_cover B (fun _ ↦ isOpen_nhdsKer)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, h hx⟩, mem_nhdsKer_singleton.mpr specializes_rfl⟩) hd
  exact ⟨y.val, y.property, fun _ hx ↦ mem_nhdsKer_singleton.mp (hy hx)⟩

variable {P : Type u} [PartialOrder P] [Finite P] {U : P → Set X} {p : X → P}

omit [AlexandrovDiscrete X] [Finite P] in
private theorem label_mono (ho : ∀ i, IsOpen (U i)) (hp : ∀ x i, x ∈ U i ↔ p x ≤ i)
    {x y : X} (h : x ⤳ y) : p x ≤ p y :=
  (hp _ _).mp (h.mem_open (ho _) ((hp _ _).mpr le_rfl))

private theorem section_above (ho : ∀ i, IsOpen (U i)) (hu : ∀ i, UltraconnectedSpace (U i))
    (hp : ∀ x i, x ∈ U i ↔ p x ≤ i) {s : P → X} (hs : ∀ i, p (s i) = i) {C : P → Set X}
    (hc : ∀ i, IsCompact (C i)) (hsub : ∀ i, C i ⊆ U i) :
    ∃ t : P → X, (∀ i, p (t i) = i) ∧ (∀ i j, i ≤ j → t i ⤳ t j) ∧
      (∀ i, s i ⤳ t i) ∧ ∀ i, ∀ x ∈ C i, x ⤳ t i := by
  classical
  have aux (A : Set P) : ∃ t : P → X, ∀ i ∈ A,
      p (t i) = i ∧ (∀ j ∈ A, j ≤ i → t j ⤳ t i) ∧ s i ⤳ t i ∧
        ∀ x ∈ C i, x ⤳ t i := by
    induction A using WellFoundedLT.induction with
    | ind A ih =>
      rcases A.eq_empty_or_nonempty with rfl | hn
      · exact ⟨s, fun _ h ↦ h.elim⟩
      obtain ⟨a, ha, hmax⟩ := (toFinite A).exists_maximal hn
      let D := A \ {a}
      have hlt : D < A := lt_of_le_not_ge sdiff_subset fun h ↦ (h ha).2 rfl
      obtain ⟨t, ht⟩ := ih D hlt
      have hsa := (hp _ a).mpr (hs a).le
      have : UltraconnectedSpace (U a) := hu a
      obtain ⟨y, hy, hb⟩ := compact_bound ⟨s a, hsa⟩
        (((hc a).union isCompact_singleton).union
          ((toFinite (D ∩ Iic a)).image t).isCompact)
        (union_subset (union_subset (hsub a) (singleton_subset_iff.mpr hsa)) (by
          rintro _ ⟨i, hi, rfl⟩
          exact (hp _ a).mpr ((ht i hi.1).1.le.trans hi.2)))
      have hsy : s a ⤳ y := hb _ (Or.inl (Or.inr rfl))
      let r (i : P) := if i = a then y else t i
      refine ⟨r, fun i hi ↦ ?_⟩
      by_cases he : i = a
      · subst i
        rw [show r a = y by simp [r]]
        refine ⟨le_antisymm ((hp _ _).mp hy)
          ((hs _).ge.trans (label_mono ho hp hsy)), fun j hj hja ↦ ?_, hsy,
          fun x hx ↦ hb x (Or.inl (Or.inl hx))⟩
        by_cases h : j = a
        · subst j
          simpa [r] using (specializes_rfl : y ⤳ y)
        rw [show r j = t j by simp [r, h]]
        exact hb _ (Or.inr ⟨j, ⟨⟨hj, h⟩, hja⟩, rfl⟩)
      rw [show r i = t i by simp [r, he]]
      obtain ⟨hi', hm, hs', hc'⟩ := ht i ⟨hi, he⟩
      refine ⟨hi', fun j hj hji ↦ ?_, hs', hc'⟩
      have h : j ≠ a := fun hj' ↦ he (le_antisymm (hmax hi (hj' ▸ hji)) (hj' ▸ hji))
      rw [show r j = t j by simp [r, h]]
      exact hm j ⟨hj, h⟩ hji
  obtain ⟨t, ht⟩ := aux univ
  exact ⟨t, fun i ↦ (ht i trivial).1, fun i j ↦ (ht j trivial).2.1 i trivial,
    fun i ↦ (ht i trivial).2.2.1, fun i ↦ (ht i trivial).2.2.2⟩

private theorem compare (ho : ∀ i, IsOpen (U i)) (hu : ∀ i, UltraconnectedSpace (U i))
    (hp : ∀ x i, x ∈ U i ↔ p x ≤ i) {s : P → X} (hs : ∀ i, p (s i) = i)
    (hm : ∀ i j, i ≤ j → s i ⤳ s j) {R : C(X, X)} (hr : ∀ x, R x = s (p x))
    {K : Type v} [TopologicalSpace K] [CompactSpace K] [T2Space K] (f : C(K, X)) :
    f.Homotopic (R.comp f) := by
  have hf (i : P) : IsOpen {z | p (f z) ≤ i} := by
    rw [show {z | p (f z) ≤ i} = f ⁻¹' U i by ext z; exact (hp (f z) i).symm]
    exact (ho _).preimage f.continuous
  obtain ⟨O, h, hO, hh⟩ := FinitePoset.shrink_lower (g := fun z ↦ p (f z)) hf
  have hc (i : P) : IsCompact (f '' closure (O i)) :=
    isClosed_closure.isCompact.image f.continuous
  have hsub (i : P) : f '' closure (O i) ⊆ U i := by
    rintro _ ⟨z, hz, rfl⟩
    exact (hp _ _).mpr ((hO i).2 hz)
  obtain ⟨t, -, ht, hst, hb⟩ := section_above ho hu hp hs hc hsub
  have hcont : Continuous (fun z ↦ t (h z)) := by
    refine continuous_def.mpr fun V hv ↦ isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
    exact ⟨O (h z), fun w hw ↦ (ht _ _ ((hh w).2 _ hw)).mem_open hv hz,
      (hO _).1, (hh z).1⟩
  let g : C(K, X) := ⟨fun z ↦ t (h z), hcont⟩
  have hfg : f.Homotopic g := SpecializationContractions.homotopic_of_specializes
    fun z ↦ hb (h z) _ ⟨z, subset_closure (hh z).1, rfl⟩
  refine hfg.trans (SpecializationContractions.homotopic_of_specializes ?_).symm
  intro z
  rw [ContinuousMap.comp_apply, hr]
  exact (hm _ _ ((hO (h z)).2 (subset_closure (hh z).1))).trans (hst _)

omit [AlexandrovDiscrete X] in
/-- Every Artinian space has a finite T₀ retract which detects homotopy classes
of maps from compact Hausdorff spaces. -/
theorem finite_test_retract [ArtinianSpace X] :
    ∃ S : Set X, S.Finite ∧ T0Space S ∧ ∃ r : C(X, S), (∀ y : S, r y.val = y) ∧
      (∀ y : S, UltraconnectedSpace (r ⁻¹' nhdsKer {y})) ∧
      ∀ {K : Type v} [TopologicalSpace K] [CompactSpace K] [T2Space K] (f : C(K, X)),
        f.Homotopic ((ContinuousMap.subtypeVal S).comp (r.comp f)) := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨F, hf, -, h, he⟩ := enlarge_directed_family (finite_empty (α := Set X))
    (fun _ h ↦ h.elim)
  have : Finite F := hf
  let U (i : F) := i.val
  have ho (i : F) : IsOpen (U i) := (h _ i.property).1
  have hu (i : F) : UltraconnectedSpace (U i) := (h _ i.property).2.2
  have hp (x : X) : ∃ i : F, ∀ j : F, x ∈ U j ↔ i ≤ j := by
    obtain ⟨V, hv, hx, hl⟩ := he x
    exact ⟨⟨V, hv⟩, fun j ↦ ⟨hl _ j.property, fun hij ↦ hij hx⟩⟩
  choose p hp using hp
  have hex (i : F) : ∃ x : X, p x = i := by
    have := hu i
    obtain ⟨x, hx, hx'⟩ := test_point (U := U i) (h _ i.property).2.1 hf
      (fun _ hv ↦ (h _ hv).1)
    exact ⟨x, le_antisymm ((hp _ _).mp hx) (hx' _ (p x).property ((hp _ _).mpr le_rfl))⟩
  choose a ha using hex
  obtain ⟨s, hs, hm, -, -⟩ := section_above ho hu hp ha (C := fun _ ↦ ∅)
    (fun _ ↦ isCompact_empty) (fun _ ↦ empty_subset _)
  let S := range s
  have hc : Continuous (fun x ↦ s (p x)) :=
    continuous_def.mpr fun _ hv ↦ isOpen_iff_forall_specializes.mpr fun _ _ hxy hy ↦
      (hm _ _ (label_mono ho hp hxy)).mem_open hv hy
  let r : C(X, S) := ⟨fun x ↦ ⟨s (p x), mem_range_self _⟩, hc.subtype_mk _⟩
  have hfix (y : S) : r y.val = y := by
    obtain ⟨_, i, rfl⟩ := y
    exact Subtype.ext (congrArg s (hs i))
  have hsep : T0Space S := by
    refine (t0Space_iff_inseparable S).mpr fun x y hxy ↦ ?_
    have heq : p x.val = p y.val := le_antisymm
      (label_mono ho hp ((subtype_specializes_iff _ _).mp hxy.specializes))
      (label_mono ho hp ((subtype_specializes_iff _ _).mp hxy.specializes'))
    exact (hfix x).symm.trans ((Subtype.ext (congrArg s heq)).trans (hfix y))
  refine ⟨S, finite_range _, hsep, r, hfix, ?_, ?_⟩
  · intro y
    obtain ⟨_, i, rfl⟩ := y
    have heq : r ⁻¹' nhdsKer {(⟨s i, mem_range_self i⟩ : S)} = U i := by
      ext x
      rw [mem_preimage, mem_nhdsKer_singleton, subtype_specializes_iff, hp]
      change s (p x) ⤳ s i ↔ p x ≤ i
      exact ⟨fun hxy ↦ (hs _).ge.trans ((label_mono ho hp hxy).trans (hs _).le),
        hm _ _⟩
    rw [heq]
    exact hu i
  intro K _ _ _ f
  exact compare ho hu hp hs hm (R := (ContinuousMap.subtypeVal S).comp r) (fun _ ↦ rfl) f

end TopologyByExample.ArtinianSpace
