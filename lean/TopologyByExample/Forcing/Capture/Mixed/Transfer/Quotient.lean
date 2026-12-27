/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Poset
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Quotient
public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Generic
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Hits

/-!
# Quotients of complete suborders

The quotient of an order by a complete suborder is the quotient by the inclusion. Its conditions
are described by the reductions of `Cut`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- The conditions whose Boolean projections meet the smaller filter. -/
def residual (P Q : ForcingPoset V) (G : Set ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ ∃ r ∈ genericSet P G, Reduces P Q r p) Q.P

/-- Membership in the residual forcing. -/
theorem mem_residual (hg : IsGeneric P G) :
    p ∈ residual P Q G ↔ p ∈ Q.P ∧ Hit G (shadow P Q p) := by
  rw [residual, ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ exists_congr fun r ↦ by
    rw [mem_genericSet hg.subset, mem_shadow]
    exact and_congr_right fun hh ↦ (and_iff_right (hg.subset hh)).symm

variable {P Q : ForcingPoset M.carrier}

/-- The conditions of the residual forcing form a set in the intermediate universe. -/
theorem residual_mem (Q : ForcingPoset M.carrier) (hg : IsGeneric P G) :
    residual P Q G ∈ (M.extend P hg).carrier := by
  have h : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have hp := h P.P_mem
  have hv := h P.le_mem
  have hq := h Q.P_mem
  have hl := h Q.le_mem
  have ht : genericSet P G ∈ (M.extend P hg).carrier :=
    genericSet_mem_genericExtension P hg.toIsFilter
  unfold residual Reduces ForcingPoset.Compat ForcingPoset.Le
  exact sep_mem_of_definable (M := (M.extend P hg).carrier) (by zfdef) hq

/-- The residual conditions are those of the quotient by the inclusion. -/
theorem residual_eq (c : Cut P Q) (hg : IsGeneric P G) :
    c.inclusion.quotientSet G = residual P Q G := by
  have key {r p : ZFSet.{u}} (hr : r ∈ P.P) : c.inclusion.Reduces r p ↔ Reduces P Q r p := by
    have he {x : ZFSet.{u}} (hx : x ∈ P.P) : apply c.inclusion.fn x = x :=
      CapturePatterns.System.eval_id hx
    exact ⟨fun h x hx hl ↦ he hx ▸ h.2 x hx hl,
      fun h ↦ ⟨hr, fun x hx hl ↦ (he hx).symm ▸ h x hx hl⟩⟩
  ext p
  rw [c.inclusion.mem_quotientSet_iff_reduces hg, residual, ZFSet.mem_sep]
  constructor
  · rintro ⟨r, hr, h⟩
    exact ⟨h.mem, r, (mem_genericSet hg.subset).mpr hr, (key (hg.subset hr)).mp h⟩
  · rintro ⟨-, r, hr, h⟩
    have hr := (mem_genericSet hg.subset).mp hr
    exact ⟨r, hr, (key (hg.subset hr)).mpr h⟩

/-- The quotient of a complete suborder: the residual conditions with the induced order. -/
def quotient (c : Cut P Q) (hg : IsGeneric P G) : ForcingPoset (M.extend P hg).carrier :=
  c.inclusion.quotient hg

/-- The conditions of the quotient. -/
theorem quotient_points (c : Cut P Q) (hg : IsGeneric P G) :
    (quotient c hg).P = residual P Q G :=
  residual_eq c hg

/-- Membership in the quotient. -/
theorem mem_quotient (c : Cut P Q) (hg : IsGeneric P G) :
    p ∈ (quotient c hg).P ↔ p ∈ Q.P ∧ Hit G (shadow P Q p) := by
  rw [quotient_points, mem_residual hg]

/-- The order relation on the quotient. -/
theorem quotient_le (c : Cut P Q) (hg : IsGeneric P G) :
    (quotient c hg).Le p q ↔ p ∈ (quotient c hg).P ∧ q ∈ (quotient c hg).P ∧ Q.Le p q :=
  ⟨fun h ↦ ⟨h.mem_left, h.mem_right, ((c.inclusion.quotient_le_iff hg).mp h).2⟩,
    fun h ↦ (c.inclusion.quotient_le_iff hg).mpr ⟨h.1, h.2.2⟩⟩

end TopologyByExample.Forcing.CaptureMixed
