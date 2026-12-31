/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Select
public import TopologyByExample.Forcing.Poset.Basic

/-!
# Choosing refinements inside an elementary submodel

Given a sequence of conditions and an internally dense requirement, choose
a sequence of stronger conditions meeting it. Both the individual choices
and the graph of the sequence belong to the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel

/-- A sequence of conditions chosen inside the submodel. -/
def Chosen (N P : ZFSet.{u}) (f : ℕ → ZFSet.{u}) :=
  (∀ i, f i ∈ P) ∧ ∃ F ∈ N, ∀ i, ∀ p ∈ P, ZFSet.pair (zfNat i) p ∈ F ↔ p = f i

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {N θ r E : ZFSet.{u}} {C : ZFSet.{u} → Prop}

theorem select_below (h : ArithModel V θ N) (hp : Q.P ∈ N) (hl : Q.le ∈ N)
    (hr : r ∈ N) (hf : ZFSet.IsFunc ZFSet.omega Q.P r)
    (he : E ∈ N) (her : ∀ p ∈ Q.P, p ∈ E ↔ C p)
    (hd : ∀ a ∈ N, a ∈ Q.P → ∃ p ∈ N, Q.Le p a ∧ C p) :
    ∃ f, Chosen N Q.P f ∧ ∀ i, f i ∈ N ∧ Q.Le (f i) (apply r (zfNat i)) ∧ C (f i) := by
  have hm := h.model
  have hne := h.nonempty
  obtain ⟨g, hgn, f, h', hg⟩ := select_in_model hm h.omega hp zfNat
    (fun i ↦ ⟨zfNat_mem_omega i, h.nat i⟩)
    (R := fun i p ↦ p ∈ E ∧ ∃ a ∈ Q.P, ZFSet.pair i a ∈ r ∧ ZFSet.pair p a ∈ Q.le)
    (fun _ _ ↦ by bdef hne) (fun i ↦ by
      have hi := zfNat_mem_omega.{u} i
      have ha := apply_mem_codomain hf hi
      have ha' := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hi)
      obtain ⟨a, han, ha⟩ := hm.pick (hm.section_mem hp hr (h.nat i))
        ⟨_, ZFSet.mem_sep.mpr ⟨ha, ha'⟩⟩
      obtain ⟨ha, ha'⟩ := ZFSet.mem_sep.mp ha
      obtain ⟨p, -, hpa, hpr⟩ := hd a han ha
      exact ⟨p, hpa.mem_left, (her _ hpa.mem_left).mpr hpr, a, ha, ha', hpa⟩)
  refine ⟨_, ⟨fun i ↦ (h' i).1, g, hgn, hg⟩, fun i ↦ ?_⟩
  obtain ⟨hp', hn, hq, a, -, ha, h'⟩ := h' i
  exact ⟨hn, (apply_eq_of_mem (isFunction_of_isFunc hf) ha).symm ▸ h', (her _ hp').mp hq⟩

end TopologyByExample.Forcing.PartitionTight
