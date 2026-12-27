/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableCoarsening
public import TopologyByExample.Theorems.PSpaces
import Mathlib.Tactic.TypeStar

/-!
# Cocountable coarsenings of P-spaces

Countable intersections preserve the exceptional set condition.
If the original space is a crowded T₁ P-space, every open neighbourhood
of the chosen point becomes dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CocountableAt

variable {X : Type*} [TopologicalSpace X] {p : Nonempty X → X}

theorem preservesP [PSpace X] : PSpace (CocountableAt X p) where
  isOpen_of_isGδ _ hs := by
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    constructor
    · rw [preimage_iInter]
      exact PSpace.isOpen_iInter _ fun n ↦ (hu n).1
    intro h hp
    rw [preimage_iInter, compl_iInter]
    exact countable_iUnion fun n ↦ (hu n).2 h (mem_iInter.mp hp n)

omit [TopologicalSpace X] in
private theorem preimage_one (x : CocountableAt X p) :
    mk ⁻¹' ({x} : Set (CocountableAt X p)) = {x.val} := by
  ext y
  exact ⟨fun he ↦ congrArg val (show mk y = x from he),
    fun he ↦ by rw [show y = x.val from he]; exact mem_singleton _⟩

theorem t1_iff : T1Space (CocountableAt X p) ↔ T1Space X := by
  constructor
  · intro h
    constructor
    intro x
    have hc : IsClosed (mk ⁻¹' ({mk x} : Set (CocountableAt X p))) :=
      isClosed_singleton.preimage (includeX p).continuous
    rw [preimage_one] at hc
    exact hc
  intro h
  constructor
  intro x
  apply isOpen_compl_iff.mp
  constructor
  · rw [preimage_compl, preimage_one]
    exact isClosed_singleton.isOpen_compl
  intro _ _
  rw [preimage_compl, compl_compl, preimage_one]
  exact countable_singleton _

theorem reflects_isolated (h : HasIsolatedPoint (CocountableAt X p)) :
    HasIsolatedPoint X := by
  obtain ⟨x, ho⟩ := h
  exact ⟨x.val, (preimage_one x) ▸ ho.1⟩

/-- Every nonempty open set meets each open neighbourhood of the distinguished point. -/
theorem connected_of_pSpace [PSpace X] [T1Space X] (hn : ¬HasIsolatedPoint X) :
    PreconnectedSpace (CocountableAt X p) := by
  have aux (U V : Set (CocountableAt X p)) (hu : IsOpen U) (hv : IsOpen V)
      (hc : univ ⊆ U ∪ V) (hd : univ ∩ (U ∩ V) = ∅) (a : Nonempty X)
      (hp : mk (p a) ∈ U) : univ ⊆ U := by
    have hs : mk ⁻¹' V ⊆ (mk ⁻¹' U)ᶜ :=
      fun x hx h ↦ notMem_empty (mk x : CocountableAt X p) (hd ▸ ⟨mem_univ _, h, hx⟩)
    have hm := ((hu.2 a hp).mono hs)
    rintro ⟨x⟩ hx
    apply (hc hx).resolve_right
    intro h
    refine hn ⟨x, ?_⟩
    have hcl := PSpace.isClosed_of_countable (hm.mono (sdiff_subset (t := {x})))
    have he : ({x} : Set X) = mk ⁻¹' V \ (mk ⁻¹' V \ {x}) := by
      ext y
      simp only [mem_sdiff, mem_singleton_iff, mem_preimage]
      grind
    rw [he]
    exact hv.1.sdiff hcl
  refine ⟨isPreconnected_iff_subset_of_disjoint.mpr fun U V hu hv hc hd ↦ ?_⟩
  rcases isEmpty_or_nonempty X with he | a
  · exact .inl fun x ↦ isEmptyElim x.val
  rcases hc (mem_univ (mk (p a))) with hp | hp
  · exact .inl (aux U V hu hv hc hd a hp)
  exact .inr (aux V U hv hu (by rwa [union_comm]) (by rwa [inter_comm V U]) a hp)

end TopologyByExample.CocountableAt
