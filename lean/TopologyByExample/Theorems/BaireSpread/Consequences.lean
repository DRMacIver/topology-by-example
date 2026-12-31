/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BaireSpread.Forcing
public import TopologyByExample.Theorems.ChoquetSpread.Separation

/-!
# π-weight and separability of Baire spaces of countable spread

Refinement of closures gives a π-base for semiregular or quasi-regular
spaces, and separability for countable unions of regular subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BaireSpread

universe u

variable {X : Type u} [TopologicalSpace X]


open TopologicalSpace

variable [BaireSpace X] [CountableSpread X]

/-- Semiregular Baire spaces of countable spread have countable π-weight under PFA. -/
theorem semiregular [SemiregularSpace X] (hp : SetTheory.PFAFor.{u}) : CountablePiWeight X := by
  obtain ⟨D, hd, ho, he⟩ := small (X := X) hp
  refine ⟨D, ⟨ho, ?_⟩, hd⟩
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hvu⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
  have hv' : interior (closure V) = V := hv
  obtain ⟨A, ha, hav⟩ := he V (SemiregularSpace.isTopologicalBasis.isOpen hv) ⟨x, hxv⟩
    (subset_univ V)
  exact ⟨A, ha, (interior_maximal hav (ho A ha).1).trans (hv'.symm ▸ hvu)⟩

/-- Quasi-regular Baire spaces of countable spread have countable π-weight under PFA. -/
theorem quasiRegular (hp : SetTheory.PFAFor.{u}) (h : QuasiRegularSpace X) :
    CountablePiWeight X := by
  obtain ⟨D, hd, ho, he⟩ := small (X := X) hp
  refine ⟨D, ⟨ho, ?_⟩, hd⟩
  intro U hu hn
  obtain ⟨V, hv, hvn, hcl⟩ := h U hu hn
  obtain ⟨A, ha, hav⟩ := he V hv hvn (subset_univ V)
  exact ⟨A, ha, hav.trans hcl⟩

/-- Countable-dimensional Baire spaces of countable spread are separable under PFA. -/
theorem separable [CountableDimensionalSpace X] (hp : SetTheory.PFAFor.{u}) :
    SeparableSpace X := by
  obtain ⟨A, ha, hz⟩ := CountableDimensionalSpace.out (X := X)
  exact ChoquetSpread.separable_of_regular_cover (small hp) A ha fun n ↦ by
    have := hz n
    infer_instance

end TopologyByExample.BaireSpread
