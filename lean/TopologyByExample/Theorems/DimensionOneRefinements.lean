/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapeExpand
public import TopologyByExample.Theorems.AlmostHereditarilyLindelof
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Metacompactness
import Mathlib.Tactic.FinCases

/-!
# Countable closed refinements in dimension at most one

Enlarge two disjoint closed sets together with a third point closure.
Countably many such tests furnish a closed refinement of a binary open
cover. A point-finite open cover reduces to countably many finite covers
of closed subspaces in the Lindelöf case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.DimensionOneRefinements

open Set TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem expand [R0Space X] (hd : CoveringDimLe X 1) {C D : Set X}
    (hc : IsClosed C) (he : IsClosed D) (hp : Disjoint C D) (x : ↥(C ∪ D)ᶜ) :
    ∃ A B W : Set X, IsOpen A ∧ IsOpen B ∧ IsOpen W ∧
      C ⊆ A ∧ D ⊆ B ∧ x.val ∈ W ∧ Disjoint (closure W) (A ∩ B) := by
  have hh : Disjoint (C ∪ D) (closure {x.val}) := by
    refine disjoint_left.mpr fun y hy hz ↦ ?_
    exact (specializes_iff_mem_closure.mpr hz).symm.mem_open
      (hc.union he).isOpen_compl x.property hy
  have ha : Disjoint C (closure {x.val}) := hh.mono_left subset_union_left
  have hb : Disjoint D (closure {x.val}) := hh.mono_left subset_union_right
  let F : Fin 3 → Set X := ![C, D, closure {x.val}]
  have hf : ∀ i, IsClosed (F i) := by
    intro i
    fin_cases i
    · exact hc
    · exact he
    · exact isClosed_closure
  have hpair : Pairwise fun i j ↦ Disjoint (F i) (F j) := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> first
      | exact (hij rfl).elim
      | exact hp
      | exact hp.symm
      | exact ha
      | exact ha.symm
      | exact hb
      | exact hb.symm
  obtain ⟨U, ho, hs, h⟩ := Escape.expand hd F hf hpair
  refine ⟨U 0, U 1, U 2, ho 0, ho 1, ho 2, hs 0, hs 1, hs 2 (subset_closure rfl),
    Disjoint.closure_left ?_ ((ho 0).inter (ho 1))⟩
  refine disjoint_left.mpr fun y hy hz ↦ h y fun i ↦ ?_
  fin_cases i
  · exact hz.1
  · exact hz.2
  · exact hy

/-- Closed pieces subordinate to a family, with no restriction on its cardinality. -/
private def Pieces (F : Set X) (U : Set (Set X)) : Prop :=
  ∃ S : Set (Set X), S.Countable ∧ F ⊆ ⋃₀ S ∧
    ∀ s ∈ S, IsClosed s ∧ ∃ u ∈ U, s ⊆ u

private theorem combine {ι : Type*} [Countable ι] {F : Set X} {U : Set (Set X)}
    (G : ι → Set X) (hcov : F ⊆ ⋃ i, G i) (hs : ∀ i, Pieces (G i) U) : Pieces F U := by
  unfold Pieces at hs
  choose S hc he hu using hs
  refine ⟨⋃ i, S i, countable_iUnion hc, fun x hx ↦ ?_, fun s h ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
    exact sUnion_mono (subset_iUnion S i) (he i hi)
  · obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact hu i s hi

