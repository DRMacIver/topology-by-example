/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CubeConvergence
public import TopologyByExample.Forcing.Logic.Separation

/-!
# Testing properties of Cantor space

These are closed membership sentences. The carrier, open sets and
natural numbers are recovered from their defining properties. In
particular the topology is not a parameter borrowed from a larger
structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


/-- The Fréchet–Urysohn property with actual internal sequences. -/
def FrechetUrysohn (w X τ : M.Domain) : Prop :=
  ∀ A, A ⊆ X → ∀ x ∈ X, Adherent M τ A x → ∃ f, M.Maps w A f ∧ Along M w τ f w x

derive_membership FrechetUrysohn

/-- A property of the binary cube on ω. -/
def OnCantor (P : M.Domain → M.Domain → M.Domain → Prop) : Prop :=
  ∃ w, M.Naturals w ∧ ∃ X τ, Cube.Presents M w w X τ ∧ P w X τ

/-- Cantor space has countable tightness. -/
def CantorTight : Prop := OnCantor M (CountablyTight M)

derive_membership CantorTight unfolding OnCantor

/-- Cantor space is sequential. -/
def CantorSequential : Prop := OnCantor M (Sequential M)

derive_membership CantorSequential unfolding OnCantor

/-- Cantor space is sequentially compact. -/
def CantorSeqCompact : Prop := OnCantor M (SeqCompact M)

derive_membership CantorSeqCompact unfolding OnCantor

/-- Cantor space is Fréchet–Urysohn. -/
def CantorFrechet : Prop := OnCantor M (FrechetUrysohn M)

derive_membership CantorFrechet unfolding OnCantor

/-- Cantor space is compact. -/
def CantorCompact : Prop := OnCantor M (Compact M)

derive_membership CantorCompact unfolding OnCantor

variable {M} [M.Has .extensionality] [M.Has .separation] [M.Has .powerset] {w : M.Domain}

theorem onCantor_iff (hw : M.Naturals w) (P : M.Domain → M.Domain → M.Domain → Prop) :
    OnCantor M P ↔ P w (M.power w) (Cube.opens w w) := by
  constructor
  · rintro ⟨n, hn, X, τ, hc, h⟩
    obtain rfl := hn.unique hw
    obtain ⟨rfl, rfl⟩ := hc.unique
    exact h
  · exact fun h => ⟨w, hw, _, _, Cube.presents w w, h⟩

end TopologyByExample.Forcing.MembershipModel.Topology
