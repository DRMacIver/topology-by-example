/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PaintedClasses
public import TopologyByExample.Theorems.PaintedTransfer
public import TopologyByExample.Theorems.PrivateHomotopy
public import TopologyByExample.Theorems.PrivateAddresses
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031

/-!
# Odd multiplicities on a finite space with private leaves

Add two private leaves over each point of a finite space, number the resulting
points from zero with a chosen point first, and take 2i + 2t + 1 copies of the
point numbered i. The result is a finite semiregular space of the same homotopy
type, whose classes of inseparable points have distinct odd cardinalities.

With t = 0 the chosen point is the only one with a single copy, and with t
positive every point has a partner.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PaintedLeaves

open PaintedCopies (project sectionMap same_fibre singleton_iff)

variable {P : Type} [TopologicalSpace P] [Finite P] (p : P) (t : ℕ)

omit [TopologicalSpace P] in
theorem finiteBase : Finite (PrivateExtension P) :=
  Finite.of_injective _ (Cardinals.Unfloored.privateAddresses P).injective

attribute [local instance] finiteBase

/-- The finite type used to number the points of the private extension. -/
local instance : Fintype (PrivateExtension P) := Fintype.ofFinite _

/-- Number the private extension from zero, with the chosen original point first. -/
def number : PrivateExtension P ≃ Fin (Fintype.card (PrivateExtension P)) := by
  classical
  let e := Fintype.equivFin (PrivateExtension P)
  exact (Equiv.swap (.base p) (e.symm ⟨0, Fintype.card_pos_iff.mpr ⟨.base p⟩⟩)).trans e

/-- The number of copies beyond the first. -/
def extra (y : PrivateExtension P) : ℕ := 2 * ((number p y).val + t)

omit [TopologicalSpace P] in
theorem injective : Function.Injective (extra p t) := by
  intro x y h
  exact (number p).injective (Fin.ext (by unfold extra at h; omega))

omit [TopologicalSpace P] in
theorem extra_zero {y : PrivateExtension P} : extra p 0 y = 0 ↔ y = .base p := by
  have h : extra p 0 (.base p) = 0 := by simp [extra, number]
  exact ⟨fun hy ↦ injective p 0 (hy.trans h.symm), fun hy ↦ hy.symm ▸ h⟩

/-- The space with the prescribed multiplicities. -/
abbrev Space := PaintedCopies.Space (extra p t)

omit [TopologicalSpace P] in
theorem nonempty : Nonempty (Space p t) := ⟨sectionMap _ (.base p)⟩

omit [TopologicalSpace P] in
theorem finite : Finite (Space p t) :=
  inferInstanceAs (Finite (Σ y : PrivateExtension P, Fin (extra p t y + 1)))

theorem distinct [T0Space P] : ClassSize.Distinct (Space p t) :=
  PaintedCopies.distinct (injective p t)

theorem odd [T0Space P] (x : Space p t) : Odd (Nat.card ↥{z : Space p t | Inseparable z x}) := by
  rw [PaintedCopies.class_card]
  exact ⟨(number p (project x)).val + t, rfl⟩

theorem semiregular : SemiregularSpace (Space p t) := PaintedCopies.semiregular

theorem not_hasIsolatedPoint [T0Space P] : ¬HasIsolatedPoint (Space p t) := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  have hz := (singleton_iff x).mp fun _ hz ↦ (hz.mem_open_iff hx).mpr rfl
  have he : project x = .base p := (extra_zero p).mp (by unfold extra at hz ⊢; omega)
  have ho := PaintedCopies.open_project _ hx
  rw [image_singleton, he] at ho
  have hm := ho.2 p (show PrivateExtension.base p ∈ ({.base p} : Set _) from rfl) false
  cases (show PrivateExtension.leaf p false = .base p from hm)

theorem hasClosedPoint [T0Space P] (hp : IsClosed ({p} : Set P)) :
    HasClosedPoint (Space p 0) := by
  let q := sectionMap (extra p 0) (.base p)
  have hs := (singleton_iff q).mpr ((extra_zero p).mpr rfl)
  have he : project ⁻¹' {.base p} = ({q} : Set (Space p 0)) :=
    Subset.antisymm (fun z hz ↦ hs z (same_fibre.mp hz)) (singleton_subset_iff.mpr rfl)
  have hc : IsClosed ({.base p} : Set (PrivateExtension P)) := by
    simpa only [image_singleton] using PrivateExtension.embedding.isClosedMap _ hp
  exact ⟨q, he ▸ hc.preimage PaintedCopies.inducing.continuous⟩

theorem uniqueClosed [T0Space P] (x y : Space p 0) (hx : IsClosed ({x} : Set (Space p 0)))
    (hy : IsClosed ({y} : Set (Space p 0))) : x = y := by
  have h (z : Space p 0) (hz : IsClosed ({z} : Set (Space p 0))) : project z = .base p :=
    (extra_zero p).mp ((singleton_iff z).mp fun _ he ↦ (he.mem_closed_iff hz).mpr rfl)
  exact ((same_fibre.mp ((h x hx).trans (h y hy).symm)).mem_closed_iff hy).mpr rfl

theorem not_hasClosedPoint [T0Space P] : ¬HasClosedPoint (Space p (t + 1)) := by
  rintro ⟨x, hx⟩
  have he := (singleton_iff x).mp fun _ hz ↦ (hz.mem_closed_iff hx).mpr rfl
  unfold extra at he
  omega

/-- Forgetting the copies and collapsing the leaves is a homotopy equivalence. -/
def equiv : ContinuousMap.HomotopyEquiv (Space p t) P :=
  (PaintedCopies.projectionEquiv _).trans (PrivateExtension.homotopyEquiv P)

end TopologyByExample.PaintedLeaves