private theorem binary [R0Space X] (hd : CoveringDimLe X 1) (ha : AlmostHereditarilyLindelof X)
    {F u v : Set X} (hf : IsClosed F) (hu : IsOpen u) (hv : IsOpen v) (hs : F ⊆ u ∪ v) :
    Pieces F {u, v} := by
  let C := F \ u
  let D := F \ v
  have hc : IsClosed C := hf.sdiff hu
  have he : IsClosed D := hf.sdiff hv
  have hp : Disjoint C D := disjoint_left.mpr fun _ hx hy ↦ (hs hx.1).elim hx.2 hy.2
  choose A B W ho ho' hw hA hB hm h using expand hd hc he hp
  obtain ⟨I, hi, hcov⟩ := ha.elim W hw
  let S := ((fun i ↦ F \ A i) '' I) ∪ ((fun i ↦ F \ B i) '' I)
  refine ⟨insert C (insert D S), (((hi.image _).union (hi.image _)).insert D).insert C,
    fun x hx ↦ mem_sUnion.mpr ?_, ?_⟩
  · by_cases hmem : x ∈ C ∪ D
    · exact hmem.elim (fun hh ↦ ⟨C, Or.inl rfl, hh⟩) fun hh ↦ ⟨D, Or.inr (Or.inl rfl), hh⟩
    obtain ⟨i, hii, hxi⟩ := mem_iUnion₂.mp (hcov
      (mem_iUnion.mpr ⟨⟨x, hmem⟩, hm ⟨x, hmem⟩⟩))
    by_cases hxa : x ∈ A i
    · exact ⟨F \ B i, Or.inr (Or.inr (Or.inr ⟨i, hii, rfl⟩)), hx,
        fun hxb ↦ disjoint_left.mp (h i) hxi ⟨hxa, hxb⟩⟩
    · exact ⟨F \ A i, Or.inr (Or.inr (Or.inl ⟨i, hii, rfl⟩)), hx, hxa⟩
  · rintro _ (rfl | rfl | ⟨i, -, rfl⟩ | ⟨i, -, rfl⟩)
    · exact ⟨hc, v, Or.inr rfl, fun _ hx ↦ (hs hx.1).resolve_left hx.2⟩
    · exact ⟨he, u, Or.inl rfl, fun _ hx ↦ (hs hx.1).resolve_right hx.2⟩
    · exact ⟨hf.sdiff (ho i), u, Or.inl rfl,
        fun _ hx ↦ by_contra fun hy ↦ hx.2 (hA i ⟨hx.1, hy⟩)⟩
    · exact ⟨hf.sdiff (ho' i), v, Or.inr rfl,
        fun _ hx ↦ by_contra fun hy ↦ hx.2 (hB i ⟨hx.1, hy⟩)⟩

private theorem finite [R0Space X] (hd : CoveringDimLe X 1) (ha : AlmostHereditarilyLindelof X)
    {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u) {V : Set (Set X)} (hv : V.Finite)
    (hs : V ⊆ U) {F : Set X} (hf : IsClosed F) (hcov : F ⊆ ⋃₀ V) : Pieces F U := by
  induction V, hv using Set.Finite.induction_on generalizing F with
  | empty =>
    exact ⟨∅, countable_empty, hcov, by simp⟩
  | @insert u V _ _ ih =>
    have hu := hs (mem_insert u V)
    have hsu : V ⊆ U := (subset_insert u V).trans hs
    rw [sUnion_insert] at hcov
    obtain ⟨S, hc, he, hm⟩ := binary hd ha hf (ho u hu)
      (isOpen_sUnion fun v h ↦ ho v (hsu h)) hcov
    have : Countable S := hc.to_subtype
    apply combine (fun i : S ↦ i.val)
    · rwa [← sUnion_eq_iUnion]
    intro i
    obtain ⟨hcl, _, h, hi⟩ := hm i.val i.property
    rcases h with rfl | rfl
    · exact ⟨{i.val}, countable_singleton _, by simp,
        forall_mem_singleton.mpr ⟨hcl, _, hu, hi⟩⟩
    exact ih hsu hcl hi

private theorem pointFinite [R0Space X] [LindelofSpace X] [CountablyMetacompactSpace X]
    (hd : CoveringDimLe X 1) (ha : AlmostHereditarilyLindelof X)
    {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) : Pieces univ U := by
  have : MetacompactSpace X := metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace
  obtain ⟨V, hv, he, hp, hr⟩ := MetacompactSpace.pointFinite_refinement U ho hc
  obtain ⟨W, hs, hw, hh⟩ := (isLindelof_univ (X := X)).elim_countable_subcover_image (c := id)
    hv (by simp only [id, ← sUnion_eq_biUnion, he, subset_univ])
  simp only [id, ← sUnion_eq_biUnion] at hh
  let I := {T | Set.Finite T ∧ T ⊆ W}
  let F (T : I) := (⋃₀ (W \ T.val))ᶜ
  have : Countable I := (countable_ofPred_finite_subset hw).to_subtype
  have hcov : univ ⊆ ⋃ T, F T := by
    intro x _
    have ht : {w ∈ W | x ∈ w}.Finite := by
      exact ((hp x).image Subtype.val).subset fun w h ↦ ⟨⟨w, hs h.1⟩, h.2, rfl⟩
    refine mem_iUnion.mpr ⟨⟨_, ht, fun _ h ↦ h.1⟩, fun hx ↦ ?_⟩
    obtain ⟨w, ⟨h, h'⟩, hxw⟩ := mem_sUnion.mp hx
    exact h' ⟨h, hxw⟩
  apply combine F hcov
  intro T
  have hcl : IsClosed (F T) :=
    (isOpen_sUnion (s := W \ T.val) fun _ h ↦ hv _ (hs h.1)).isClosed_compl
  have hT : F T ⊆ ⋃₀ T.val := by
    intro x hx
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hh (mem_univ x))
    exact mem_sUnion.mpr ⟨u, by_contra fun h ↦ hx (mem_sUnion.mpr ⟨u, ⟨hu, h⟩, hxu⟩), hxu⟩
  obtain ⟨S, hS, hg, hm⟩ := finite hd ha hv T.property.1 (T.property.2.trans hs) hcl hT
  refine ⟨S, hS, hg, fun s h ↦ ?_⟩
  obtain ⟨hcl', v, hvm, hsv⟩ := hm s h
  obtain ⟨u, hu, hvu⟩ := hr v hvm
  exact ⟨hcl', u, hu, hsv.trans hvu⟩

