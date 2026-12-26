/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic.TypeStar

/-!
# Closed embeddings into H-closed spaces

A dense set can be declared open in a compact Hausdorff space without
losing H-closedness. Apply this to the complement of the canonical copy
of a Tychonoff space at the limit level in the product of its Stone–Čech
compactification with a convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology OnePoint

namespace TopologyByExample

/-- A refinement of the product of the Stone–Čech space with a convergent sequence. -/
structure HClosedEnvelope (X : Type*) [TopologicalSpace X] where
  /-- The underlying pair. -/
  val : StoneCech X × OnePoint ℕ

namespace HClosedEnvelope

variable {X : Type*} [TopologicalSpace X]

/-- The canonical map into the limit level. -/
def base (x : X) : HClosedEnvelope X := ⟨stoneCechUnit x, ∞⟩

/-- The complement of the image is made open. -/
def outside (X : Type*) [TopologicalSpace X] : Set (HClosedEnvelope X) :=
  (range base)ᶜ

instance : TopologicalSpace (HClosedEnvelope X) where
  IsOpen W := ∀ x ∈ W, ∃ U : Set (StoneCech X × OnePoint ℕ), IsOpen U ∧ x.val ∈ U ∧
    ∀ y : HClosedEnvelope X, y.val ∈ U → (x ∈ outside X → y ∈ outside X) → y ∈ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hv hw x hx := by
    obtain ⟨A, ha, hxA, hs⟩ := hv x hx.1
    obtain ⟨B, hb, hxB, ht⟩ := hw x hx.2
    exact ⟨A ∩ B, ha.inter hb, ⟨hxA, hxB⟩, fun y hy ho ↦ ⟨hs y hy.1 ho, ht y hy.2 ho⟩⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hx
    obtain ⟨U, ho, hu, hs⟩ := h W hw x hm
    exact ⟨U, ho, hu, fun y hy he ↦ mem_sUnion.mpr ⟨W, hw, hs y hy he⟩⟩

/-- The original product topology is coarser. -/
theorem continuous_val : Continuous (val : HClosedEnvelope X → _) :=
  continuous_def.mpr fun U ho _ hx ↦ ⟨U, ho, hx, fun _ hy _ ↦ hy⟩

instance : T2Space (HClosedEnvelope X) :=
  T2Space.of_injective_continuous (fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h) continuous_val

private theorem outside_inter {U : Set (StoneCech X × OnePoint ℕ)}
    (h : IsOpen U) (hn : U.Nonempty) : ∃ z : HClosedEnvelope X, z.val ∈ U ∧ z ∈ outside X := by
  obtain ⟨⟨x, t⟩, hx⟩ := hn
  have ho : IsOpen ((fun t : OnePoint ℕ ↦ (x, t)) ⁻¹' U) :=
    h.preimage (continuous_const.prodMk continuous_id)
  have hd : Dense (range ((↑) : ℕ → OnePoint ℕ)) := OnePoint.denseRange_coe
  obtain ⟨s, hs, n, rfl⟩ := hd.inter_open_nonempty _ ho ⟨t, hx⟩
  refine ⟨mk (x, n), hs, ?_⟩
  rintro ⟨y, hy⟩
  exact OnePoint.coe_ne_infty n (congrArg (fun z ↦ z.val.2) hy.symm)

/-- Finitely many original product neighbourhoods cover, and their traces on the
dense open complement already have dense union in the refinement. -/
theorem hClosed : HClosedSpace (HClosedEnvelope X) := by
  classical
  refine ⟨inferInstance, QuasiHClosedSpace.iff_dense.mpr fun 𝒰 ho hc ↦ ?_⟩
  choose W hw hx using fun x : StoneCech X × OnePoint ℕ ↦
    mem_sUnion.mp (hc.symm ▸ mem_univ (mk x) : mk x ∈ ⋃₀ 𝒰)
  choose V hv hm hs using fun x ↦ ho (W x) (hw x) _ (hx x)
  obtain ⟨s, ht⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨s.image W, ?_, dense_iff_inter_open.mpr ?_⟩
  · intro U hu
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hu
    exact hw x
  rintro U hu ⟨z, hz⟩
  obtain ⟨A, ha, hza, hsub⟩ := hu z hz
  obtain ⟨y, hy, he⟩ := outside_inter ha ⟨z.val, hza⟩
  obtain ⟨x, hsx, hyx⟩ := mem_iUnion₂.mp (ht (mem_univ y.val))
  exact ⟨y, hsub _ hy (fun _ ↦ he), mem_iUnion₂.mpr
    ⟨W x, Finset.mem_image_of_mem _ hsx, hs x _ hyx (fun _ ↦ he)⟩⟩

/-- The map to the limit level stays continuous. -/
theorem continuous_base : Continuous (base : X → HClosedEnvelope X) := by
  refine continuous_def.mpr fun W hw ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hm, hs⟩ := hw _ hx
  have hc : Continuous (fun x : X ↦ (stoneCechUnit x, (∞ : OnePoint ℕ))) :=
    continuous_stoneCechUnit.prodMk continuous_const
  exact Filter.mem_of_superset ((hu.preimage hc).mem_nhds hm) fun y hy ↦
    hs _ hy (fun he ↦ (he (mem_range_self x)).elim)

/-- Every Tychonoff space occurs as a closed subspace. -/
theorem closed_base [T35Space X] : IsClosedEmbedding (base : X → HClosedEnvelope X) where
  toIsEmbedding := IsEmbedding.of_comp continuous_base (continuous_fst.comp continuous_val)
    isEmbedding_stoneCechUnit
  isClosed_range := isOpen_compl_iff.mp fun _ hx ↦
    ⟨univ, isOpen_univ, trivial, fun _ _ he ↦ he hx⟩

/-- The envelope reflects countable metacompactness on Tychonoff spaces. -/
theorem countablyMetacompact (ht : CompletelyRegularSpace X ∧ T2Space X)
    (h : CountablyMetacompactSpace (HClosedEnvelope X)) : CountablyMetacompactSpace X := by
  obtain ⟨_, _⟩ := ht
  let : T35Space X := {}
  exact closed_base.countablyMetacompactSpace

end HClosedEnvelope
end TopologyByExample
