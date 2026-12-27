/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.TinyBundle040
import TopologyByExample.Theorems.LocallyCountableCube
import TopologyByExample.OpenProblems.Resolved.SmallSSpaces

/-!
# A hereditarily separable deleted plank

Starting with a regular hereditarily separable non-Lindelöf space, extract a
locally countable zero-dimensional subspace and adjoin a non-Gδ point to a
Boolean cube image. Cross the resulting space with a convergent sequence
and delete the corner above the new point. The plank is still hereditarily
separable and zero-dimensional, and fails both normality and countable
paracompactness.

Conversely, a regular hereditarily separable space failing any of normality,
perfect normality or countable paracompactness has a non-Lindelöf subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SmallSSpaces

open FrontierMined

private theorem hs_adjoin {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [HereditarilySeparableSpace X] {p : Y} {g : X → Y} (hg : Continuous g)
    (hc : ∀ y : Y, y = p ∨ y ∈ range g) : HereditarilySeparableSpace Y := by
  refine hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ ?_
  obtain ⟨D, hd, hdc, hcl⟩ := HereditarilySeparableSpace.exists_countable_subset_closure (g ⁻¹' S)
  refine ⟨g '' D ∪ ({p} ∩ S), union_subset (image_subset_iff.mpr hd) inter_subset_right,
    (hdc.image _).union ((countable_singleton p).mono inter_subset_left), fun y hy ↦ ?_⟩
  rcases hc y with rfl | ⟨x, rfl⟩
  · exact subset_closure (Or.inr ⟨rfl, hy⟩)
  · exact closure_mono subset_union_left
      (image_closure_subset_closure_image hg (mem_image_of_mem _ (hcl (show x ∈ g ⁻¹' S from hy))))

/-- The image with its new point is a Lindelöf hereditarily separable space. -/
public theorem pointed_of_op7156 (h : Curated100Frontier7156) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : T1Space Y) (_ : ZeroDimensionalSpace Y)
      (_ : LindelofSpace Y) (_ : HereditarilySeparableSpace Y) (p : Y),
      ∀ N : ℕ → Set Y, (∀ n, N n ∈ 𝓝 p) → ∃ y, y ≠ p ∧ ∀ n, y ∈ N n := by
  obtain ⟨X, t, hs, hc, hz, hu, -⟩ := small_of_op7156 h
  obtain ⟨Y, t', ht, hz', hl, p, g, hg, hcov, hp⟩ := exists_nonGdelta_cube_image hc.out
  exact ⟨Y, t', ht, hz', hl, hs_adjoin hg hcov, p, hp⟩

private theorem plank (h : Curated100Frontier7156) :
    ∃ (X : Type) (_ : TopologicalSpace X), HereditarilySeparableSpace X ∧
      ZeroDimensionalSpace X ∧ ¬ NormalSpace X ∧ ¬ CountablyParacompactSpace X := by
  obtain ⟨Y, t, ht, hz, hl, hs, p, hp⟩ := pointed_of_op7156 h
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  have : HereditarilySeparableSpace (Y × OnePoint ℕ) :=
    CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right
  let D : Set (Y × OnePoint ℕ) := {(p, OnePoint.infty)}ᶜ
  exact ⟨D, inferInstance, HereditarilySeparableSpace.subtype D,
    zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal,
    not_normalSpace_and_not_countablyParacompactSpace_compl_singleton_prod hp
      OnePoint.coe_injective (fun n ↦ OnePoint.coe_ne_infty n) TychonoffPlank.tendsto_coe_nat_infty⟩

/-- A regular hereditarily separable space which fails perfect normality contains
a non-Lindelöf subspace. -/
public theorem of_not_perfectlyNormal {X : Type} [TopologicalSpace X]
    [HereditarilySeparableSpace X] [RegularSpace X] (h : ¬ PerfectlyNormalSpace X) :
    Curated100Frontier7156 := by
  by_contra hn
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_forall_lindelofSpace fun S ↦
      Classical.byContradiction fun hs ↦ hn
        ⟨S, inferInstance, HereditarilySeparableSpace.subtype S, inferInstance, hs⟩
  exact h perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

private theorem of_not_countablyParacompact {X : Type} [TopologicalSpace X]
    [HereditarilySeparableSpace X] [RegularSpace X] (h : ¬ CountablyParacompactSpace X) :
    Curated100Frontier7156 := by
  refine ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ h ?_⟩
  have : ParacompactSpace X := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact CountablyParacompactSpace.of_paracompactSpace

/-- Failure of normality with a clopen basis. -/
public theorem op8114_iff_op7156 : Curated100Frontier8114 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hs, hz, hn⟩
    exact ⟨X, t, hs, inferInstance, fun _ ↦ hn inferInstance⟩
  · intro h
    obtain ⟨X, t, hs, hz, hn, -⟩ := plank h
    exact ⟨X, t, hs, hz, hn⟩

/-- Failure of normality with complete regularity. -/
public theorem op7982_iff_op7156 : Curated100Frontier7982 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hr, hs, hn⟩
    exact ⟨X, t, hs, inferInstance, fun _ ↦ hn inferInstance⟩
  · intro h
    obtain ⟨X, t, hs, hz, hn, -⟩ := plank h
    exact ⟨X, t, inferInstance, hs, hn⟩

/-- Failure of normality with regularity. -/
public theorem op8443_iff_op7156 : Curated100Frontier8443 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hs, hr, hn⟩
    exact ⟨X, t, hs, hr, fun _ ↦ hn inferInstance⟩
  · intro h
    obtain ⟨X, t, hs, hz, hn, -⟩ := plank h
    exact ⟨X, t, hs, inferInstance, hn⟩

/-- Failure of perfect normality with a clopen basis. -/
public theorem op8626_iff_op7156 : Curated100Frontier8626 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hs, hz, hn⟩
    exact of_not_perfectlyNormal hn
  · intro h
    obtain ⟨X, t, hs, hz, hn, -⟩ := plank h
    exact ⟨X, t, hs, hz, fun _ ↦ hn inferInstance⟩

/-- Failure of perfect normality with complete regularity. -/
public theorem op7690_iff_op7156 : Curated100Frontier7690 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hr, hs, hn⟩
    exact of_not_perfectlyNormal hn
  · intro h
    obtain ⟨X, t, hs, hz, hn, -⟩ := plank h
    exact ⟨X, t, inferInstance, hs, fun _ ↦ hn inferInstance⟩

/-- Failure of perfect normality with regularity. -/
public theorem op7657_iff_op7156 : Curated100Frontier7657 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hs, hr, hn⟩
    exact of_not_perfectlyNormal hn
  · intro h
    obtain ⟨X, t, hs, hz, hn, -⟩ := plank h
    exact ⟨X, t, hs, inferInstance, fun _ ↦ hn inferInstance⟩

/-- Failure of countable paracompactness with a clopen basis. -/
public theorem op7939_iff_op7156 : Curated100Frontier7939 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hs, hz, hn⟩
    exact of_not_countablyParacompact hn
  · intro h
    obtain ⟨X, t, hs, hz, -, hn⟩ := plank h
    exact ⟨X, t, hs, hz, hn⟩

/-- Failure of countable paracompactness with complete regularity. -/
public theorem op7708_iff_op7156 : Curated100Frontier7708 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hr, hs, hn⟩
    exact of_not_countablyParacompact hn
  · intro h
    obtain ⟨X, t, hs, hz, -, hn⟩ := plank h
    exact ⟨X, t, inferInstance, hs, hn⟩

/-- Failure of countable paracompactness with regularity. -/
public theorem op8252_iff_op7156 : Curated100Frontier8252 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hs, hr, hn⟩
    exact of_not_countablyParacompact hn
  · intro h
    obtain ⟨X, t, hs, hz, -, hn⟩ := plank h
    exact ⟨X, t, hs, inferInstance, hn⟩

end TopologyByExample.OpenProblems.Resolved.SmallSSpaces
