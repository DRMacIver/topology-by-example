/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Product.Filters
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Joint
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Marked
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Closed

/-!
# The order with a distinguished assignment

Keep a distinguished assignment covering the support of the family.
Both coordinates grow as the condition is strengthened. The resulting
forcing is closed under countable chains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E F X Y B a b c s t r p q j i f : ZFSet.{u}}

variable {hD : D ∈ V} {x y : ZFSet.{u}}

/-- The empty marked condition. -/
theorem marked_one (hD : D ∈ V) : (pairOrder hD true).one ∈ marked hD true :=
  mem_marked.mpr ⟨empty_mem_families hD, empty_mem_assignments hD,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- Restrict the product to marked pairs. -/
def distinguished (hD : D ∈ V) : ForcingPoset V where
  P := marked hD true
  le := ZFSet.pairSep (pairOrder hD true).Le (marked hD true) (marked hD true)
  one := (pairOrder hD true).one
  P_mem := marked_mem hD true
  le_mem := pairSep_mem (definable_le _) (marked_mem hD true) (marked_mem hD true)
  one_mem := (pairOrder hD true).one_mem
  one_mem_P := marked_one hD
  le_subset := Filling.pairSep_subset
  le_refl := fun x hx ↦ pair_mem_pairSep.mpr
    ⟨hx, hx, (pairOrder hD true).le_refl x (marked_sub hD true hx)⟩
  le_trans := by
    intro x y z h h'
    obtain ⟨hx, -, h⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hz, h'⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hx, hz, h.trans h'⟩
  le_one x hx := pair_mem_pairSep.mpr
    ⟨hx, marked_one hD, (pairOrder hD true).le_one _ (marked_sub hD true hx)⟩

/-- The induced order. -/
theorem distinguished_le : (distinguished hD).Le x y ↔
    x ∈ marked hD true ∧ y ∈ marked hD true ∧ (pairOrder hD true).Le x y :=
  pair_mem_pairSep

/-- Compare pairs in the induced order. -/
theorem marked_le (hb : Marked hD b t true) (ha : Marked hD a s true) :
    (distinguished hD).Le (ZFSet.pair b t) (ZFSet.pair a s) ↔ a ⊆ b ∧ s ⊆ t :=
  distinguished_le.trans ((and_iff_right (mem_marked.mpr hb)).trans
    ((and_iff_right (mem_marked.mpr ha)).trans (ha.le_iff hb)))

/-- The marked order is countably closed. -/
theorem distinguished_closed (hD : D ∈ V) : Closed (distinguished hD) (distinguished hD).P := by
  intro C hC hcomp
  obtain ⟨q, hq, hh⟩ := marked_closed hD true _ hC (fun _ hx _ hy ↦ (hcomp _ hx _ hy).imp
    (fun h ↦ (distinguished_le.mp h).2.2) (fun h ↦ (distinguished_le.mp h).2.2))
  have hsub := ((TreePoset.mem_ctbl (marked_mem hD true)).mp hC).2.1
  exact ⟨q, hq, fun x hx ↦ distinguished_le.mpr ⟨hq, hsub hx, hh x hx⟩⟩

/-- Pairs in the two generics that are marked. -/
def paired (hD : D ∈ V) (G H : Set ZFSet.{u}) :=
  {x | x ∈ marked hD true ∧ x ∈ joint G H}

/-- Membership in the order filter. -/
theorem mem_paired {G H : Set ZFSet.{u}} :
    ZFSet.pair a s ∈ paired hD G H ↔ Marked hD a s true ∧ a ∈ G ∧ s ∈ H :=
  and_congr mem_marked mem_joint

/-- Decompose a member of the order filter. -/
theorem paired_cases {G H : Set ZFSet.{u}} (hx : x ∈ paired hD G H) :
    ∃ a s, x = ZFSet.pair a s ∧ Marked hD a s true ∧ a ∈ G ∧ s ∈ H := by
  obtain ⟨a, ha, s, hs, rfl⟩ := hx.2
  exact ⟨a, s, rfl, mem_marked.mp hx.1, ha, hs⟩

end TopologyByExample.Forcing.CaptureWide
