/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.BinaryCodes
public import TopologyByExample.Forcing.Logic.CubePartitions

/-!
# Separable Cantor space without countable choice

The finite subsets form a dense set. Coding each by a finite binary
word counts the whole family at once. No countable union theorem is
needed for the finite levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology.Cube

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable {w I : M.Domain}

/-- Cantor cubes have a canonical dense set of finitely supported points. -/
theorem dense_finite (w I : M.Domain) :
    ∃ D, (∀ x, x ∈ D ↔ FinitePart M w I x) ∧ ∀ x ∈ M.power I, Adherent M (opens w I) D x := by
  let D := M.cut (M.power I) (Finite M w)
  have e (x) : x ∈ D ↔ FinitePart M w I x := mem_cut.trans (and_congr mem_power Iff.rfl)
  refine ⟨D, e, ?_⟩
  intro x _ U hu hx
  obtain ⟨F, ⟨hi, hf⟩, h⟩ := (mem_opens.mp hu).2 x hx
  let y := M.cut F fun k => k ∈ x
  have s : y ⊆ F := fun _ hy => (mem_cut.mp hy).1
  have sy := subset_trans s hi
  refine ⟨y, (e y).mpr ⟨sy, hf.subset s⟩, h _ (mem_power.mpr sy) ?_⟩
  exact fun k hk => mem_cut.trans ⟨And.right, fun a => ⟨hk, a⟩⟩

theorem cantor_separable (hw : M.Naturals w) : Separable M w (M.power w) (opens w w) := by
  obtain ⟨D, e, h⟩ := dense_finite w w
  have hf : ∀ x ∈ D, FinitePart M w w x := fun x => (e x).mp
  exact ⟨D, fun x hx => mem_power.mpr (hf x hx).1, hw.finite_subsets hf, h⟩

end Topology.Cube

end TopologyByExample.Forcing.MembershipModel
