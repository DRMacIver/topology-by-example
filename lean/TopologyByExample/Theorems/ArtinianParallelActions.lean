/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianLineActions
public import TopologyByExample.Theorems.ArtinianInitialChainsProduct
import Mathlib.Tactic.TypeStar

/-!
# Symmetries above parallel initial chains

When both factors are connected, a symmetry preserving vertical
lines acts separately on the two coordinates. Over a disconnected
base even one nonidentity fibre symmetry gives point stabilizers
by restriction to clopen sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RigidChainProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disconnected first factor and a nonrigid second factor give a
nonidentity symmetry fixing any specified point of the product. -/
theorem stabilizers_of_disconnected :
    PreconnectedSpace X ∨ RigidSpace Y ∨ Stabilizers (X × Y) := by
  classical
  by_cases hd : PreconnectedSpace X
  · exact Or.inl hd
  by_cases hr : RigidSpace Y
  · exact Or.inr (Or.inl hr)
  right
  right
  rintro ⟨x, y⟩
  rw [preconnectedSpace_iff_clopen] at hd
  push Not at hd
  obtain ⟨S, hs, hn, hp⟩ := hd
  obtain ⟨U, hu, hx, z, hz⟩ : ∃ U : Set X, IsClopen U ∧ x ∉ U ∧ U.Nonempty := by
    by_cases h : x ∈ S
    · exact ⟨Sᶜ, hs.compl, fun he ↦ he h, (ne_univ_iff_exists_notMem S).mp hp⟩
    exact ⟨S, hs, h, hn⟩
  obtain ⟨g, hg⟩ : ∃ g : Y ≃ₜ Y, g ≠ Homeomorph.refl Y :=
    not_forall.mp (fun h ↦ hr ⟨h⟩)
  let f (u : Y ≃ₜ Y) (p : X × Y) := if p.1 ∈ U then (p.1, u p.2) else p
  have hc (u : Y ≃ₜ Y) : Continuous (f u) := by
    refine Continuous.if (fun p h ↦ ?_) (continuous_fst.prodMk (u.continuous.comp continuous_snd))
      continuous_id
    change p ∈ frontier (Prod.fst ⁻¹' U) at h
    rw [(hu.preimage continuous_fst).frontier_eq] at h
    exact h.elim
  let e : X × Y ≃ₜ X × Y := {
    toFun := f g
    invFun := f g.symm
    left_inv := fun p ↦ by by_cases h : p.1 ∈ U <;> simp [f, h]
    right_inv := fun p ↦ by by_cases h : p.1 ∈ U <;> simp [f, h]
    continuous_toFun := hc g
    continuous_invFun := hc g.symm }
  refine ⟨e, ite_eq_right hx, fun he ↦ hg (Homeomorph.ext fun t ↦ ?_)⟩
  have h := congrArg (fun d : X × Y ≃ₜ X × Y ↦ (d (z, t)).2) he
  change (f g (z, t)).2 = t at h
  simpa [f, hz] using h

/-- When the first factor is connected, preserving vertical lines also
reflects nontrivial point stabilizers to one of the factors. -/
theorem PreservesLines.stabilizers_of_connected [AlexandrovDiscrete X] [PreconnectedSpace X]
    [ArtinianSpace Y] [T0Space Y] (s : PreservesLines X Y) (h : Stabilizers (X × Y)) :
    Stabilizers X ∨ Stabilizers Y := by
  by_cases hx : Stabilizers X
  · exact Or.inl hx
  right
  obtain ⟨x, h₁⟩ := not_forall.mp hx
  intro y
  obtain ⟨e, he, hn⟩ := h (x, y)
  let f := baseOfLines s e y
  have hf : f = Homeomorph.refl X := by
    by_contra hne
    exact h₁ ⟨f, congrArg Prod.fst he, hne⟩
  let g := fibreOfLines s e x y
  refine ⟨g, congrArg Prod.snd he, fun hg ↦ hn (Homeomorph.ext ?_)⟩
  rintro ⟨a, b⟩
  exact Prod.ext ((s e a b y).trans (DFunLike.congr_fun hf a))
    (((s.locallyConstant e b).apply_eq_of_preconnectedSpace a x).trans (DFunLike.congr_fun hg b))

end TopologyByExample.RigidChainProduct

namespace TopologyByExample.InitialChains

open RigidChainProduct

/-- Group properties in a product with a long chain above each minimum. -/
theorem actions {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Finite X] [T0Space X] [ArtinianSpace Y] [T0Space Y] [ConnectedSpace Y]
    (h : InitialChains Y (Nat.card X)) :
    (HomeomorphismFixedPointProperty X → HomeomorphismFixedPointProperty Y →
      HomeomorphismFixedPointProperty (X × Y)) ∧
    (RigidSpace X → RigidSpace Y → RigidSpace (X × Y)) ∧
    (RigidSpace Y → Stabilizers (X × Y) → Stabilizers X) ∧
    (FiniteHomeomorphismGroup X → FiniteHomeomorphismGroup Y →
      FiniteHomeomorphismGroup (X × Y)) ∧
    (PreconnectedSpace X → Stabilizers (X × Y) → Stabilizers X ∨ Stabilizers Y) ∧
    (AbelianHomeomorphismGroup X → AbelianHomeomorphismGroup Y →
      PreconnectedSpace X ∨ RigidSpace X ∨ RigidSpace Y → AbelianHomeomorphismGroup (X × Y)) ∧
    (TorsionHomeomorphismGroup X → TorsionHomeomorphismGroup Y →
      TorsionHomeomorphismGroup (X × Y)) := by
  have s := preserves h
  exact ⟨fun _ _ ↦ s.fixed, fun _ _ ↦ s.rigid, fun _ ↦ s.stabilizers,
    fun _ _ ↦ s.finite, fun _ ↦ s.stabilizers_of_connected,
    fun _ _ ↦ s.abelian, fun _ _ ↦ s.torsion⟩

end TopologyByExample.InitialChains
