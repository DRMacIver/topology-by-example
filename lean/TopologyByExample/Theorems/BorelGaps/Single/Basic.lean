/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Basic
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable separation of a single ideal

For a Fréchet ideal on a countable set, the criterion in §6.2 of
Uzcátegui Aylwin's *Ideals on countable sets: a survey with questions*
is equivalent to countable separation from the orthogonal. The main
step takes a finite union of witnesses to cover almost all of a set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X Y : Type*} {I J : Set (Set X)} {L : Set (Set X)} {B : Set X}

/-- A countable list separates each ideal member from each positive set.
The chosen test misses the former and preserves positivity of the latter. -/
def SingleSeparated (I : Set (Set X)) : Prop :=
  ∃ L : Set (Set X), L.Countable ∧ ∀ A ∈ I, ∀ B ∉ I,
    ∃ W ∈ L, A ∩ W = ∅ ∧ B ∩ W ∉ I

/-- If each infinite subset meets one test infinitely often, finitely
many tests cover the given set up to finitely many points. -/
theorem finite_cover_of_infinite_hits (hl : L.Countable)
    (h : ∀ C ⊆ B, C.Infinite → ∃ W ∈ L, (C ∩ W).Infinite) :
    ∃ F ⊆ L, F.Finite ∧ (B \ ⋃₀ F).Finite := by
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hl
  let F (n : ℕ) := (e '' Iic n) ∩ L
  by_contra! hn
  have hi (n : ℕ) : (B \ ⋃₀ F n).Infinite :=
    hn (F n) inter_subset_right (((finite_Iic n).image e).inter_of_left _)
  obtain ⟨f, hf, hm⟩ := choose_distinct _ hi
  have hs : range f ⊆ B := range_subset_iff.mpr fun n ↦ (hm n).1
  obtain ⟨W, hw, ht⟩ := h _ hs (infinite_range_of_injective hf)
  obtain ⟨j, rfl⟩ := he hw
  apply ht
  refine ((finite_Iio j).image f).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hx⟩
  exact ⟨n, lt_of_not_ge fun hj ↦ (hm n).2
    ⟨e j, ⟨mem_image_of_mem _ (mem_Iic.mpr hj), hw⟩, hx⟩, rfl⟩

