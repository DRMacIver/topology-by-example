/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Pointwise
public import Mathlib.Topology.Algebra.Module.Basic

/-!
# Cyclic subrepresentations of isometric group actions

Continuity on the orbit of a single vector suffices to obtain
a strongly continuous action on its closed linear span.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Markov

universe u v w z

open scoped Oscillation.Strong

variable {𝕜 : Type v} [NormedField 𝕜] {E : Type w} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {G : Type u} [Group G] (π : G →* (E ≃ₗᵢ[𝕜] E))

/-- Restrict a linear isometry and its inverse to an invariant subspace. -/
def restrictIso (S : Submodule 𝕜 E) (h : ∀ g, MapsTo (π g) S S) (g : G) :
    S ≃ₗᵢ[𝕜] S where
  toFun x := ⟨π g x, h g x.property⟩
  invFun x := ⟨π g⁻¹ x, h g⁻¹ x.property⟩
  left_inv x := Subtype.ext (by change π g⁻¹ (π g x) = x.val; simp)
  right_inv x := Subtype.ext (by change π g (π g⁻¹ x) = x.val; simp)
  map_add' x y := Subtype.ext (map_add (π g) x.val y.val)
  map_smul' c x := Subtype.ext (map_smul (π g) c x.val)
  norm_map' x := (π g).norm_map x

/-- A representation on an invariant linear subspace. -/
def restrictRep (S : Submodule 𝕜 E) (h : ∀ g, MapsTo (π g) S S) : G →* (S ≃ₗᵢ[𝕜] S) where
  toFun := restrictIso π S h
  map_one' := by
    ext x
    change π 1 x.val = x.val
    simp
  map_mul' g k := by
    ext x
    change π (g * k) x.val = π g (π k x.val)
    rw [map_mul]
    rfl

variable (v : E)

/-- The closed linear span of the orbit. -/
def cyclic : Submodule 𝕜 E :=
  (Submodule.span 𝕜 (range fun g ↦ π g v)).topologicalClosure

instance [CompleteSpace E] : CompleteSpace (cyclic π v) :=
  (Submodule.isClosed_topologicalClosure _).completeSpace_coe

theorem cyclic_invariant (g : G) : MapsTo (π g) (cyclic π v) (cyclic π v) := by
  apply MapsTo.closure _ (π g).continuous
  intro x hx
  change x ∈ Submodule.span 𝕜 (range fun k ↦ π k v) at hx
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨k, rfl⟩ := hx
    exact Submodule.subset_span ⟨g * k, by dsimp only; rw [map_mul]; rfl⟩
  | zero => simp
  | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | smul c x _ hx => rw [map_smul]; exact Submodule.smul_mem _ c hx

/-- A cyclic representation with a specified cyclic vector. -/
def cyclicRep : G →* (cyclic π v ≃ₗᵢ[𝕜] cyclic π v) :=
  restrictRep π _ (cyclic_invariant π v)

/-- The generating vector in its cyclic subspace. -/
def generator : cyclic π v :=
  ⟨v, subset_closure (Submodule.subset_span ⟨1, by simp⟩)⟩

theorem cyclic_dense :
    Dense (Submodule.span 𝕜 (range fun g ↦ cyclicRep π v g (generator π v)) :
      Set (cyclic π v)) := by
  intro x
  apply closure_subtype.mpr
  let A := range fun g ↦ cyclicRep π v g (generator π v)
  change x.val ∈ closure (↑((Submodule.span 𝕜 A).map (cyclic π v).subtype) : Set E)
  rw [Submodule.map_span]
  rw [← range_comp]
  exact x.property

theorem continuous_cyclicRep [TopologicalSpace G] [IsTopologicalGroup G]
    (h : Continuous fun g ↦ π g v) : Continuous (cyclicRep π v) := by
  refine continuous_iff_continuousAt.mpr fun g ↦
    Oscillation.Strong.tendsto_of_dense_span (cyclic_dense π v) ?_
  rintro _ ⟨k, rfl⟩
  apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
  have hc : Continuous fun a ↦ π a (π k v) := by
    have haux : Continuous fun a ↦ π (a * k) v :=
      h.comp (continuous_id.mul (continuous_const (y := k)))
    simp only [map_mul] at haux
    exact haux
  exact hc.tendsto g

end TopologyByExample.Banach.Markov
