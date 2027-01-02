/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Cube

/-!
# Coordinatewise convergence in a binary cube

A sequence is a graph of the model. For each coordinate the column
of that graph is definable. Finite-set induction combines the tail
bounds on a basic neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology.Cube

variable (M : MembershipModel.{u})

/-- The value at n has a one in coordinate i. -/
def Bit (f n i : M.Domain) : Prop := ∃ y, M.Edge f n y ∧ i ∈ y

derive_membership Bit

/-- Eventual agreement at one coordinate at a time. -/
def Coordinatewise (w I f A y : M.Domain) : Prop :=
  ∀ i ∈ I, OnTail M w A fun n => Bit M f n i ↔ i ∈ y

derive_membership Coordinatewise unfolding OnTail

/-- Each column eventually has a constant bit along A. -/
def Stable (w I f A : M.Domain) : Prop :=
  ∀ i ∈ I, (OnTail M w A fun n => Bit M f n i) ∨ OnTail M w A fun n => ¬ Bit M f n i

derive_membership Stable unfolding OnTail

variable {M} {w I f A y i X n z : M.Domain}

theorem Coordinatewise.stable (h : Coordinatewise M w I f A y) : Stable M w I f A := by
  intro i hi
  by_cases hy : i ∈ y
  · exact .inl ((h i hi).weaken fun _ _ e => e.mpr hy)
  · exact .inr ((h i hi).weaken fun _ _ e he => hy (e.mp he))

variable [M.Has .extensionality] [M.Has .pairing]

theorem bit_iff (h : M.Maps w X f) (hz : M.Edge f n z) : Bit M f n i ↔ i ∈ z := by
  constructor
  · rintro ⟨t, ht, hi⟩
    exact h.unique ht hz ▸ hi
  · exact fun hi => ⟨z, hz, hi⟩

variable [M.Has .separation]

/-- The coordinates eventually set to one along A. -/
def limit (w I f A : M.Domain) : M.Domain :=
  M.cut I (fun i => OnTail M w A fun n => Bit M f n i) (by set_definable unfolding OnTail)

omit [M.Has .extensionality] [M.Has .pairing] in
theorem mem_limit : i ∈ limit w I f A ↔ i ∈ I ∧ OnTail M w A (fun n => Bit M f n i) :=
  mem_cut

omit [M.Has .pairing] in
theorem Stable.coordinatewise (h : Stable M w I f A) (hw : M.Naturals w)
    (ha : A ⊆ w) (hc : Cofinal M w A) : Coordinatewise M w I f A (limit w I f A) := by
  intro i hi
  rcases h i hi with p | p
  · exact p.weaken fun _ _ t => ⟨fun _ => mem_limit.mpr ⟨hi, p⟩, fun _ => t⟩
  · have hn : i ∉ limit w I f A := by
      intro he
      obtain ⟨_, _, no, yes⟩ := (p.and (mem_limit.mp he).2 hw ha).exists hc
      exact no yes
    exact p.weaken fun _ _ t => ⟨fun e => (t e).elim, fun e => (hn e).elim⟩

variable [M.Has .union] [M.Has .powerset]

theorem along_iff (hw : M.Naturals w) (hf : M.Maps w (M.power I) f)
    (ha : A ⊆ w) (hy : y ∈ M.power I) :
    Along M w (opens w I) f A y ↔ Coordinatewise M w I f A y := by
  constructor
  · intro h i hi
    have hs : FinitePart M w I (M.single i) :=
      ⟨fun t ht => ((mem_single i t).mp ht).symm ▸ hi, Finite.single hw _⟩
    obtain ⟨k, hk, hU⟩ := h _ (cylinder_open hs y) (self_mem_cylinder _ hy)
    refine ⟨k, hk, fun n hn hkn => ?_⟩
    obtain ⟨z, hz, he⟩ := hU n hn hkn
    exact (bit_iff hf he).trans ((mem_cylinder.mp hz).2 i ((mem_single _ _).mpr rfl))
  · intro h U hu hyu
    obtain ⟨F, ⟨sF, fF⟩, eF⟩ := (mem_opens.mp hu).2 _ hyu
    have e := fF.onTail hw ha (R := fun i n => Bit M f n i ↔ i ∈ y)
      (fun i hi => h i (sF i hi))
    refine e.weaken ?_
    intro n hn hp
    obtain ⟨z, hz, he⟩ := hf.total (ha _ hn)
    exact ⟨z, eF _ hz (fun i hi => (bit_iff hf he).symm.trans (hp i hi)), he⟩

theorem seqCompact_iff_stable (hw : M.Naturals w) (I : M.Domain) :
    SeqCompact M w (M.power I) (opens w I) ↔
      ∀ f, M.Maps w (M.power I) f → ∃ A, A ⊆ w ∧ Cofinal M w A ∧ Stable M w I f A := by
  constructor
  · intro h f hf
    obtain ⟨A, ha, hc, y, hy, hconv⟩ := h f hf
    exact ⟨A, ha, hc, ((along_iff hw hf ha hy).mp hconv).stable⟩
  · intro h f hf
    obtain ⟨A, ha, hc, hs⟩ := h f hf
    have hy : limit w I f A ∈ M.power I := mem_power.mpr fun _ hi => (mem_limit.mp hi).1
    exact ⟨A, ha, hc, _, hy, (along_iff hw hf ha hy).mpr (hs.coordinatewise hw ha hc)⟩

end Topology.Cube

end TopologyByExample.Forcing.MembershipModel
