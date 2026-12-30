/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.PatternClosure
public import TopologyByExample.Theorems.FilterWords.Prefixes
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import Mathlib.Order.Filter.Cocardinal

/-!
# A countable subcover for compact targets in a filter tree

A countable family of sets of letters suffices if it refines
every filter member and its traces on each countable alphabet
extend to members by adding all letters outside that alphabet.
Close a countable alphabet under the exception sets attached to
finite patterns of such stars. Prefix closure keeps compact sets
compact while we truncate words at the first external letter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

open CoverGames hiding cocountable

/-- A countable family of traces that can always be extended by
the complement of a countable alphabet gives the k-Lindelöf property. -/
theorem k_lindelof_of_extensions (hc : cocountable ≤ F) (E : ℕ → Set ι)
    (h₁ : ∀ A ∈ F, ∃ n, E n ⊆ A)
    (h₂ : ∀ D : Set ι, D.Countable → ∀ n, E n ∪ Dᶜ ∈ F) :
    CountableSubcover .compact (Tree F) := by
  classical
  constructor
  intro U hu
  let Fits (p : Set (Tree F × ℕ)) (V : Set (Tree F)) :=
    ∀ q ∈ p, star q.1 (E q.2) ⊆ V
  have aux (p : Set (Tree F × ℕ)) : ∃ V ∈ U, (∃ W ∈ U, Fits p W) → Fits p V := by
    by_cases h : ∃ W ∈ U, Fits p W
    · obtain ⟨W,hw,hf⟩ := h
      exact ⟨W,hw,fun _ ↦ hf⟩
    obtain ⟨V,hv⟩ := hu.1
    exact ⟨V,hv,fun hh ↦ (h hh).elim⟩
  choose V hv hf using aux
  let bad (p : Set (Tree F × ℕ)) := ⋃ q ∈ p, ⋃ (_ : q.1 ∈ V p), (allowed q.1 (V p))ᶜ
  have hb (p) (hp : Set.Finite p) : (bad p).Countable := by
    refine hp.countable.biUnion fun q _ ↦ countable_iUnion fun hq ↦ ?_
    exact mem_cocountable.mp (hc (allowed_mem (hu.2.1 _ (hv p)) hq))
  obtain ⟨D,hd,hm⟩ := pattern_closure bad hb
  refine ⟨V '' patterns F D,image_subset_iff.mpr (fun _ _ ↦ hv _),
    (countable_patterns hd).image _,fun K hk ↦ ?_⟩
  obtain ⟨W,hw,hs⟩ := hu.2.2.2 _ (compact_prefixes (show IsCompact K from hk))
  have code (x : K) : ∃ q : Tree F × ℕ, q.1 ∈ words F D ∧ star q.1 (E q.2) ⊆ W ∧
      x.val ∈ star q.1 (E q.2 ∪ Dᶜ) := by
    obtain ⟨s,hs',hx⟩ := first_outside D x.val
    have hsw := hs ⟨_,x.property,star_subset_cone _ _ hx⟩
    obtain ⟨n,hn⟩ := h₁ _ (allowed_mem (hu.2.1 _ hw) hsw)
    refine ⟨(s,n),hs',star_subset hsw hn,?_⟩
    rcases hx with he | hm
    · exact Or.inl he
    obtain ⟨a,ha,h⟩ := mem_iUnion₂.mp hm
    exact Or.inr (mem_iUnion₂.mpr ⟨a,Or.inr ha,h⟩)
  choose q hq hw' hx using code
  obtain ⟨J,hJ⟩ := (show IsCompact K from hk).elim_finite_subcover
    (fun x ↦ star (q x).1 (E (q x).2 ∪ Dᶜ)) (fun _ ↦ isOpen_star _ (h₂ D hd _))
    (fun y hy ↦ mem_iUnion.mpr ⟨⟨y,hy⟩,hx _⟩)
  let p := q '' (J : Set K)
  have hp : p ∈ patterns F D := by
    refine ⟨J.finite_toSet.image _,?_⟩
    rintro _ ⟨x,-,rfl⟩
    exact ⟨hq x,mem_univ _⟩
  have fits : Fits p (V p) := by
    refine hf p ⟨W,hw,?_⟩
    rintro _ ⟨x,-,rfl⟩
    exact hw' x
  refine ⟨V p,mem_image_of_mem _ hp,fun y hy ↦ ?_⟩
  obtain ⟨x,hx,hy'⟩ := mem_iUnion₂.mp (hJ hy)
  have hq' : q x ∈ p := mem_image_of_mem q hx
  have hsub := fits (q x) hq'
  have he := hsub (centre _ _)
  refine star_subset he ?_ hy'
  rintro a (ha | ha)
  · exact fun _ hz ↦ hsub (Or.inr (mem_iUnion₂.mpr ⟨_,ha,hz⟩))
  exact by_contra fun hn ↦ ha (hm p hp
    (mem_iUnion₂.mpr ⟨q x,hq',mem_iUnion.mpr ⟨he,hn⟩⟩))

end TopologyByExample.FilterTree
