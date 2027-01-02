/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.CompactFip
public import TopologyByExample.Forcing.Internal.Compacta.OmegaClosure
import TopologyByExample.Forcing.Internal.Hereditary
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable families of closed conditions in an ω-closed subset

Inside a compact space, an ω-closed subset realizes every finitely satisfiable
countable family of closed conditions. Choose witnesses for all finite
subfamilies and use compactness of the closure of just these countably many
points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {A : S.Part} {I : ZFSet.{u}}

/-- The countable finite-intersection property in an ω-closed subset. -/
theorem Space.Part.OmegaClosed.countable_fip (ha : A.OmegaClosed)
    (hc : Compact M S.carrier S.opens) (hI : I ∈ M) (hi : IsCountableIn M I)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M P)
    (ho : ∀ i ∈ I, ∀ x ∈ S.carrier, ¬ P i x →
      ∃ U ∈ S.opens, x ∈ U ∧ ∀ y ∈ U, ¬ P i y)
    (hf : ∀ F ∈ finSubsetsIn M I, ∃ x ∈ A.val, ∀ i ∈ F, P i x) :
    ∃ x ∈ A.val, ∀ i ∈ I, P i x := by
  have hF := finSubsetsIn_mem hI
  obtain ⟨g, hg, hg', he⟩ := exists_selector_of_definable
    (P := fun F y ↦ ∀ i ∈ F, P i y) hF A.mem (by zfdef [hd]) hf
  have hr := ran_subset_of_isFunc hg'
  let D : S.Part := ⟨ran g, ran_mem hg, fun _ h ↦ A.subset (hr h)⟩
  have hD : D.Countable := isCountableIn_ran hF (isCountableIn_finSubsetsIn hI hi) hg hg'
  have hs : D.closure ⊆ A := by
    intro x hx
    obtain ⟨hx, h⟩ := D.mem_closure_val.mp hx
    exact ha _ ((mem_powersetIn A.mem).mpr ⟨D.mem, hr⟩) hD x hx h
  have hcl : Compact M D.closure.subspace.carrier D.closure.subspace.opens :=
    hc.closed_subspace D.isClosed_closure
  obtain ⟨x, hx, h⟩ := hcl.fip hI hd (fun i hi x hx h ↦ by
    obtain ⟨U, hu, hxu, he⟩ := ho i hi x (D.closure.subset hx) h
    exact ⟨_, D.closure.trace_open hu, ZFSet.mem_inter.mpr ⟨hxu, hx⟩,
      fun _ h ↦ he _ (ZFSet.mem_inter.mp h).1⟩)
    (fun F hf ↦ ⟨_, D.subset_closure (apply_mem_ran_of_isFunc hg' hf), he F hf⟩)
  exact ⟨x, hs hx, h⟩

end TopologyByExample.Forcing.Internal
