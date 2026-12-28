/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.GermMap

/-!
# Predicates on generic points with a Boolean value

Such predicates can use external parameters when an internal Boolean
value still describes their truth. In particular one can combine a
finite family given externally, or fix finitely many names at their
values at a particular point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {S : ZFSet.{u}}

/-- Truth on all generics is given by one element of the completion. -/
def HasValue (R : P.Generics → Prop) :=
  ∃ a : P.completion, ∀ x : P.Generics, x.property.point a ↔ R x

namespace HasValue

variable {R T : P.Generics → Prop}

theorem of_iff (h : HasValue R) (e : ∀ x, R x ↔ T x) : HasValue T := by
  obtain ⟨a, ha⟩ := h
  exact ⟨a, fun x ↦ (ha x).trans (e x)⟩

theorem and (h : HasValue R) (k : HasValue T) : HasValue fun x ↦ R x ∧ T x := by
  obtain ⟨a, ha⟩ := h
  obtain ⟨b, hb⟩ := k
  exact ⟨a ⊓ b, fun x ↦ (x.property.point_inf a b).trans (and_congr (ha x) (hb x))⟩

/-- Only the individual values need be available. -/
theorem finset {ι : Type*} {R : P.Generics → ι → Prop} (s : Finset ι)
    (h : ∀ i ∈ s, HasValue fun x ↦ R x i) : HasValue fun x ↦ ∀ i ∈ s, R x i := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    exact ⟨⊤, fun x ↦ by rw [map_top]; simp⟩
  | @insert i s hi ih =>
    simp only [Finset.forall_mem_insert] at h ⊢
    exact h.1.and (ih h.2)

/-- Reading an element name at one point gives a ground constant. -/
theorem fixed (a : P.ElementName S) (hs : S ∈ M.carrier) (x : P.Generics) :
    HasValue fun y ↦ a.eval y = a.eval x := by
  let b := ElementName.const P hs (a.mem x)
  refine ⟨a.name.equal b.name, fun y ↦ ?_⟩
  rw [Name.point_equal]
  change a.eval y = (ElementName.const P hs (a.mem x)).eval y ↔ _
  rw [ElementName.eval_const]
  rfl

end HasValue

end TopologyByExample.Forcing.ForcingPoset
