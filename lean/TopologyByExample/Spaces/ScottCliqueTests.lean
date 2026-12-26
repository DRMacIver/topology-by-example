/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottCliqueOrder
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Tests indexed by a finite word and a clique

The cliques with a fixed word form a dcpo under inclusion, with the finite
cliques as compact elements. The basic open sets prescribe the word and a
finite list of members. In the incidence construction each branch requires
a prefix of sufficient length and membership in the clique.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ScottClique

open ScottIncidence

/-- A test consists of a word and a clique in the graph of agreement of the two orders. -/
@[ext] structure Test where
  /-- The finite word. -/
  word : Word
  /-- The branches in the clique. -/
  members : Set Branch
  /-- Membership respects the two orders. -/
  clique : Clique members

namespace Test

/-- Prescribe the word and require that all branches of `F` occur. -/
def cone (w : Word) (F : Set Branch) : Set Test :=
  {x | x.word = w ∧ F ⊆ x.members}

instance : TopologicalSpace Test where
  IsOpen U := ∀ x ∈ U, ∃ F : Set Branch, F.Finite ∧ F ⊆ x.members ∧ cone x.word F ⊆ U
  isOpen_univ x _ := ⟨∅, finite_empty, empty_subset _, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨F, hf, hfx, hs⟩ := hu x hx.1
    obtain ⟨G, hg, hgx, ht⟩ := hv x hx.2
    exact ⟨F ∪ G, hf.union hg, union_subset hfx hgx, fun y hy ↦
      ⟨hs ⟨hy.1, subset_union_left.trans hy.2⟩, ht ⟨hy.1, subset_union_right.trans hy.2⟩⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hu, h⟩ := hx
    obtain ⟨F, hf, hfx, hs⟩ := hS U hu x h
    exact ⟨F, hf, hfx, hs.trans (subset_sUnion_of_mem hu)⟩

/-- A finite list of membership requirements defines an open cone. -/
theorem isOpen_cone (w : Word) {F : Set Branch} (h : F.Finite) : IsOpen (cone w F) :=
  fun _ hx ↦ ⟨F, h, hx.2, by rw [hx.1]⟩

/-- The specialisation order is inclusion within each word. -/
theorem spec_iff {x y : Test} : SpecLE x y ↔ y.word = x.word ∧ x.members ⊆ y.members := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    refine ⟨(h _ (isOpen_cone x.word finite_empty) ⟨rfl, empty_subset _⟩).1, fun i hi ↦ ?_⟩
    exact singleton_subset_iff.mp (h _ (isOpen_cone x.word (finite_singleton i))
      ⟨rfl, singleton_subset_iff.mpr hi⟩).2
  · rintro ⟨hw, hsub⟩ U ho hx
    obtain ⟨F, _, hf, hs⟩ := ho x hx
    exact hs ⟨hw, hf.trans hsub⟩

instance : T0Space Test := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  exact or_iff_not_imp_left.mpr fun h hy ↦ hne (Test.ext (spec_iff.mp hy).1
    (Subset.antisymm (spec_iff.mp (not_not.mp h)).2 (spec_iff.mp hy).2))

private theorem saturation_eq (x : Test) : saturation {x} = cone x.word x.members := by
  ext y
  rw [saturation_singleton_eq]
  exact spec_iff

instance : BSpace Test where
  exists_open_saturation U hU x hx := by
    obtain ⟨F, hf, hfx, hs⟩ := hU x hx
    let y : Test := ⟨x.word, F, x.clique.mono hfx⟩
    refine ⟨y, hs ⟨rfl, subset_rfl⟩, ?_⟩
    rw [saturation_eq]
    exact ⟨isOpen_cone _ hf, rfl, hfx⟩

private theorem finite_subset {D : Set Test} (hne : D.Nonempty) (hd : DirectedOn SpecLE D)
    {F : Set Branch} (h : F.Finite) (hf : F ⊆ ⋃ x ∈ D, x.members) :
    ∃ x ∈ D, F ⊆ x.members := by
  induction F, h using Set.Finite.induction_on with
  | empty =>
    obtain ⟨x, hx⟩ := hne
    exact ⟨x, hx, empty_subset _⟩
  | @insert i F _ _ ih =>
    obtain ⟨x, hx, hi⟩ := mem_iUnion₂.mp (hf (mem_insert _ _))
    obtain ⟨y, hy, hfy⟩ := ih ((subset_insert _ _).trans hf)
    obtain ⟨z, hz, hxz, hyz⟩ := hd _ hx _ hy
    exact ⟨z, hz, insert_subset ((spec_iff.mp hxz).2 hi) (hfy.trans (spec_iff.mp hyz).2)⟩

