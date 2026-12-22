/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianIdeals
public import TopologyByExample.Theorems.FiniteDimensionTorsion
import all TopologyByExample.Theorems.PathRefinement
import all TopologyByExample.Theorems.DimensionSheets
import TopologyByExample.Theorems.LeafBundle001
import TopologyByExample.Theorems.HomologyPairs

/-!
# Torsion in the fundamental groups of aspherical spaces

A finite open cover by simply connected subspaces provides a finite family
of equivariant charts on each path cover. The periodic chain obstruction then
excludes torsion. In an Artinian space the ultraconnected open cover supplies
such a family, even when the space is noncompact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

open CWComplexes LocalOrderCover

universe u

variable {X : Type u} [TopologicalSpace X]

namespace CWComplexes.CyclicChains

variable {m : ℕ} {U : Fin m → Set X}

/-- A finite simply connected cover supplies a bounded family of equivariant
sheet labels on the path cover of each refined component. -/
theorem sheets_of_simple_cover (ho : ∀ i, IsOpen (U i)) (hc : ∀ z, ∃ i, z ∈ U i)
    (hs : ∀ i, SimplyConnectedSpace (U i)) {x : X} (y : Layer x)
    (H : Subgroup (FundamentalGroup (Layer x) y)ᵐᵒᵖ) :
    ∃ C : SheetCover (PathCover y) H m, ∀ e, ∃ i, e ∈ C.U i := by
  classical
  let V (i : Fin m) := down x ⁻¹' U i
  have hv (i) : IsOpen (V i) := (ho i).preimage (down x).continuous
  choose c hl he using fun i ↦ PathCover.local_coords y (hv i) (fun p q hp hq ↦
    layer_homotopic (FreeCharts.parallel (S := U i) _ _ hp hq))
  obtain ⟨q, hq⟩ := CoverSheetColour.coefficient H
  let W (i) := (PathCover.proj (x := y)) ⁻¹' V i
  refine ⟨⟨m, W, fun i ↦ q ∘ c i,
    fun i ↦ (hv i).preimage PathCover.continuous_proj, ?_, ?_, ?_, ?_⟩,
      fun e ↦ hc (down x e.proj)⟩
  · intro e
    exact (ncard_le_card _).trans (by simp only [Nat.card_fin, Nat.le_succ])
  · exact fun _ _ _ ↦ Iff.rfl
  · intro i h e hx
    change q (c i (h.val • e)) = h * q (c i e)
    rw [he i _ hx, hq]
  · intro i S hS hSU a ha b hb
    have : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
    have hconst : IsLocallyConstant (fun z : S ↦ c i z.val) := by
      apply (IsLocallyConstant.iff_eventually_eq _).mpr
      exact fun z ↦ continuous_subtypeVal.continuousAt.eventually (hl i _ (hSU z.property))
    exact congrArg q (hconst.apply_eq_of_preconnectedSpace ⟨a, ha⟩ ⟨b, hb⟩)

/-- An aspherical space covered by finitely many simply connected open sets
has torsion-free fundamental groups. -/
theorem torsionFree_of_simple_cover [AsphericalSpace X] (ho : ∀ i, IsOpen (U i))
    (hc : ∀ z, ∃ i, z ∈ U i) (hs : ∀ i, SimplyConnectedSpace (U i)) :
    TorsionFreeFundamentalGroupSpace X := by
  apply torsionFree_of_layers
  intro x
  have ht : SemilocallySimple (Layer x) := by
    intro y
    obtain ⟨i, hi⟩ := hc (down x y)
    refine ⟨_, (ho i).preimage (down x).continuous, hi, ?_⟩
    intro a b p q hp hq
    exact layer_homotopic (FreeCharts.parallel (S := U i) _ _ hp hq)
  apply torsionFree_of_acyclic_cover ht
  intro y hy
  refine no_finite_action_of_supports (E := PathCover y) (n := m) ?_ ⟨y, .refl y⟩
  intro H _
  obtain ⟨C, hC⟩ := sheets_of_simple_cover ho hc hs y H
  exact ⟨C, fun _ _ s _ t ↦ hC (s t)⟩

end CWComplexes.CyclicChains

/-- Fundamental groups of aspherical Artinian spaces are torsion-free. -/
theorem ArtinianSpace.torsionFree [ArtinianSpace X] [AsphericalSpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨m, U, ho, hc, hn, hu, -⟩ := ArtinianSpace.irredundant_cover (X := X)
  refine CyclicChains.torsionFree_of_simple_cover ho hc fun i ↦ ?_
  have := ArtinianSpace.alexandrov (X := X)
  have := (hn i).to_subtype
  have := hu i
  exact LocalHomotopy.simplyConnected_of_weak LocalHomotopy.weak_of_ultraconnected

end TopologyByExample
