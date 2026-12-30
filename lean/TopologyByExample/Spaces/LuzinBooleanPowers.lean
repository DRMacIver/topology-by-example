/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanDecomposition
public import TopologyByExample.Theorems.LuzinBooleanTranslations
import Mathlib.Topology.Baire.LocallyCompactRegular
import all TopologyByExample.Theorems.DeltaRothberger

/-!
# Hereditary Rothberger selection in every finite power

Induct on the power. Countably many images of the preceding power suffice
for each ambient meagre remainder. Translation in the ambient group gives
selection on arbitrary subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open CoverGames

variable {r : OmegaOne → Cube} {m : ℕ}

/-- Sets covered by countably many images inherit hereditary selection. -/
theorem Covered.selects {X : Type} [TopologicalSpace X] {A : Set X}
    (h : Covered r m A) (hs : Selects (tuples r m)) : Selects A := by
  obtain ⟨F, hc, hf⟩ := h
  have : Countable F := hc.to_subtype
  apply (Selects.iUnion fun f : F ↦ hs.image f.val.continuous).mono
  intro x hx
  obtain ⟨f, hm, hy⟩ := hf x hx
  exact mem_iUnion.mpr ⟨⟨f, hm⟩, hy⟩

/-- Every finite power admits selection on every subspace. -/
theorem GoodSections.selects (hr : GoodSections r) (n : ℕ) : Selects (tuples r n) := by
  have := separable_cube
  induction n with
  | zero => exact Selects.of_countable (to_countable _)
  | succ n ih =>
    exact selects_of_nowhereDense fun _ hm ↦ (hr.covered hm.isMeagre).selects ih

/-- Subspaces of the subgroup have Rothberger finite powers. -/
theorem GoodSections.rothberger_powers (hr : GoodSections r)
    {Y : Type*} [TopologicalSpace Y] {e : Y → Cube} (he : IsEmbedding e)
    (hs : range e ⊆ (subgroup r : Set Cube)) (n : ℕ) :
    Wins .point .one .sequence (Fin n → Y) := by
  have hpi : IsEmbedding (fun y : Fin n → Y ↦ fun i ↦ e (y i)) :=
    IsEmbedding.piMap (fun _ : Fin n ↦ he)
  exact (hr.selects n).rothberger hpi
    (range_subset_iff.mpr fun y i ↦ hs (mem_range_self (y i)))

/-- The finite-power criterion for ω-Rothberger selection. -/
theorem omegaRothberger_of_powers {Y : Type*} [TopologicalSpace Y]
    (h : ∀ n : ℕ, Wins .point .one .sequence (Fin n → Y)) :
    Wins .omega .one .sequence Y :=
  SelectionPrinciples.omegaRothberger_of_finite_powers h

/-- Every subspace of the subgroup is ω-Rothberger. -/
theorem GoodSections.omegaRothberger (hr : GoodSections r)
    {Y : Type*} [TopologicalSpace Y] {e : Y → Cube} (he : IsEmbedding e)
    (hs : range e ⊆ (subgroup r : Set Cube)) : Wins .omega .one .sequence Y :=
  omegaRothberger_of_powers (hr.rothberger_powers he hs)

end TopologyByExample.LuzinBoolean
