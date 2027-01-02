/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FinitaryChoice
public import TopologyByExample.Forcing.Logic.FixedPoints

/-!
# Choosing by distinguishing elements

To pick a member of E, take a finite sample of the elements which
distinguish members of E. Recursively pick a distinguishing element z,
then pick a member of the proper part of E containing z. The rule is
positive in the new relation, so it has an internal fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

namespace MultipleChoice

variable {M : MembershipModel.{u}} {T w E A B D R S f x y z : M.Domain}

/-- R chooses exactly one member of E. -/
def Chooses (M : MembershipModel.{u}) (R E : M.Domain) : Prop :=
  ∃ x ∈ E, M.Edge R E x ∧ ∀ y ∈ E, M.Edge R E y → y = x

derive_membership Chooses

variable [M.Has .separation]

/-- The nonempty subsets of a single set. -/
def parts [M.Has .powerset] (T : M.Domain) : M.Domain :=
  M.cut (M.power T) fun E => ∃ x, x ∈ E

theorem mem_parts [M.Has .powerset] : E ∈ parts T ↔ E ⊆ T ∧ ∃ x, x ∈ E :=
  mem_cut.trans (and_congr mem_power Iff.rfl)

theorem samples [M.Has .powerset] (h : MultipleAt M w) (T : M.Domain) :
    ∃ f, Samples M w (parts T) f :=
  h _ fun _ he => (mem_parts.mp he).2

/-- The side of the cut containing z. -/
abbrev side (E z : M.Domain) : M.Domain := M.cut E fun x => z ∈ x

theorem mem_side : x ∈ side E z ↔ x ∈ E ∧ z ∈ x := mem_cut

variable [M.Has .union]

abbrev cuts (E : M.Domain) : M.Domain :=
  M.cut (M.sUnion E) fun z => ∃ y ∈ E, z ∉ y

theorem mem_cuts : z ∈ cuts E ↔ (∃ x ∈ E, z ∈ x) ∧ ∃ y ∈ E, z ∉ y :=
  mem_cut.trans (and_congr mem_sUnion Iff.rfl)

theorem cuts_sub (h : ∀ x ∈ E, x ⊆ A) : cuts E ⊆ A := by
  intro z hz
  obtain ⟨⟨x, hx, k⟩, _⟩ := mem_cuts.mp hz
  exact h _ hx z k

/-- Both recursive calls are positive. -/
abbrev Rule (f R E x : M.Domain) : Prop :=
  (∀ y ∈ E, y = x) ∨ ∃ B, M.Edge f (cuts E) B ∧
    ∃ z ∈ B, M.Edge R B z ∧ z ∈ x ∧ M.Edge R (side E z) x

theorem rule_mono (h : R ⊆ S) (k : Rule f R E x) : Rule f S E x := by
  rcases k with e | ⟨B, hb, z, hz, a, b, c⟩
  · exact .inl e
  · exact .inr ⟨B, hb, z, hz, a.mono h, b, c.mono h⟩

variable [M.Has .extensionality]

theorem eq_of_no_cuts (h : ¬∃ z, z ∈ cuts E) (hx : x ∈ E) (hy : y ∈ E) : x = y := by
  have sub : ∀ u ∈ E, ∀ v ∈ E, u ⊆ v :=
    fun u hu v hv z hz => Classical.byContradiction fun k =>
      h ⟨z, mem_cuts.mpr ⟨⟨u, hu, hz⟩, v, hv, k⟩⟩
  exact eq_of_subsets (sub x hx y hy) (sub y hy x hx)

variable [M.Has .powerset] [M.Has .pairing]

/-- A fixed point restricted to the subsets of T. -/
def Evaluates (T f R : M.Domain) : Prop :=
  ∀ E, E ⊆ T → ∀ x ∈ E, M.Edge R E x ↔ Rule f R E x

theorem fixed (T f : M.Domain) : ∃ R, Evaluates T f R := by
  obtain ⟨R, h⟩ := relation_fixed_point (M.power T) T (Rule f)
    (fun _ _ hs _ _ _ _ => rule_mono hs)
  exact ⟨R, fun E he x hx => h E (mem_power.mpr he) x (he _ hx)⟩

end MultipleChoice

end Topology

end TopologyByExample.Forcing.MembershipModel
