/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Functions
public import TopologyByExample.Forcing.Logic.ForcingMaps

/-!
# Relating inverse images to the first-order language

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations

variable {M : MembershipModel.{u}} {A B U V f x y : M.Domain}

/-- V is the inverse image of U on A by the graph f. -/
def Pullback (M : MembershipModel.{u}) (f A U V : M.Domain) : Prop :=
  ∀ x, x ∈ V ↔ x ∈ A ∧ ∃ y ∈ U, M.Edge f x y

derive_membership Pullback
derive_forcing Pullback

theorem Map.pullback [M.Has .separation] (g : Map A B) (W : Part B) :
    Pullback M g.graph A W.val (g.preimage W).val :=
  fun _ => mem_cut (hd := by set_definable)

variable [M.Has .extensionality]

theorem Pullback.unique {W : M.Domain} (h : Pullback M f A U V)
    (k : Pullback M f A U W) : V = W :=
  MembershipModel.ext fun z => (h z).trans (k z).symm

variable [M.Has .pairing]

/-- Uses a supplied set, so no Separation is needed for evaluation. -/
theorem Pullback.point (hf : M.Maps A B f) (h : Pullback M f A U V)
    (e : M.Edge f x y) : x ∈ V ↔ y ∈ U := by
  refine (h x).trans ⟨?_, fun hy => ⟨hf.source e, _, hy, e⟩⟩
  rintro ⟨_, z, hz, ez⟩
  exact hf.unique ez e ▸ hz

derive_law Pullback.point
derive_forcing_law Pullback.point as Pullback.forcing.point

omit [M.Has .extensionality] [M.Has .pairing] in
/-- With both inverse images supplied, inclusion needs no axioms or totality. -/
theorem preimage_inclusion {S T : M.Domain} (h : U ⊆ V)
    (hs : Pullback M f A U S) (ht : Pullback M f A V T) : S ⊆ T := by
  intro z hz
  obtain ⟨ha, t, hu, e⟩ := (hs z).mp hz
  exact (ht z).mpr ⟨ha, t, h _ hu, e⟩

derive_law preimage_inclusion
derive_forcing_law preimage_inclusion as forced_preimage_inclusion

end TopologyByExample.Foundations