/-- A countable closed refinement gives a sequence of open refinements, each
point having order one in some member of the sequence. -/
theorem subparacompact [R0Space X] [LindelofSpace X] [CountablyMetacompactSpace X]
    [DimAtMostOneSpace X] (ha : AlmostHereditarilyLindelof X) : SubparacompactSpace X := by
  classical
  constructor
  intro U ho hc
  rcases isEmpty_or_nonempty X with h | hn
  · exact ⟨fun _ ↦ U, fun _ ↦ ⟨ho, hc, fun u hu ↦ ⟨u, hu, subset_rfl⟩⟩,
      fun y ↦ isEmptyElim y⟩
  obtain ⟨x⟩ := hn
  obtain ⟨S, hs, hh, he⟩ := pointFinite DimAtMostOneSpace.out ha ho hc
  obtain ⟨s, hm, -⟩ := mem_sUnion.mp (hh (mem_univ x))
  have : Nonempty S := ⟨⟨s, hm⟩⟩
  have : Countable S := hs.to_subtype
  obtain ⟨f, hf⟩ := exists_surjective_nat S
  choose u hu hsub using fun t : S ↦ (he t t.property).2
  let V (t : S) := insert (u t) ((fun v ↦ v \ t.val) '' U)
  refine ⟨fun n ↦ V (f n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ho _ (hu _)
    · exact (ho _ hv).sdiff (he _ (f n).property).1
  · refine eq_univ_of_forall fun y ↦ mem_sUnion.mpr ?_
    by_cases hy : y ∈ (f n).val
    · exact ⟨_, Or.inl rfl, hsub _ hy⟩
    obtain ⟨v, hv, hx⟩ := Refinements.member hc y
    exact ⟨_, Or.inr ⟨v, hv, rfl⟩, hx, hy⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ⟨_, hu _, subset_rfl⟩
    · exact ⟨v, hv, sdiff_subset⟩
  · intro y
    obtain ⟨t, ht, hy⟩ := mem_sUnion.mp (hh (mem_univ y))
    obtain ⟨n, hn⟩ := hf ⟨t, ht⟩
    have eq {v : Set X} (hm : v ∈ V (f n)) (hx : y ∈ v) : v = u (f n) := by
      rcases hm with e | ⟨w, -, rfl⟩
      · exact e
      · exact (hx.2 (by rw [hn]; exact hy)).elim
    exact ⟨n, fun _ ha _ hb ↦ (eq ha.1 ha.2).trans (eq hb.1 hb.2).symm⟩

end TopologyByExample.DimensionOneRefinements
