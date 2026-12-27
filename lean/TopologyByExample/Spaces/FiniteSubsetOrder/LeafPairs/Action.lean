/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Torsion

/-!
# Extending automorphisms to selectors

Translations act by precomposition on the selectors. Swapping the two leaves over
a set simultaneously on all levels changes the corresponding bit of each selector.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.FiniteSubsetOrder.LeafPairs

open Node Function
open scoped symmDiff

variable {I : Type} [LinearOrder I]

private def shift (g : Subsets I) : Node I → Node I
  | core p => core (Point.translate g p)
  | leaf p b => leaf (Point.translate g p) b
  | pick f => pick (fun a ↦ f (g ∆ a))

private theorem shift_inv (g : Subsets I) : Involutive (shift g) := by
  have h (p : Point I) : Point.translate g (Point.translate g p) = p :=
    Point.ext (by simp) rfl
  intro x
  cases x <;> simp [shift, h]

private theorem shift_mono (g : Subsets I) : Monotone (shift g) := by
  intro x y h
  change Below x y at h
  change Below (shift g x) (shift g y)
  cases x <;> cases y <;> simp_all [Below, shift]

private def swaps (m : Subsets I → Bool) : Node I → Node I
  | core p => core p
  | leaf p b => leaf p (b ^^ m p.set)
  | pick f => pick (fun a ↦ f a ^^ m a)

omit [LinearOrder I] in
private theorem swaps_inv (m : Subsets I → Bool) : Involutive (swaps m) := by
  intro x
  cases x <;> simp [swaps]

private theorem swaps_mono (m : Subsets I → Bool) : Monotone (swaps m) := by
  intro x y h
  change Below x y at h
  change Below (swaps m x) (swaps m y)
  cases x <;> cases y <;> simp_all [Below, swaps]

private def ofInv (f : Node I → Node I) (hi : Involutive f) (hm : Monotone f) :
    Node I ≃o Node I where
  toEquiv := ⟨f, f, hi, hi⟩
  map_rel_iff' {x y} := by
    change f x ≤ f y ↔ x ≤ y
    exact ⟨fun h ↦ by simpa only [hi x, hi y] using hm h, fun h ↦ hm h⟩

/-- Extend a translation of the original order. -/
def translate (g : Subsets I) : Node I ≃ₜ Node I :=
  homeo (ofInv _ (shift_inv g) (shift_mono g))

/-- Flip a prescribed set of the bits of every selector. -/
def flip (m : Subsets I → Bool) : Node I ≃ₜ Node I :=
  homeo (ofInv _ (swaps_inv m) (swaps_mono m))

@[simp] theorem translate_core (g : Subsets I) (p : Point I) :
    translate g (core p) = core (Point.translate g p) := by rfl

@[simp] theorem translate_leaf (g : Subsets I) (p : Point I) (b : Bool) :
    translate g (leaf p b) = leaf (Point.translate g p) b := by rfl

@[simp] theorem translate_pick (g : Subsets I) (f : Subsets I → Bool) :
    translate g (pick f) = pick (fun a ↦ f (g ∆ a)) := by rfl

@[simp] theorem flip_core (m : Subsets I → Bool) (p : Point I) :
    flip m (core p) = core p := by rfl

@[simp] theorem flip_leaf (m : Subsets I → Bool) (p : Point I) (b : Bool) :
    flip m (leaf p b) = leaf p (b ^^ m p.set) := by rfl

@[simp] theorem flip_pick (m f : Subsets I → Bool) :
    flip m (pick f) = pick (fun a ↦ f a ^^ m a) := by rfl

end TopologyByExample.FiniteSubsetOrder.LeafPairs