instance : DSpace Test where
  t0 := inferInstance
  exists_lub_and_mem_closure D hne hd := by
    obtain ⟨x, hx⟩ := hne
    have hw (y) (hy : y ∈ D) : y.word = x.word := by
      obtain ⟨z, _, hxz, hyz⟩ := hd _ hx _ hy
      exact (spec_iff.mp hyz).1.symm.trans (spec_iff.mp hxz).1
    let C := ⋃ y ∈ D, y.members
    have hc : Clique C := by
      intro i hi j hj hij
      have hs : {i, j} ⊆ C := insert_subset hi (singleton_subset_iff.mpr hj)
      obtain ⟨z, _, hz⟩ := finite_subset ⟨x, hx⟩ hd (toFinite {i, j}) hs
      exact z.clique _ (hz (by simp)) _ (hz (by simp)) hij
    let t : Test := ⟨x.word, C, hc⟩
    refine ⟨t, ⟨fun y hy ↦ spec_iff.mpr ⟨(hw _ hy).symm, subset_biUnion_of_mem hy⟩,
      fun z hz ↦ spec_iff.mpr ⟨(spec_iff.mp (hz x hx)).1, ?_⟩⟩, ?_⟩
    · exact iUnion₂_subset fun y hy ↦ (spec_iff.mp (hz y hy)).2
    · rw [mem_closure_iff]
      intro U ho ht
      obtain ⟨F, hf, hft, hu⟩ := ho t ht
      obtain ⟨y, hy, hfy⟩ := finite_subset ⟨x, hx⟩ hd hf hft
      exact ⟨y, hu ⟨hw y hy, hfy⟩, hy⟩

instance : PrespectralSpace Test := prespectralSpace_of_bSpace

instance : SoberSpace Test :=
  have : CSpace Test := cSpace_of_bSpace
  soberSpace_of_cSpace_of_dSpace

instance : ScottTopologySpace Test :=
  have : CSpace Test := cSpace_of_bSpace
  scottTopologySpace_of_cSpace_of_dSpace

/-- If the prescribed members form a clique, the cone has a least point.
Otherwise it is empty. -/
theorem compact_cone (w : Word) (F : Set Branch) : IsCompact (cone w F) := by
  by_cases h : Clique F
  · let x : Test := ⟨w, F, h⟩
    exact (saturation_eq x) ▸ isCompact_saturation_singleton x
  · have he : cone w F = ∅ := eq_empty_of_forall_notMem fun x hx ↦ h (x.clique.mono hx.2)
    rw [he]
    exact isCompact_empty