/-- Countable separation follows if tests meeting the first member only
finitely still detect each infinite subset of the second. -/
theorem CountablySeparated.of_infinite_hits (hl : L.Countable)
    (h : ∀ A ∈ I, ∀ B ∈ J, ∀ C ⊆ B, C.Infinite →
      ∃ W ∈ L, (A ∩ W).Finite ∧ (C ∩ W).Infinite) : CountablySeparated I J := by
  let u (F : Set (Set X)) := (⋃₀ F)ᶜ
  refine ⟨u '' {F | F.Finite ∧ F ⊆ L}, (countable_ofPred_finite_subset hl).image _,
    fun A ha B hb ↦ ?_⟩
  let M := {W ∈ L | (A ∩ W).Finite}
  have hm : M.Countable := hl.mono (sep_subset _ _)
  have hit : ∀ C ⊆ B, C.Infinite → ∃ W ∈ M, (C ∩ W).Infinite := by
    intro C hc hi
    obtain ⟨W, hw, he, ht⟩ := h A ha B hb C hc hi
    exact ⟨W, ⟨hw, he⟩, ht⟩
  obtain ⟨F, hs, hf, ht⟩ := finite_cover_of_infinite_hits hm hit
  refine ⟨u F, mem_image_of_mem u ⟨hf, hs.trans (sep_subset _ _)⟩, ?_, ht⟩
  have he : (⋃ W ∈ F, A ∩ W).Finite := hf.biUnion fun _ hw ↦ (hs hw).2
  apply he.subset
  rintro x ⟨hx, hx'⟩
  obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp (not_not.mp hx')
  exact mem_biUnion hw ⟨hx, hxw⟩

/-- Separation of one family containing all finite sets gives separation
from its orthogonal on an arbitrary ground set. -/
theorem SingleSeparated.separated (hs : SingleSeparated I)
    (hf : ∀ A : Set X, A.Finite → A ∈ I) : CountablySeparated I (orth I) := by
  obtain ⟨L, hl, hw⟩ := hs
  refine CountablySeparated.of_infinite_hits hl fun A ha B hb C hc hi ↦ ?_
  have hn : C ∉ I := fun h ↦ hi ((hb C h).subset (subset_inter hc Subset.rfl))
  obtain ⟨W, hm, he, ht⟩ := hw A ha C hn
  exact ⟨W, hm, he.symm ▸ finite_empty, fun h ↦ ht (hf _ h)⟩

/-- Complement an almost separator and remove its finite excess. -/
theorem CountablySeparated.single [Countable X] (hs : CountablySeparated I (orth I))
    (hi : Bipolar I) : SingleSeparated I := by
  obtain ⟨L, hl, hw⟩ := hs
  let trims (W : Set X) := (fun E ↦ Wᶜ \ E) '' {E : Set X | E.Finite}
  refine ⟨⋃ W ∈ L, trims W, hl.biUnion fun _ _ ↦ Countable.ofPred_finite.image _,
    fun A ha B hb ↦ ?_⟩
  have hn : B ∉ orth (orth I) := fun h ↦ hb (hi.subset h)
  unfold orth at hn
  simp only [mem_ofPred_eq, not_forall] at hn
  obtain ⟨C, hc, hbc⟩ := hn
  obtain ⟨W, hm, hf, hg⟩ := hw A ha C hc
  let T := Wᶜ \ (A \ W)
  refine ⟨T, mem_iUnion₂.mpr ⟨W, hm, A \ W, hf, rfl⟩, ?_, fun ht ↦ hbc ?_⟩
  · exact eq_empty_iff_forall_notMem.mpr fun _ h ↦ h.2.2 ⟨h.1, h.2.1⟩
  apply ((hg.union hf).union (hc _ ht)).subset
  rintro x ⟨hx, hx'⟩
  by_cases h : x ∈ W
  · exact Or.inl (Or.inl ⟨hx', h⟩)
  by_cases h' : x ∈ A \ W
  · exact Or.inl (Or.inr h')
  exact Or.inr ⟨hx', hx, h, h'⟩

/-- On a countable set, a Fréchet ideal is countably separated precisely
when it is countably separated from its orthogonal. -/
theorem Bipolar.single_iff_separated [Countable X] (hi : Bipolar I) :
    SingleSeparated I ↔ CountablySeparated I (orth I) :=
  ⟨fun h ↦ h.separated fun _ ↦ hi.finite_mem, fun h ↦ h.single hi⟩

/-- The single-ideal condition is the same on both sides of a Fréchet pair. -/
theorem Bipolar.single_iff_orth [Countable X] (hi : Bipolar I) :
    SingleSeparated I ↔ SingleSeparated (orth I) := by
  rw [hi.single_iff_separated, (bipolar_orth I).single_iff_separated,
    show orth (orth I) = I from hi]
  exact ⟨CountablySeparated.symm, CountablySeparated.symm⟩

/-- Reindex the tests by a bijection of ground sets. -/
theorem SingleSeparated.transport (hs : SingleSeparated I) (e : Y ≃ X) :
    SingleSeparated (transport e I) := by
  obtain ⟨L, hl, hw⟩ := hs
  refine ⟨Set.preimage e '' L, hl.image _, fun A ha B hb ↦ ?_⟩
  obtain ⟨W, hm, he, ht⟩ := hw _ ha _ hb
  refine ⟨_, mem_image_of_mem _ hm, ?_, ?_⟩
  · exact eq_empty_iff_forall_notMem.mpr fun _ h ↦
      eq_empty_iff_forall_notMem.mp he _ ⟨mem_image_of_mem _ h.1, h.2⟩
  change e '' (B ∩ e ⁻¹' W) ∉ I
  rwa [image_inter_preimage]

/-- Countable separation of the ideal is invariant under relabelling. -/
theorem single_iff_transport (e : Y ≃ X) :
    SingleSeparated I ↔ SingleSeparated (transport e I) := by
  refine ⟨fun h ↦ h.transport e, fun h ↦ ?_⟩
  have he : transport e.symm (transport e I) = I := by
    ext A
    change e '' (e.symm '' A) ∈ I ↔ _
    simp
  exact he ▸ h.transport e.symm

end TopologyByExample.Alpha.Transversal.Separation
