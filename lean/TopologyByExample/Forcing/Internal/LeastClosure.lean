/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.InductiveClosure

/-!
# Characterizing inductive closure inside a transitive model

For a definable rule, the least closed set among the internal sets is
unique and satisfies the external induction principle. This gives a
first-order description of the result using only the rule and its
domain, independent of the recursion used to construct it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InductiveClosure

variable {V : Set ZFSet.{u}} {I A B : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Closed under the rule with premises drawn from the model. -/
def Closed (V : Set ZFSet.{u}) (I : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop)
    (A : ZFSet.{u}) :=
  A ⊆ I ∧ ∀ C ∈ V, C ⊆ A → ∀ x ∈ I, R C x → x ∈ A

/-- The least closed set among all sets in the model. -/
def Least (V : Set ZFSet.{u}) (I : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop)
    (A : ZFSet.{u}) :=
  Closed V I R A ∧ ∀ B ∈ V, Closed V I R B → A ⊆ B

theorem minimal (h : InductiveClosure V I R A) (hb : Closed V I R B) : A ⊆ B :=
  fun x hx ↦ h.ind (· ∈ B) (fun C hc _ ih ↦ hb.2 C hc (fun _ h ↦ ih _ h)) x hx

theorem least (h : InductiveClosure V I R A) : Least V I R A :=
  ⟨⟨h.sub, h.step⟩, fun _ _ hb ↦ h.minimal hb⟩

theorem least_iff (h : InductiveClosure V I R A) : Least V I R B ↔ B = A := by
  refine ⟨fun hb ↦ ZFSet.ext fun _ ↦ ?_, fun e ↦ e.symm ▸ h.least⟩
  exact ⟨fun e ↦ hb.2 _ h.mem h.least.1 e, fun e ↦ h.minimal hb.1 e⟩

theorem unique (h : InductiveClosure V I R A) (h' : InductiveClosure V I R B) : A = B :=
  h'.least_iff.mp h.least

variable [TransitiveModel V]

theorem def_closed (hi : I ∈ V) (hr : Definable2 V R) : Definable1 V (Closed V I R) := by
  unfold Closed
  zfdef [hr]

theorem def_least (hi : I ∈ V) (hr : Definable2 V R) : Definable1 V (Least V I R) := by
  unfold Least
  zfdef [def_closed hi hr]

/-- The least internal closed set admits external induction as well. -/
theorem iff_least (hi : I ∈ V) (hr : Definable2 V R) :
    InductiveClosure V I R A ↔ Least V I R A := by
  obtain ⟨B, hb⟩ := inductiveClosure hi hr
  exact ⟨least, fun ha ↦ (hb.least_iff.mp ha).symm ▸ hb⟩

end TopologyByExample.Forcing.InductiveClosure
