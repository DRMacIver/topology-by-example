/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Character
public import TopologyByExample.Theorems.FilterWords.Layers
public import TopologyByExample.Theorems.DiscreteCoversPerfect
public import TopologyByExample.Theorems.EverySubsetGDelta

/-!
# A dichotomy for countable intersections on a filter tree

For a proper filter the tree falls into exactly one of two
cases. Either every nonempty Gδ contains a child cone and no
point is Gδ, or the tree is a countable union of closed discrete
sets and every subset is Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- A Gδ set through a given node contains an entire child cone
if the filter has the countable intersection property. -/
theorem cone_of_isGδ (h : CountablyCentred F) {A : Set (Tree F)}
    (ha : IsGδ A) {s : Tree F} (hs : s ∈ A) :
    ∃ a, cone (ext a s) ⊆ A := by
  obtain ⟨U,ho,rfl⟩ := ha.eq_iInter_nat
  obtain ⟨a,hh⟩ := h (fun n ↦ allowed s (U n))
    (fun n ↦ allowed_mem (ho n) (mem_iInter.mp hs n))
  exact ⟨a,subset_iInter hh⟩

/-- In particular every nonempty Gδ has interior. -/
theorem almost_p (h : CountablyCentred F) : AlmostPSpace (Tree F) := by
  rintro A ha ⟨s,hs⟩
  obtain ⟨a,hh⟩ := cone_of_isGδ h ha hs
  exact ⟨_,interior_maximal hh (isOpen_cone _) (self_mem_cone _)⟩

/-- No singleton is Gδ in this case. -/
theorem no_gdelta_point (h : CountablyCentred F) (s : Tree F) :
    ¬ IsGδ ({s} : Set (Tree F)) := by
  intro hg
  obtain ⟨a,hh⟩ := cone_of_isGδ h hg (mem_singleton s)
  have he := mem_singleton_iff.mp (hh (self_mem_cone _))
  exact Nat.succ_ne_self (List.length s) (congrArg (fun t : Tree F ↦ List.length t) he)

/-- Countable intersections detect the almost P-space property. -/
theorem almost_p_iff [F.NeBot] : AlmostPSpace (Tree F) ↔ CountablyCentred F := by
  refine ⟨fun hp ↦ ?_,almost_p⟩
  by_contra hn
  have := sigma_closed_discrete hn
  let s : Tree F := []
  obtain ⟨x,hx⟩ := hp _ (SigmaClosedDiscreteSpace.isGδ _) (singleton_nonempty s)
  obtain ⟨a,ha⟩ := child_in_open isOpen_interior hx
  have he : ext a x = x := Eq.trans (mem_singleton_iff.mp (interior_subset ha))
    (mem_singleton_iff.mp (interior_subset hx)).symm
  exact Nat.succ_ne_self (List.length x) (congrArg (fun t : Tree F ↦ List.length t) he)

/-- In the complementary case even arbitrary subsets are Gδ. -/
theorem every_subset_gdelta_iff :
    EverySubsetGDelta (Tree F) ↔ ¬ CountablyCentred F := by
  refine ⟨fun h hc ↦ no_gdelta_point hc ([] : List ι) (h _),fun hn ↦ ?_⟩
  have := sigma_closed_discrete hn
  exact SigmaClosedDiscreteSpace.isGδ

/-- For a free filter the same dichotomy characterises the Gδ-space property. -/
theorem gdelta_space_iff (h : OmitsPoints F) : GDeltaSpace (Tree F) ↔ ¬ CountablyCentred F := by
  have := t1 h
  exact ⟨fun _ hc ↦ no_gdelta_point hc ([] : List ι) (GDeltaSpace.points _),
    fun hn ↦ (every_subset_gdelta_iff.mpr hn).gDeltaSpace⟩

/-- The same dichotomy detects a closed discrete covering, without separation. -/
theorem sigma_closed_discrete_iff :
    SigmaClosedDiscreteSpace (Tree F) ↔ ¬ CountablyCentred F :=
  ⟨fun _ ↦ every_subset_gdelta_iff.mp SigmaClosedDiscreteSpace.isGδ,sigma_closed_discrete⟩

end TopologyByExample.FilterTree
