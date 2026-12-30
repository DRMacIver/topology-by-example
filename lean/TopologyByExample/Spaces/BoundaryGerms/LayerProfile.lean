/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Accumulation
public import TopologyByExample.Theorems.SubmetrizableMaps
public import TopologyByExample.Theorems.LocalProperties

/-!
# A locally countable space of countable extent on the Cantor set

Continuum many isolated points force uncountable cellularity.
Every point still has a countable compact open neighbourhood,
and the ordinary Cantor topology witnesses submetrizability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Assignment

variable (D : Assignment)

open Cardinal

theorem locally_countable : LocallyCountableSpace D.Layer := by
  constructor
  intro x
  obtain ⟨U, hx, ho, -, hc⟩ := D.small_patch x
  exact ⟨U, ho.mem_nhds hx, hc⟩

theorem locally_compact : LocallyCompactSpace D.Layer := by
  have : WeaklyLocallyCompactSpace D.Layer := by
    constructor
    intro x
    obtain ⟨U, hx, ho, hc, -⟩ := D.small_patch x
    exact ⟨U, hc, ho.mem_nhds hx⟩
  infer_instance

theorem submetrizable : SubmetrizableSpace D.Layer :=
  SubmetrizableSpace.of_injection D.continuous_forget D.forget_bijective.1

theorem compression : ∃ f : D.Layer → Bits, Continuous f ∧ Bijective f :=
  ⟨_, D.continuous_forget, D.forget_bijective⟩

theorem many_isolated :
    ∃ f : Bits → D.Layer, Injective f ∧ ∀ x, IsOpen ({f x} : Set D.Layer) :=
  ⟨D.put ∘ D.spare, D.put_injective.comp D.different, D.isolated⟩

theorem not_ccc :
    ¬ ∀ S : Set (Set D.Layer), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  obtain ⟨f, hf, ho⟩ := D.many_isolated
  let U (x : Bits) : Set D.Layer := {f x}
  have hi : Injective U := fun _ _ he ↦ hf (singleton_injective he)
  have hd : (range U).PairwiseDisjoint id := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hn
    exact disjoint_singleton.mpr fun he ↦ hn (congrArg U (hf he))
  have hc := (h _ (forall_mem_range.mpr fun x ↦ ⟨ho x, singleton_nonempty _⟩) hd).to_subtype
  exact aleph0_lt_continuum.not_ge
    (size.symm.le.trans ((mk_range_eq U hi).symm.le.trans mk_le_aleph0))

end Assignment

end TopologyByExample.BoundaryGerms
