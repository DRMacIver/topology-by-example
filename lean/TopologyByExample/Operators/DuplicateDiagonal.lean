/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Small diagonals in Alexandroff duplicates

In a space of countable extent with a small diagonal, a continuous
map moving only isolated points moves countably many. Apply this to
the retraction to the inner copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The graph on the moved points must be countable, since every
accumulation point projects to a fixed point. -/
theorem SmallDiagonal.countable_moved (h : SmallDiagonal X)
    (he : ∀ S : Set X, ¬ S.Countable → ∃ p, AccPt p (𝓟 S))
    {f : X → X} (hf : Continuous f) (ho : ∀ x, f x ≠ x → IsOpen ({x} : Set X)) :
    {x | f x ≠ x}.Countable := by
  let g (x : X) := (x, f x)
  have hg : Continuous g := continuous_id.prodMk hf
  have hi : Function.Injective g := fun _ _ h ↦ congrArg Prod.fst h
  by_contra hu
  obtain ⟨T, ht, hc, hs⟩ := h (g '' {x | f x ≠ x})
    (fun hh ↦ hu (countable_of_injective_of_countable_image hi.injOn hh))
    (by rintro _ ⟨x, hx, rfl⟩; exact Ne.symm hx)
  have hn : ¬(g ⁻¹' T).Countable := by
    refine fun hp ↦ hc ((hp.image g).mono ?_)
    intro p hp
    obtain ⟨x, _, rfl⟩ := ht hp
    exact ⟨x, hp, rfl⟩
  obtain ⟨x, hx⟩ := he _ hn
  have hx' : g x ∈ closure T :=
    closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage hg)
      hx.clusterPt.mem_closure
  obtain ⟨y, ⟨hy, _⟩, hyx⟩ := accPt_iff_nhds.mp hx _
    ((ho x (Ne.symm (hs _ hx'))).mem_nhds rfl)
  exact hyx hy

namespace AlexandroffDuplicate

/-- Small diagonals pass to the inner copy. -/
theorem smallDiagonal_reflect (h : SmallDiagonal (AlexandroffDuplicate X)) :
    SmallDiagonal X :=
  h.of_injective continuous_inner innerEmbedding.injective

/-- Retraction onto the inner copy moves exactly the outer points. -/
theorem countable_of_smallDiagonal (h : SmallDiagonal (AlexandroffDuplicate X))
    (he : ∀ S : Set (AlexandroffDuplicate X), ¬ S.Countable → ∃ p, AccPt p (𝓟 S)) :
    Countable X := by
  have hc := h.countable_moved he (continuous_inner.comp continuous_fst) (by
    intro x hx
    induction x using induction with
    | inner y => exact (hx rfl).elim
    | outer y => exact isOpen_singleton_outer y)
  apply countable_univ_iff.mp
  refine (hc.image fst).mono ?_
  intro x _
  exact ⟨outer x, inner_ne_outer x x, rfl⟩

end AlexandroffDuplicate

end TopologyByExample
