/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSeamBase
public import TopologyByExample.Slices.FiniteT0.BundlePart12
import all TopologyByExample.Spaces.KleinOrder

/-!
# Detecting loops in a double cover of an order

Assign a bit to every comparison, additive along chains. The two lifts of
a comparison change the sheet by that bit, so principal upper sets are
evenly covered. If a subspace lifts and each component of that lift is
fixed by a map back to the subspace, its loops inject in the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWSurface

open AsphericalUnion Wedge

/-- Transition bits for a double cover of an ordered space. -/
structure Transition (X : Type) [PartialOrder X] where
  /-- The change of sheet along a comparison. -/
  bit : X → X → Bool
  refl : ∀ x, bit x x = false
  comp : ∀ x y z, x ≤ y → y ≤ z → Bool.xor (bit x y) (bit y z) = bit x z

namespace Transition

variable {X : Type} [PartialOrder X] (d : Transition X)

/-- The two sheets with the order twisted by the transition bits. -/
@[ext]
structure Cover (d : Transition X) where
  /-- Projection to the base. -/
  val : X
  /-- Sheet above the given base point. -/
  sheet : Bool

private theorem cancel (a b : Bool) : Bool.xor (Bool.xor a b) b = a := by
  cases a <;> cases b <;> rfl

instance : PartialOrder d.Cover where
  le a b := a.val ≤ b.val ∧ Bool.xor a.sheet (d.bit a.val b.val) = b.sheet
  le_refl a := ⟨le_rfl, by rw [d.refl, Bool.xor_false]⟩
  le_trans a b c h k := ⟨h.1.trans k.1, by
    rw [← d.comp _ _ _ h.1 k.1, ← Bool.xor_assoc, h.2, k.2]⟩
  le_antisymm a b h k := by
    have eq := le_antisymm h.1 k.1
    refine Cover.ext eq ?_
    have he := h.2
    rw [eq, d.refl, Bool.xor_false] at he
    exact he

instance : TopologicalSpace d.Cover := Topology.upperSet _
instance : Topology.IsUpperSet d.Cover := ⟨rfl⟩

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Principal upper sets split into two sheets. -/
theorem covering : IsCoveringMap (Cover.val : d.Cover → X) := by
  refine KleinOrder.orderCover (Cover.val : d.Cover → X) (fun x ↦ ⟨⟨x, false⟩, rfl⟩)
    (fun _ _ h ↦ h.1) ?_ ?_ ?_ ?_
  · intro a x y hx hy h
    refine ⟨h, ?_⟩
    rw [← hx.2, Bool.xor_assoc, d.comp _ _ _ hx.1 h, hy.2]
  · intro a x h
    exact ⟨⟨x, Bool.xor a.sheet (d.bit a.val x)⟩, ⟨h, rfl⟩, rfl⟩
  · intro a x y hx hy h
    refine Cover.ext h ?_
    have he := hx.2.trans hy.2.symm
    rw [h] at he
    simpa only [cancel] using congrArg (fun b ↦ Bool.xor b (d.bit y.val a.val)) he
  · intro a x h
    exact ⟨⟨x, Bool.xor a.sheet (d.bit x a.val)⟩, ⟨h, cancel _ _⟩, rfl⟩

/-- It suffices to retract the lift over the component of each basepoint. -/
theorem detect {S : Set X} {J : Type} (l : S → Bool)
    (hl : Monotone fun x : S ↦ (⟨x.val, l x⟩ : d.Cover)) (j : S → J)
    (hj : IsLocallyConstant j) (r : J → C(d.Cover, S))
    (hr : ∀ x, r (j x) ⟨x.val, l x⟩ = x) : PiOneInjective S := by
  let lift : C(S, d.Cover) := ⟨_, Topology.IsUpperSet.monotone_iff_continuous.mp hl⟩
  intro a p q h
  have he : GenLoop.Homotopic (mapGenLoop lift p) (mapGenLoop lift q) :=
    homotopic_of_isCoveringMap d.covering zero_lt_one h
  obtain ⟨H⟩ := he
  have fix (g : GenLoop (Fin 1) S a) :
      (r (j a)).comp (mapGenLoop lift g).val = g.val := by
    apply ContinuousMap.ext
    intro t
    have h0 : (fun _ : Fin 1 ↦ (0 : unitInterval)) ∈ Cube.boundary (Fin 1) :=
      ⟨0, Or.inl rfl⟩
    have eq : j a = j (g t) :=
      (congrArg j (g.property _ h0)).symm.trans
        ((hj.comp_continuous g.val.continuous).apply_eq_of_preconnectedSpace _ _)
    rw [eq]
    exact hr (g t)
  exact ⟨(H.compContinuousMap (r (j a))).cast (fix p) (fix q)⟩

end Transition

end TopologyByExample.CWSurface
