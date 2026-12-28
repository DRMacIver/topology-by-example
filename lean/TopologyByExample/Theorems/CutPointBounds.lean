/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NestedSides
public import TopologyByExample.Theorems.CutPointCovers
public import TopologyByExample.Theorems.PSpaces

/-!
# Countable bounds on chains of closed sides

Any countable list of sides has a common smaller side under
star-compactness. A connected P-space with nested sides admits an
escaping sequence, ruling out both feeble compactness and star-compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologyByExample.StarCover

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace NestedSides

variable (s : NestedSides X)

/-- In a star-compact space every sequence of sides has a common
strictly smaller side. -/
theorem lower (h : StarCompact X) (A : ℕ → s.sides) :
    ∃ G ∈ s.sides, ∀ n, G ⊂ (A n).val := by
  obtain ⟨F, hf, hd, ha⟩ := s.descending A
  have hn : (⋂ n, F n).Nonempty := by
    by_contra! he
    exact CutPointSpace.not_starCompact_of_escaping F (fun n ↦ s.closed _ (hf n))
      (fun n ↦ s.inside _ (hf _) _ (hf _) (hd n)) he h
  obtain ⟨x, hx⟩ := hn
  obtain ⟨G, hg, hxg⟩ := s.misses x
  refine ⟨G, hg, fun n ↦ ?_⟩
  have hns : ¬ (A n).val ⊆ G := fun h ↦ hxg (h (ha n (mem_iInter.mp hx _)))
  exact ⟨(s.chain.total hg (A n).property).resolve_right hns, hns⟩

/-- A countable collection of upward hereditary conditions covering
all sides has one condition holding on every side. -/
theorem uniform (h : StarCompact X) (P : ℕ → Set X → Prop)
    (hm : ∀ n, Monotone (P n)) (hc : ∀ F ∈ s.sides, ∃ n, P n F) :
    ∃ n, ∀ F ∈ s.sides, P n F := by
  by_contra! hn
  choose A ha hp using hn
  obtain ⟨G, hg, hs⟩ := s.lower h fun n ↦ ⟨_, ha n⟩
  obtain ⟨n, hn⟩ := hc G hg
  exact hp n (hm n (hs n).1 hn)

end NestedSides

namespace CutPointSpace

variable [PSpace X]

/-- A P-space consisting of cut points has a countable sequence of
nested closed sets with empty intersection. -/
theorem escaping_of_pSpace [CutPointSpace X] :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ (interior (F n)).Nonempty) ∧
      (∀ n, F (n + 1) ⊆ interior (F n)) ∧ ⋂ n, F n = ∅ := by
  obtain ⟨s⟩ := nestedSides (X := X)
  obtain ⟨A, ha⟩ := s.inhabited
  obtain ⟨F, hf, hd, -⟩ := s.descending fun _ ↦ ⟨A, ha⟩
  have hi (n : ℕ) := s.inside _ (hf _) _ (hf _) (hd n)
  refine ⟨F, fun n ↦ s.closed _ (hf n), hi, ?_⟩
  have hc : IsClopen (⋂ n, F n) := by
    refine ⟨isClosed_iInter fun n ↦ (s.closed _ (hf n)).1, ?_⟩
    have he : (⋂ n, F n) = ⋂ n, interior (F n) := by
      refine Subset.antisymm (fun x hx ↦ mem_iInter.mpr fun n ↦ hi n (mem_iInter.mp hx _))
        (iInter_mono fun n ↦ interior_subset)
    rw [he]
    exact PSpace.isOpen_iInter _ fun _ ↦ isOpen_interior
  by_contra! hn
  have he := hc.eq_univ hn
  exact (hd 0).2 fun x _ ↦ mem_iInter.mp (he.symm.subset (mem_univ x)) 1

/-- A feebly compact P-space cannot consist of cut points. -/
theorem not_of_feeblyCompact_pSpace (h : FeeblyCompactSpace X) : ¬ CutPointSpace X := by
  intro hcut
  obtain ⟨F, ho, hs, he⟩ := escaping_of_pSpace (X := X)
  exact not_feeblyCompact_of_escaping F ho hs he h

/-- A star-compact P-space cannot consist of cut points. -/
theorem not_of_starCompact_pSpace (h : StarCompact X) : ¬ CutPointSpace X := by
  intro hcut
  obtain ⟨F, ho, hs, he⟩ := escaping_of_pSpace (X := X)
  exact not_starCompact_of_escaping F ho hs he h

end CutPointSpace

end TopologyByExample
