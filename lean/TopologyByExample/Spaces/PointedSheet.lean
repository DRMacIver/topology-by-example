/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedSheet

/-!
# A marked sign space with one closed point

Give a minimal triple just one copy and the other triples distinct odd
numbers of copies. Only the unique copy of the minimal triple can be a
closed point. This point is still below another point in the sign order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PointedSheet

open SignTriples (Sheet)
open SignTriples.Sign
open MarkedSheet (Copies code)

/-- The minimal triple with only its first coordinate positive. -/
def origin : Sheet := ⟨(mark true, zero, zero), by simp⟩

/-- Swap the distinguished triple with the triple numbered zero. -/
def swapZero : Equiv.Perm Sheet :=
  Equiv.swap origin ((Fintype.equivFin Sheet).symm
    ⟨0, Fintype.card_pos_iff.mpr SignTriples.sheet_nonempty⟩)

/-- The extra copies are numbered in pairs according to the permuted code. -/
def extra (y : Sheet) : ℕ := 2 * code (swapZero y)

private theorem extra_injective : Function.Injective extra := by
  intro x y h
  exact swapZero.injective (MarkedSheet.code_injective (Nat.eq_of_mul_eq_mul_left (by decide) h))

private theorem extra_zero {y : Sheet} : extra y = 0 ↔ y = origin := by
  have h : extra origin = 0 := by
    rw [extra, swapZero, Equiv.swap_apply_left, MarkedSheet.code, Equiv.apply_symm_apply]
    rfl
  exact ⟨fun hy ↦ extra_injective (hy.trans h.symm), fun hy ↦ hy.symm ▸ h⟩

/-- The marked sign space with just one singleton fibre. -/
abbrev Space := Copies extra

/-- Projection to the sign triples. -/
def proj : Space → Sheet := Copies.proj

/-- Every triple has a copy. -/
theorem nonempty : Nonempty Space := Copies.nonempty

/-- Each of the finitely many fibres is finite. -/
theorem finite : Finite Space := Copies.finite

/-- The classes of inseparable points all have different cardinalities. -/
theorem distinct : ClassSize.Distinct Space := Copies.distinct extra_injective

/-- Every class of inseparable points has odd cardinality. -/
theorem odd (y : Space) : Odd (Nat.card ↥{z : Space | Inseparable z y}) := by
  rw [Copies.class_card, extra]
  exact ⟨_, rfl⟩

private theorem closed_origin : IsClosed ({origin} : Set Sheet) := by
  refine Topology.IsUpperSet.isClosed_iff_isLower.mpr ?_
  rintro _ x h rfl
  have h₂ : x.val.2.1 = zero := Or.elim h.2.1 id id
  have h₃ : x.val.2.2 = zero := Or.elim h.2.2 id id
  have h₁ : x.val.1 ≠ zero := x.property.resolve_right
    (fun h ↦ h.elim (fun h ↦ h h₂) (fun h ↦ h h₃))
  exact Subtype.ext (Prod.ext (Or.resolve_left h.1 h₁) (Prod.ext h₂ h₃))

private theorem not_open_origin : ¬IsOpen ({origin} : Set Sheet) := by
  let y : Sheet := ⟨(mark true, mark true, zero), by simp⟩
  have h : origin ≤ y := ⟨le_rfl, Or.inl rfl, le_rfl⟩
  intro ho
  have he : y = origin := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ho h rfl
  cases congrArg (fun x : Sheet ↦ x.val.2.1) he

private theorem closed_proj (x : Space) (h : IsClosed ({x} : Set Space)) : proj x = origin :=
  extra_zero.mp ((Copies.singleton_iff x).mp fun _ hz ↦ (hz.mem_closed_iff h).mpr rfl)

/-- The singleton over the minimal triple is closed. -/
theorem hasClosedPoint : HasClosedPoint Space := by
  let p : Space := Copies.pick origin
  have hs := (Copies.singleton_iff p).mpr (extra_zero.mpr rfl)
  have he : proj ⁻¹' {origin} = {p} := by
    exact Subset.antisymm (fun z hz ↦ hs z (Copies.inseparable_iff.mpr hz))
      (singleton_subset_iff.mpr rfl)
  exact ⟨p, he ▸ closed_origin.preimage (show Continuous proj from Copies.inducing.continuous)⟩

/-- No other point is closed. -/
theorem uniqueClosed (x y : Space) (hx : IsClosed ({x} : Set Space))
    (hy : IsClosed ({y} : Set Space)) : x = y := by
  have h : Inseparable x y :=
    Copies.inseparable_iff.mpr ((closed_proj x hx).trans (closed_proj y hy).symm)
  exact (h.mem_closed_iff hy).mpr rfl

/-- A singleton open set would project onto the nonopen singleton of the minimal triple. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  have he : Copies.proj x = origin :=
    extra_zero.mp ((Copies.singleton_iff x).mp fun _ hz ↦ (hz.mem_open_iff hx).mpr rfl)
  exact not_open_origin (by simpa only [image_singleton, he] using Copies.open_proj _ hx)

/-- The regular open basis on the sign triples pulls back to a regular open basis. -/
theorem semiregular : SemiregularSpace Space := Copies.semiregular

/-- Projection is a homotopy equivalence to the space of sign triples. -/
def equiv : ContinuousMap.HomotopyEquiv Space Sheet := Copies.equiv

/-- The space is simply connected. -/
theorem simplyConnected : SimplyConnectedSpace Space := Copies.simplyConnected

/-- Integral homology is torsion-free in every degree. -/
theorem torsionFree : TorsionFreeHomologySpace Space := Copies.torsionFree

/-- The higher homotopy obstruction of the sign triples persists. -/
theorem not_aspherical : ¬AsphericalSpace Space := Copies.not_aspherical

end TopologyByExample.PointedSheet