instance : QuasiSeparatedSpace Test := by
  let B (a : Word × {F : Set Branch // F.Finite}) := cone a.1 a.2.val
  have hb : IsTopologicalBasis (range B) := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · exact forall_mem_range.mpr fun a ↦ isOpen_cone _ a.2.property
    intro x U hx ho
    obtain ⟨F, hf, hfx, hs⟩ := ho x hx
    exact ⟨cone x.word F, ⟨⟨x.word, F, hf⟩, rfl⟩, ⟨rfl, hfx⟩, hs⟩
  apply QuasiSeparatedSpace.of_isTopologicalBasis hb
  rintro ⟨w, F, hf⟩ ⟨v, G, hg⟩
  by_cases he : w = v
  · subst v
    have h : cone w F ∩ cone w G = cone w (F ∪ G) := by
      ext t
      simp [cone, union_subset_iff, and_assoc, and_left_comm]
    exact h.symm ▸ compact_cone _ _
  · have h : cone w F ∩ cone v G = ∅ := eq_empty_of_forall_notMem fun t ht ↦
      he (ht.1.1.symm.trans ht.2.1)
    exact h.symm ▸ isCompact_empty

end Test

/-- The initial words of a branch of length at least `n`. -/
def words (i : Branch) (n : ℕ) : Set Word :=
  {w | n ≤ w.1 ∧ initial i w.1 = w}

/-- Above the level `n`, the relevant tests have a sufficiently long prefix
of the branch and contain the branch in their clique. -/
def pattern : Pattern Branch Test where
  tail i n := {x | x.word ∈ words i n ∧ i ∈ x.members}
  antitone i _ _ h _ hx := ⟨⟨h.trans hx.1.1, hx.1.2⟩, hx.2⟩
  isOpen i n x hx := by
    refine ⟨{i}, finite_singleton i, singleton_subset_iff.mpr hx.2, fun y hy ↦ ?_⟩
    exact ⟨hy.1 ▸ hx.1, singleton_subset_iff.mp hy.2⟩
  bounded t := ⟨t.word.1 + 1, fun _ h ↦ (Nat.lt_succ_self _).not_ge h.1.1⟩

/-- Distinct branches share only finitely many words. Each such word contributes
a cone specifying both branches. -/
theorem compact_tails (i j : Branch) (h : i ≠ j) (n m : ℕ) :
    IsCompact (pattern.tail i n ∩ pattern.tail j m) := by
  have hf : (words i n ∩ words j m).Finite :=
    (finite_shared h).subset fun w hw ↦ ⟨⟨_, hw.1.2⟩, ⟨_, hw.2.2⟩⟩
  have he : pattern.tail i n ∩ pattern.tail j m =
      ⋃ w ∈ words i n ∩ words j m, Test.cone w {i, j} := by
    ext t
    constructor
    · rintro ⟨⟨hi, hi'⟩, hj, hj'⟩
      exact mem_iUnion₂.mpr ⟨t.word, ⟨hi, hj⟩, rfl,
        insert_subset hi' (singleton_subset_iff.mpr hj')⟩
    · intro ht
      obtain ⟨w, hw, he, hsub⟩ := mem_iUnion₂.mp ht
      subst w
      exact ⟨⟨hw.1, hsub (by simp)⟩, hw.2, hsub (by simp)⟩
  rw [he]
  exact hf.isCompact_biUnion fun _ _ ↦ Test.compact_cone _ _

/-- Any compact open test set meets only finitely many word components. -/
theorem compact_tail_inter (i : Branch) (n : ℕ) (K : Set Test) (ho : IsOpen K) (hk : IsCompact K) :
    IsCompact (pattern.tail i n ∩ K) := by
  have hc : K ⊆ ⋃ w, Test.cone w ∅ :=
    fun x _ ↦ mem_iUnion.mpr ⟨x.word, rfl, empty_subset _⟩
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ (fun w ↦ Test.isOpen_cone w finite_empty) hc
  have he : pattern.tail i n ∩ K =
      ⋃ w ∈ (↑F : Set Word) ∩ words i n, Test.cone w {i} ∩ K := by
    ext t
    constructor
    · rintro ⟨⟨hw, hi⟩, ht⟩
      obtain ⟨w, h, he, _⟩ := mem_iUnion₂.mp (hF ht)
      subst w
      exact mem_iUnion₂.mpr ⟨t.word, ⟨h, hw⟩, ⟨rfl, singleton_subset_iff.mpr hi⟩, ht⟩
    · intro ht
      obtain ⟨w, hw, ⟨he, hi⟩, hk⟩ := mem_iUnion₂.mp ht
      subst w
      exact ⟨⟨hw.2, singleton_subset_iff.mp hi⟩, hk⟩
  rw [he]
  exact (F.finite_toSet.inter_of_left _).isCompact_biUnion fun w _ ↦
    QuasiSeparatedSpace.inter_isCompact _ _ (Test.isOpen_cone _ (finite_singleton i))
      (Test.compact_cone _ _) ho hk

/-- A test only occurs above members of its countable clique. -/
theorem countable_branches (x : Test) : {i | x ∈ pattern.tail i 0}.Countable :=
  x.clique.countable.mono fun _ h ↦ h.2

/-- Whatever levels are chosen, a single test occurs above infinitely many of them. -/
theorem infinite_overlap (f : Branch → ℕ) :
    ∃ t : Test, {i | t ∈ pattern.tail i (f i)}.Infinite := by
  obtain ⟨w, C, hc, hi, hw⟩ := common_word f
  refine ⟨⟨w, C, hc⟩, hi.mono fun i h ↦ ?_⟩
  change w ∈ words i (f i) ∧ i ∈ C
  rw [← hw i h]
  exact ⟨⟨le_rfl, rfl⟩, h⟩

end TopologyByExample.ScottClique
