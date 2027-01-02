/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Part

/-!
# Closure in the model

The closure is cut out by the very same predicate used in the uniform
formulas. In particular its complement is a union of open sets indexed
by an internal family, even when the model omits subsets of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}

/-- Adherence is monotone in the set. -/
theorem Adherent.mono {τ D E x : ZFSet.{u}} (h : Adherent τ D x) (hs : D ⊆ E) :
    Adherent τ E x := by
  intro U hu hx
  obtain ⟨y, hy, hyu⟩ := h U hu hx
  exact ⟨y, hs hy, hyu⟩

namespace Space.Part

variable (A B : S.Part) {x : S.Point}

/-- Closure by internal separation. -/
def closure : S.Part where
  val := ZFSet.sep (Adherent S.opens A.val) S.carrier
  mem := by in_model
  subset := ZFSet.sep_subset

/-- Raw membership for use with the formulas. -/
theorem mem_closure_val {z : ZFSet.{u}} :
    z ∈ A.closure.val ↔ z ∈ S.carrier ∧ Adherent S.opens A.val z := ZFSet.mem_sep

/-- A point is in the closure just when every open neighbourhood meets the set. -/
theorem mem_closure : x ∈ A.closure ↔
    ∀ U : S.Part, U.IsOpen → x ∈ U → ∃ y : S.Point, y ∈ A ∧ y ∈ U := by
  constructor
  · intro h U hu hx
    obtain ⟨y, hy, hyu⟩ := (A.mem_closure_val.mp h).2 U.val hu hx
    exact ⟨⟨y, A.subset hy⟩, hy, hyu⟩
  · intro h
    refine A.mem_closure_val.mpr ⟨x.property, fun U hu hx ↦ ?_⟩
    obtain ⟨y, hy, hyu⟩ := h (S.openPart hu) hu hx
    exact ⟨y.val, hy, hyu⟩

/-- Every subset lies in its closure. -/
theorem subset_closure : A ⊆ A.closure :=
  fun x hx ↦ A.mem_closure_val.mpr ⟨A.subset hx, fun _ _ h ↦ ⟨x, hx, h⟩⟩

/-- Inclusion is preserved by closure. -/
theorem closure_mono {A B : S.Part} (h : A ⊆ B) : A.closure ⊆ B.closure :=
  fun _ hx ↦ let ⟨hx', ha⟩ := A.mem_closure_val.mp hx
    B.mem_closure_val.mpr ⟨hx', ha.mono h⟩

/-- The complement of the closure is open. -/
theorem isClosed_closure : A.closure.IsClosed := by
  apply S.open_of_nhds A.closureᶜ.mem
  intro x hx
  obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
  have hn' : ¬ Adherent S.opens A.val x := fun h ↦ hn (A.mem_closure_val.mpr ⟨hx, h⟩)
  unfold Adherent at hn'
  push Not at hn'
  obtain ⟨U, hu, hxU, hd⟩ := hn'
  refine ⟨U, hu, hxU, fun y hy ↦ ZFSet.mem_sdiff.mpr ⟨S.topology.subset hu hy, fun h ↦ ?_⟩⟩
  obtain ⟨z, hz, hzu⟩ := (A.mem_closure_val.mp h).2 U hu hy
  exact hd z hz hzu

/-- Closure is the least closed superset. -/
theorem closure_minimal {A B : S.Part} (h : A ⊆ B) (hb : B.IsClosed) : A.closure ⊆ B := by
  intro x hx
  obtain ⟨hx, ha⟩ := A.mem_closure_val.mp hx
  by_contra hn
  obtain ⟨y, hy, hyb⟩ := ha _ hb (ZFSet.mem_sdiff.mpr ⟨hx, hn⟩)
  exact (ZFSet.mem_sdiff.mp hyb).2 (h hy)

@[simp] theorem closure_closure : A.closure.closure = A.closure := by
  ext x
  exact ⟨fun h ↦ closure_minimal (A := A.closure) (B := A.closure)
    (fun _ hy ↦ hy) A.isClosed_closure h, fun h ↦ A.closure.subset_closure h⟩

end Space.Part

end TopologyByExample.Forcing.Internal
