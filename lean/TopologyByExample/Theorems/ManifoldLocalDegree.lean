/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ManifoldHomologyRank
public import TopologyByExample.Theorems.HomeomorphicOver
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Local homeomorphisms over one open set and the top homology map

Suppose a map from a connected manifold is a homeomorphism over one
nonempty open set. Comparing the two covers obtained by adding a
punctured complement proves injectivity in top homology. For a compact
domain and a connected manifold target of the same dimension the map
must be onto, by applying the result over the field of two elements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function

namespace TopologyByExample.HomeomorphicOver

open LocalModels Fundamental

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
  [ConnectedSpace X] [T1Space Y] {p : C(X, Y)} {U : Set Y} {n : ℕ}
  (h : HomeomorphicOver p U) (hu : IsOpen U) (hne : U.Nonempty) (hn : 1 ≤ n)
  (hx : ∀ x : X, At x (Fin (n + 1) → ℝ))

include h hu hne hn hx

/-- A map from a connected manifold which is a homeomorphism over a
nonempty open set induces an injection on top homology. -/
theorem injective_top (F : Type) [Field F] :
    Injective (singularHomologyMap F p (n + 1)) := by
  obtain ⟨y, hy⟩ := hne
  obtain ⟨x, he⟩ := h.fiber hy
  have hc : U ∪ ({y}ᶜ : Set Y) = univ := by grind
  have : Subsingleton (SingularHomology F (p ⁻¹' {y}ᶜ) (n + 1)) := by
    rw [preimage_compl, he]
    exact punctured_top F hn hx x
  exact h.injective F hu isClosed_singleton.isOpen_compl hc n (injective_of_subsingleton _)

/-- If the source has a top class and the target has a top line, then the
map on top homology is an isomorphism. -/
theorem bijective_top (F : Type) [Field F] [Nontrivial (SingularHomology F X (n + 1))]
    (hy : Module.finrank F (SingularHomology F Y (n + 1)) = 1) :
    Bijective (singularHomologyMap F p (n + 1)) := by
  have hi := h.injective_top hu hne hn hx F
  refine ⟨hi, surjective_of_ne_zero_of_finrank_eq_one hy (f :=
    (singularHomologyMap F p (n + 1)).hom) ?_⟩
  obtain ⟨z, hz⟩ := exists_ne (0 : SingularHomology F X (n + 1))
  intro e
  exact hz (hi (show (singularHomologyMap F p (n + 1)).hom z =
    (singularHomologyMap F p (n + 1)).hom 0 by rw [e]; rfl))

omit [T1Space Y] in
/-- A top class in the source suffices when the target is a connected
manifold of the same dimension. -/
theorem manifold_bijective [T2Space Y] [ConnectedSpace Y]
    (hy : ∀ y : Y, At y (Fin (n + 1) → ℝ))
    (F : Type) [Field F] [Nontrivial (SingularHomology F X (n + 1))] :
    Bijective (singularHomologyMap F p (n + 1)) := by
  have := (h.injective_top hu hne hn hx F).nontrivial
  obtain ⟨e⟩ := top_line F hn hy
  exact h.bijective_top hu hne hn hx F (e.finrank_eq.trans (Module.finrank_self F))

omit [T1Space Y] in
/-- A map from a compact connected manifold to a connected manifold of
the same dimension is onto if it is a homeomorphism over one nonempty
open set. -/
theorem onto [CompactSpace X] [T2Space Y] [ConnectedSpace Y]
    (hy : ∀ y : Y, At y (Fin (n + 1) → ℝ)) : Surjective p := by
  intro y
  by_contra hmiss
  let q : C(X, ({y}ᶜ : Set Y)) :=
    ⟨fun x ↦ ⟨p x, fun he ↦ hmiss ⟨x, he⟩⟩, p.continuous.subtype_mk _⟩
  have hp : p = (mvInclUToX ({y}ᶜ : Set Y)).comp q := rfl
  have := modTwo_top hn hx
  have hi := h.injective_top hu hne hn hx (ZMod 2)
  rw [hp, singularHomologyMap_comp] at hi
  obtain ⟨z, hz⟩ := exists_ne (0 : SingularHomology (ZMod 2) X (n + 1))
  have zero := (punctured_top (ZMod 2) hn hy y).elim
    (singularHomologyMap (ZMod 2) q (n + 1) z)
    (singularHomologyMap (ZMod 2) q (n + 1) 0)
  exact hz (hi (congrArg (singularHomologyMap (ZMod 2)
    (mvInclUToX ({y}ᶜ : Set Y)) (n + 1)) zero))

end TopologyByExample.HomeomorphicOver
