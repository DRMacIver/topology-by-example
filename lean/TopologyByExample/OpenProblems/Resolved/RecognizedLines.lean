/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RigidMaps
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Topologies that remember the rigid system of lines

Suppose that a topology on the points of the rigid system of lines has the following properties. All
lines are closed, and an infinite closed subset of a line is the whole line; every infinite closed
set that equals each of its infinite closed subsets is a line; translations are continuous. Then
homeomorphisms respect lines, so they are the translations. The space is uniquely homogeneous and
bihomogeneous, and every homeomorphism is an involution.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Resolved.RigidLines

/-- Lines are the minimal infinite closed sets, and translations are continuous. -/
structure Remembers (τ : TopologicalSpace Pt) : Prop where
  /-- Lines are closed. -/
  isClosed : ∀ L, IsLine L → IsClosed L
  /-- Closed subsets of lines are finite or everything. -/
  minimal : ∀ L, IsLine L → ∀ B ⊆ L, IsClosed B → B.Infinite → B = L
  /-- There are no other minimal infinite closed sets. -/
  isLine : ∀ A : Set Pt, IsClosed A → A.Infinite → (∀ B ⊆ A, IsClosed B → B.Infinite → B = A) →
    IsLine A
  /-- Translations are continuous. -/
  continuous : ∀ a, Continuous (translate a)

namespace Remembers

private theorem image {τ : TopologicalSpace Pt} (h : Remembers τ)
    (e : Pt ≃ₜ Pt) {L : Set Pt} (hL : IsLine L) : IsLine (e '' L) := by
  refine h.isLine _ (e.isClosedMap _ (h.isClosed L hL)) (hL.infinite.image e.injective.injOn) ?_
  intro B hB hBc hBi
  have h1 : e ⁻¹' B = L := by
    refine h.minimal L hL _ ?_ (hBc.preimage e.continuous) (hBi.preimage ?_)
    · intro x hx
      obtain ⟨y, hy, hxy⟩ := hB hx
      exact e.injective hxy ▸ hy
    · exact fun x _ ↦ e.surjective x
  rw [← h1, e.image_preimage]

private theorem eq_translate {τ : TopologicalSpace Pt} (h : Remembers τ)
    (e : Pt ≃ₜ Pt) (x : Pt) : e x = translate (e zero) x :=
  Respects.eq_translate (α := e.toEquiv) (fun _ hL ↦ ⟨h.image e hL, h.image e.symm hL⟩) x

/-- Translations as homeomorphisms. -/
def shift {τ : TopologicalSpace Pt} (h : Remembers τ) (a : Pt) : Pt ≃ₜ Pt where
  toEquiv := translate a
  continuous_toFun := h.continuous a
  continuous_invFun := h.continuous a

private theorem exists_swap (x y : Pt) : ∃ a : Pt, translate a x = y ∧ translate a y = x :=
  ⟨translate y x, Subtype.ext (symmDiff_symmDiff_cancel_left x.val y.val),
    Subtype.ext (by
      change y.val ∆ (x.val ∆ y.val) = x.val
      rw [symmDiff_comm x.val, symmDiff_symmDiff_cancel_left])⟩

/-- Exactly one homeomorphism maps `x` to `y`. -/
theorem uniquelyHomogeneous {τ : TopologicalSpace Pt} (h : Remembers τ) :
    UniquelyHomogeneousSpace Pt := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨a, ha, -⟩ := exists_swap x y
  refine ⟨h.shift a, ha, fun e he ↦ Homeomorph.ext fun z ↦ ?_⟩
  have h1 : e zero = a := by
    refine Subtype.ext (symmDiff_right_injective x.val ?_)
    have h2 : translate (e zero) x = translate a x := by rw [← h.eq_translate, he, ha]
    exact congrArg Subtype.val h2
  rw [h.eq_translate e z, h1]
  rfl

/-- Any two points can be interchanged. -/
theorem bihomogeneous {τ : TopologicalSpace Pt} (h : Remembers τ) :
    BihomogeneousSpace Pt := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨a, h1, h2⟩ := exists_swap x y
  exact ⟨h.shift a, h1, h2⟩

/-- Every homeomorphism is an involution. -/
theorem torsion {τ : TopologicalSpace Pt} (h : Remembers τ) :
    TorsionHomeomorphismGroup Pt := by
  refine ⟨fun e ↦ ⟨2, by omega, funext fun x ↦ ?_⟩⟩
  change e (e x) = x
  rw [h.eq_translate e (e x), h.eq_translate e x]
  exact (translate (e zero)).left_inv x

end Remembers

/-- Every line contains an injective image of the Cantor set outside a given finite set. -/
theorem IsLine.exists_avoiding {L : Set Pt} (hL : IsLine L) {F : Set Pt} (hF : F.Finite) :
    ∃ g : (ℕ → Bool) → Pt, Function.Injective g ∧ ∀ c, g c ∈ L ∧ g c ∉ F := by
  obtain ⟨f, hf, h⟩ := hL.exists_injective
  have h1 : (f ⁻¹' F).Finite := hF.preimage hf.injOn
  have h2 : Cardinal.mk ((f ⁻¹' F)ᶜ : Set (ℕ → Bool)) = Cardinal.mk (ℕ → Bool) := by
    refine Cardinal.mk_compl_of_infinite _ (h1.lt_aleph0.trans_le ?_)
    exact Cardinal.aleph0_le_mk _
  obtain ⟨e⟩ := Cardinal.eq.mp h2.symm
  exact ⟨fun c ↦ f (e c), hf.comp (Subtype.val_injective.comp e.injective),
    fun c ↦ ⟨h _, (e c).property⟩⟩

end TopologyByExample.OpenProblems.Resolved.RigidLines
