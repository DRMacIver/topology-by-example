/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle009
import Mathlib.Tactic.TypeStar

/-!
# Large discrete sets in closures of countable sets

In a T₁ space such a discrete set is closed inside an open
part of the separable closure. Jones's lemma obstructs both
normality and countable paracompactness of that part.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open Cardinal

variable {X : Type*} [TopologicalSpace X] [T1Space X]

theorem separable_obstruction {A E : Set X} (ha : A.Countable) (hd : IsDiscrete E)
    (he : E ⊆ closure A) (hc : 𝔠 ≤ #E) :
    ∃ S ⊆ closure A, SeparableSpace S ∧ (¬ NormalSpace S) ∧ ¬ CountablyParacompactSpace S := by
  obtain ⟨U, Z, hu, hz, h⟩ := hd.isLocallyClosed
  let S := U ∩ closure A
  have hs : E ⊆ S := fun _ hx ↦ ⟨(h.subset hx).1, he hx⟩
  have hS : SeparableSpace S := by
    refine ⟨_, ha.preimage (Subtype.val_injective (p := (· ∈ S))), fun x ↦ ?_⟩
    apply closure_subtype.mpr
    refine mem_closure_iff.mpr fun V hv hx ↦ ?_
    obtain ⟨y, ⟨hy, hy'⟩, hm⟩ := mem_closure_iff.mp x.property.2 _
      (hv.inter hu) ⟨hx, x.property.1⟩
    exact ⟨y, hy, ⟨y, hy', subset_closure hm⟩, hm, rfl⟩
  let F := (Subtype.val : S → X) ⁻¹' E
  have hf : IsClosed F := by
    have e : F = Subtype.val ⁻¹' Z := by
      ext x
      exact ⟨fun hx ↦ (h.subset hx).2, fun hx ↦ h.symm.subset ⟨x.property.1, hx⟩⟩
    rw [e]
    exact hz.preimage continuous_subtypeVal
  have : DiscreteTopology F :=
    (hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective).to_subtype
  have hm : 𝔠 ≤ #F := by
    let f (x : E) : F := ⟨⟨x.val, hs x.property⟩, x.property⟩
    exact hc.trans (mk_le_of_injective (f := f) fun x y h ↦
      Subtype.ext (congrArg (fun t : F ↦ t.val.val) h))
  exact ⟨S, inter_subset_right, hS, hf.not_normal_of_continuum_le_mk hm,
    hf.not_countablyParacompactSpace_of_continuum_le_mk hm⟩

end TopologyByExample.BoundaryGerms
