/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinementSupports
import Mathlib.Tactic.TypeStar

/-!
# Baire spaces and cocountable refinements

A dense open set in the refinement contains an originally dense Gδ set.
Choose disjoint original supports and remove one exceptional point in
each support at every stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CocountableRefinement

variable {X : Type*} [TopologicalSpace X]

private theorem disjoint_supports {W : Set (CocountableRefinement X)} (ho : IsOpen W)
    (hd : Dense W) :
    ∃ D : Set (Set X), D.PairwiseDisjoint id ∧ Dense (⋃₀ D) ∧ ∀ U ∈ D, IsOpen U ∧
      ∃ f : ℕ → X, ∀ y ∈ U, y ∉ range f → ofOrig y ∈ W := by
  let G : Set (Set X) := {U | IsOpen U ∧ U.Nonempty ∧
    ∃ f : ℕ → X, ∀ y ∈ U, y ∉ range f → ofOrig y ∈ W}
  obtain ⟨D, hD⟩ := zorn_subset {D : Set (Set X) | D ⊆ G ∧ D.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1,
      (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun _ h ↦ (hc h).2⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
  refine ⟨D, hD.prop.2, dense_iff_inter_open.mpr ?_, fun _ h ↦
    ⟨(hD.prop.1 h).1, (hD.prop.1 h).2.2⟩⟩
  rintro V hv ⟨z, hz⟩
  obtain ⟨x, hx, hxW⟩ := hd.inter_open_nonempty _ (hv.preimage continuous_toOrig) ⟨ofOrig z, hz⟩
  obtain ⟨U, hu, C, hc, hm, hs⟩ := isOpen_iff.mp ho x hxW
  obtain ⟨f, hf⟩ := (hc.insert x.val).exists_eq_range (insert_nonempty _ _)
  have hi : U ∩ V ∈ G := ⟨hu.inter hv, ⟨x.val, hm.1, hx⟩, f, fun y hy hn ↦
    hs _ ⟨hy.1, fun hy' ↦ hn (hf ▸ mem_insert_of_mem _ hy')⟩⟩
  by_contra hn
  have hdis : ∀ d ∈ D, Disjoint (U ∩ V) d :=
    fun _ h ↦ disjoint_left.mpr fun y hy hy' ↦ hn ⟨y, hy.2, mem_sUnion.mpr ⟨_, h, hy'⟩⟩
  have hin : insert (U ∩ V) D ⊆ G ∧ (insert (U ∩ V) D).PairwiseDisjoint id :=
    ⟨insert_subset hi hD.prop.1, hD.prop.2.insert fun d h _ ↦ hdis d h⟩
  have he := hD.2 hin (subset_insert _ _) (mem_insert (U ∩ V) D)
  exact hi.2.1.ne_empty (disjoint_self.mp (hdis _ he))

variable [T1Space X] [BaireSpace X]

/-- A dense open set in the refinement contains an originally dense Gδ set. -/
theorem contains_dense_gdelta (h : ¬HasIsolatedPoint X) {W : Set (CocountableRefinement X)}
    (ho : IsOpen W) (hd : Dense W) :
    ∃ T : Set X, IsGδ T ∧ Dense T ∧ ∀ x ∈ T, ofOrig x ∈ W := by
  obtain ⟨D, hD, hd', he⟩ := disjoint_supports ho hd
  choose f hf using fun d : D ↦ (he _ d.property).2
  let A (n : ℕ) := ⋃ d : D, d.val ∩ ({f d n}ᶜ : Set X)
  have ha (n : ℕ) : IsOpen (A n) :=
    isOpen_iUnion fun d ↦ (he _ d.property).1.inter isClosed_singleton.isOpen_compl
  have hdA (n : ℕ) : Dense (A n) := by
    rw [dense_iff_inter_open]
    intro V hv hn
    obtain ⟨x, hx, hm⟩ := hd'.inter_open_nonempty _ hv hn
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hm
    let d : D := ⟨U, hu⟩
    have hfd := countable_dense_compl h (countable_singleton (f d n))
    obtain ⟨y, hy, hy'⟩ := hfd.inter_open_nonempty _ (hv.inter (he U hu).1) ⟨x, hx, hxu⟩
    exact ⟨y, hy.1, mem_iUnion.mpr ⟨d, hy.2, hy'⟩⟩
  refine ⟨_, IsGδ.iInter_of_isOpen ha, dense_iInter_of_isOpen ha hdA, fun x hx ↦ ?_⟩
  obtain ⟨d, hd, -⟩ := mem_iUnion.mp (mem_iInter.mp hx 0)
  apply hf d x hd
  rintro ⟨n, hn⟩
  obtain ⟨e, he, hn'⟩ := mem_iUnion.mp (mem_iInter.mp hx n)
  have heq : e = d := Subtype.ext (by
    by_contra hne
    exact disjoint_left.mp (hD e.property d.property hne) he hd)
  subst e
  exact hn' hn.symm

/-- The cocountable refinement of a crowded Baire T₁ space is Baire. -/
theorem baireSpace (h : ¬HasIsolatedPoint X) : BaireSpace (CocountableRefinement X) := by
  constructor
  intro W ho hd
  choose T ht hd' hs using fun n ↦ contains_dense_gdelta h (ho n) (hd n)
  rw [dense_iff_inter_open]
  rintro V hv ⟨x, hx⟩
  obtain ⟨U, hu, C, hc, hm, he⟩ := isOpen_iff.mp hv x hx
  have hc' : IsGδ Cᶜ := by
    have heq : Cᶜ = ⋂ y ∈ C, ({y}ᶜ : Set X) := by
      ext y
      simp only [mem_compl_iff, mem_iInter, mem_singleton_iff]
      exact ⟨fun hy _ hx he ↦ hy (he.symm ▸ hx), fun hn hy ↦ hn y hy rfl⟩
    rw [heq]
    exact IsGδ.biInter_of_isOpen hc (fun _ _ ↦ isClosed_singleton.isOpen_compl)
  have hi := Dense.inter_of_Gδ (IsGδ.iInter ht) hc' (dense_iInter_of_Gδ ht hd')
    (countable_dense_compl h hc)
  obtain ⟨y, hy, ht', hy'⟩ := hi.inter_open_nonempty _ hu ⟨_, hm.1⟩
  exact ⟨ofOrig y, he _ ⟨hy, hy'⟩, mem_iInter.mpr fun n ↦ hs n y (mem_iInter.mp ht' n)⟩

end CocountableRefinement

end TopologyByExample
