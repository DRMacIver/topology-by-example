/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableTightResolvability
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Disjoint dense sets from homogeneity and countable tightness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ThinCDH

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- Homogeneity transports one countable nonempty open set to a
countable neighbourhood of each point. -/
theorem homogeneous [HomogeneousSpace X] [CountablyTightSpace X]
    (hl : ¬ LocallyCountableSpace X) : OmegaResolvableSpace X := by
  refine OmegaResolvableSpace.of_uncountable_opens fun U ho hu hc ↦ hl ⟨fun y ↦ ?_⟩
  obtain ⟨x, hx⟩ := hu
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  exact ⟨e '' U, (e.isOpenMap U ho).mem_nhds ⟨x, hx, he⟩, hc.image _⟩

variable [hd : CountableDenseHomogeneousSpace X]

/-- A countable dense open subset in a limit point compact CDH space
has finite complement. -/
theorem finite_complement (hc : ∀ S : Set X, S.Infinite → ∃ x, AccPt x (𝓟 S))
    {U : Set X} (hu : IsOpen U) (h : U.Countable) (he : Dense U) : Uᶜ.Finite := by
  by_contra hin
  obtain ⟨x, hx⟩ := hc Uᶜ hin
  obtain ⟨e, he'⟩ := hd.out U (insert x U) h he (h.insert _) (he.mono (subset_insert _ _))
  have hopen : IsOpen (insert x U) := he' ▸ e.isOpenMap _ hu
  obtain ⟨y, ⟨hy, hy'⟩, hyx⟩ := accPt_iff_nhds.mp hx _ (hopen.mem_nhds (mem_insert _ _))
  exact hy' ((mem_insert_iff.mp hy).resolve_left hyx)

variable [Nontrivial X]

/-- A homeomorphism cannot take one point to two. -/
theorem many {D : Set X} (hh : Dense D) : ¬ D.Subsingleton := by
  intro h
  obtain ⟨x, hx⟩ := hh.nonempty
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨e, he⟩ := hd.out D (insert y D) h.countable hh (h.countable.insert _)
    (hh.mono (subset_insert _ _))
  have hi : (insert y D).Subsingleton := he ▸ h.image e
  exact hy (hi (mem_insert _ _) (mem_insert_of_mem _ hx))

/-- In a nontrivial hyperconnected CDH space, every nonempty open set
is uncountable as soon as the space is limit point compact. -/
theorem uncountable_open [PreirreducibleSpace X]
    (hc : ∀ S : Set X, S.Infinite → ∃ x, AccPt x (𝓟 S))
    (U : Set X) (hu : IsOpen U) (hne : U.Nonempty) : ¬ U.Countable := by
  intro h
  have hfin := finite_complement hc hu h (hu.dense hne)
  have hall : (Set.univ : Set X).Countable := union_compl_self U ▸ h.union hfin.countable
  obtain ⟨x, _⟩ := hne
  have hden : Dense ({x}ᶜ : Set X) := by
    refine dense_iff_inter_open.mpr ?_
    rintro V ho ⟨z, hz⟩
    by_contra he
    apply many (ho.dense ⟨z, hz⟩)
    exact subsingleton_singleton.anti (show V ⊆ ({x} : Set X) from fun y hy ↦
      by_contra fun hn ↦ he ⟨y, hy, hn⟩)
  obtain ⟨e, he⟩ := hd.out Set.univ _ hall dense_univ (hall.mono (subset_univ _)) hden
  have he' : x ∈ ({x}ᶜ : Set X) :=
    he ▸ show x ∈ e '' Set.univ from ⟨e.symm x, trivial, e.apply_symm_apply _⟩
  exact he' rfl

theorem resolvable [PreirreducibleSpace X] [CountablyTightSpace X]
    (hc : ∀ S : Set X, S.Infinite → ∃ x, AccPt x (𝓟 S)) : OmegaResolvableSpace X :=
  OmegaResolvableSpace.of_uncountable_opens (uncountable_open hc)

end

end TopologyByExample.ThinCDH
