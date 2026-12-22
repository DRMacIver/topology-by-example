/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.Sweep30Part02
public import TopologyByExample.Theorems.CountablyCompactJones
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# A dense countably compact convex subset of the continuum cube, and its product with the cube

The set `TopologyByExample.DenseConvexSet` is the smallest convex subset of the continuum cube
`[0, 1] ^ [0, 1]` that contains a fixed countable dense set and is closed under limits of sequences
along a fixed free ultrafilter. It is separable and countably compact, and it is a proper subset
since it has at most `𝔠` points. This file adds that it is dense, path connected and locally path
connected, and that its product with the cube is not normal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

namespace TopologyByExample

/-- The smallest convex subset of the continuum cube that contains a fixed countable dense set and
is closed under limits of sequences along a fixed free ultrafilter. -/
abbrev DenseConvexSet : Type := PCompactConvex

namespace DenseConvexCubeProduct

theorem pStage_eq' (α : OmegaOne) :
    pStage α = closeStep (⋃ β : {β : OmegaOne // β < α}, pStage β.val) :=
  WellFoundedLT.fix_eq _ α

instance instNonempty : Nonempty DenseConvexSet := by
  have := ContinuumCube.separableSpace
  obtain ⟨f, hf⟩ : baseDense.Nonempty :=
    (ContinuumCube.separableSpace.exists_countable_dense).choose_spec.2.nonempty
  exact ⟨⟨f, ⊥, by rw [pStage_eq']; exact .inl (.inl (.inl hf))⟩⟩

/-- The convex set is dense in the cube. -/
theorem denseRange_val : DenseRange (Subtype.val : DenseConvexSet → ContinuumCube) :=
  (ContinuumCube.separableSpace.exists_countable_dense).choose_spec.2.mono fun f hf ↦
    ⟨⟨f, ⊥, by rw [pStage_eq']; exact .inl (.inl (.inl hf))⟩, rfl⟩

/-- The convex set is not the whole cube. -/
theorem exists_notMem : ∃ q : ContinuumCube, ∀ x : DenseConvexSet, x.val ≠ q := by
  by_contra! h
  have he : IsHomeomorph (Subtype.val : DenseConvexSet → ContinuumCube) :=
    (IsEmbedding.subtypeVal.toHomeomorphOfSurjective h).isHomeomorph
  have := ContinuumCube.compactSpace
  exact PCompactConvex.not_compactSpace he.isClosedEmbedding.compactSpace

/-- A point of the cube outside the convex set. -/
def missing : ContinuumCube := exists_notMem.choose

theorem val_ne_missing (x : DenseConvexSet) : x.val ≠ missing := exists_notMem.choose_spec x

/-- The real functions that are points of the convex set. -/
def realSet : Set (unitInterval → ℝ) :=
  range fun (x : DenseConvexSet) (r : unitInterval) ↦ (x.val r : ℝ)

/-- These functions form a convex set. -/
theorem convex_realSet : Convex ℝ realSet := by
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ a b ha hb hab
  obtain ⟨α₁, hα₁⟩ := x.property
  obtain ⟨α₂, hα₂⟩ := y.property
  let t : unitInterval := ⟨b, hb, by linarith⟩
  refine ⟨⟨convexComb t x.val y.val, Order.succ (max α₁ α₂), ?_⟩, ?_⟩
  · rw [pStage_eq']
    exact .inl (.inr ⟨(t,
      ⟨x.val, mem_iUnion.2 ⟨⟨α₁, (le_max_left _ _).trans_lt (Order.lt_succ _)⟩, hα₁⟩⟩,
      ⟨y.val, mem_iUnion.2 ⟨⟨α₂, (le_max_right _ _).trans_lt (Order.lt_succ _)⟩, hα₂⟩⟩), rfl⟩)
  · funext r
    change (1 - b) * (x.val r : ℝ) + b * (y.val r : ℝ) = a * (x.val r : ℝ) + b * (y.val r : ℝ)
    rw [← hab]
    ring

/-- The convex set is homeomorphic to the set of real functions. -/
def homeomorphRealSet : DenseConvexSet ≃ₜ realSet :=
  IsEmbedding.toHomeomorph (f := fun (x : DenseConvexSet) (r : unitInterval) ↦ (x.val r : ℝ)) <|
    IsEmbedding.comp (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal) IsEmbedding.subtypeVal

instance instPathConnectedSpace : PathConnectedSpace DenseConvexSet := by
  have : PathConnectedSpace realSet := isPathConnected_iff_pathConnectedSpace.1
    (convex_realSet.isPathConnected (range_nonempty _))
  exact homeomorphRealSet.symm.surjective.pathConnectedSpace homeomorphRealSet.symm.continuous

instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace DenseConvexSet :=
  have : LocallyPathConnectedSpace realSet := convex_realSet.locallyPathConnectedSpace
  homeomorphRealSet.isOpenEmbedding.locallyPathConnectedSpace

instance instCountablyCompactSpace : CountablyCompactSpace DenseConvexSet :=
  PCompactConvex.countablyCompactSpace

instance instSeparableSpace : SeparableSpace DenseConvexSet := PCompactConvex.separableSpace

/-- The cube is embedded in the real functions. -/
theorem isEmbedding_coe : IsEmbedding fun (f : ContinuumCube) (r : unitInterval) ↦ (f r : ℝ) :=
  IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal

/-- The cube is a convex set of real functions. -/
theorem convex_range_coe :
    Convex ℝ (range fun (f : ContinuumCube) (r : unitInterval) ↦ (f r : ℝ)) := by
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ a b ha hb hab
  refine ⟨convexComb ⟨b, hb, by linarith⟩ x y, funext fun r ↦ ?_⟩
  change (1 - b) * (x r : ℝ) + b * (y r : ℝ) = a * (x r : ℝ) + b * (y r : ℝ)
  rw [← hab]
  ring

instance instPathConnectedSpaceCube : PathConnectedSpace ContinuumCube := by
  have := isPathConnected_iff_pathConnectedSpace.1
    (convex_range_coe.isPathConnected ⟨_, mem_range_self fun _ ↦ 0⟩)
  exact isEmbedding_coe.toHomeomorph.symm.surjective.pathConnectedSpace
    isEmbedding_coe.toHomeomorph.symm.continuous

instance instLocallyPathConnectedSpaceCube : LocallyPathConnectedSpace ContinuumCube :=
  have := convex_range_coe.locallyPathConnectedSpace
  isEmbedding_coe.toHomeomorph.isOpenEmbedding.locallyPathConnectedSpace

instance instSeparableSpaceCube : SeparableSpace ContinuumCube := ContinuumCube.separableSpace

/-- The product of the convex set with the cube is countably compact. -/
instance instCountablyCompactSpaceProd : CountablyCompactSpace (DenseConvexSet × ContinuumCube) :=
  countablyCompactSpace_prod_of_compactSpace_right

/-- The product of the convex set with the cube is not sequentially compact. -/
theorem not_seqCompactSpace : ¬ SeqCompactSpace (DenseConvexSet × ContinuumCube) := fun _ ↦ by
  refine ContinuumCube.not_seqCompactSpace ((seqCompactSpace_iff _).2 ?_)
  rw [← range_eq_univ.2 (Prod.snd_surjective (α := DenseConvexSet)), ← image_univ]
  exact isSeqCompact_univ.image continuous_snd.seqContinuous

/-- The product of the convex set with the cube is not first countable. -/
theorem not_firstCountableTopology :
    ¬ FirstCountableTopology (DenseConvexSet × ContinuumCube) := fun _ ↦
  not_seqCompactSpace inferInstance

/-- No nonempty open subset of the cube is contained in the convex set, which has only `𝔠`
points. -/
theorem exists_notMem_of_isOpen {O : Set ContinuumCube} (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ g ∈ O, ∀ x : DenseConvexSet, x.val ≠ g := by
  classical
  by_contra! h
  obtain ⟨c, hc⟩ := hne
  obtain ⟨F, t, ht, hF⟩ := Filter.mem_pi'.1 (nhds_pi (a := c) ▸ hO.mem_nhds hc)
  let e (g : ContinuumCube) : ContinuumCube := fun r ↦ if r ∈ F then c r else g r
  have he (g : ContinuumCube) : e g ∈ O := hF fun r hr ↦ by
    have hr' : r ∈ F := hr
    simpa only [e, hr', ite_true] using mem_of_mem_nhds (ht r)
  choose x hx using fun g ↦ h (e g) (he g)
  have hinj : Function.Injective fun g : ContinuumCube ↦ ((fun r : F ↦ g r, x g) :
      (F → unitInterval) × DenseConvexSet) := by
    intro g g' hg
    obtain ⟨h1, h2⟩ := Prod.mk.inj hg
    have h3 : e g = e g' := by rw [← hx g, ← hx g', h2]
    funext r
    by_cases hr : r ∈ F
    · exact congrFun h1 ⟨r, hr⟩
    · simpa only [e, hr, ite_false] using congrFun h3 r
  have h4 : Cardinal.mk (F → unitInterval) ≤ Cardinal.continuum := by
    rw [← Cardinal.power_def, Cardinal.mk_Icc_real zero_lt_one]
    exact (Cardinal.power_le_power_left Cardinal.continuum_ne_zero Cardinal.mk_le_aleph0).trans_eq
      Cardinal.continuum_power_aleph0
  have h5 := (Cardinal.mk_le_of_injective hinj).trans_eq (Cardinal.mk_prod _ _)
  rw [Cardinal.lift_id, Cardinal.lift_id, ContinuumCube.cardinality] at h5
  refine (h5.trans ((mul_le_mul' h4 PCompactConvex.cardinalMk_le).trans_eq
    (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le))).not_gt (Cardinal.cantor _)

/-- The product of the convex set with the cube is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace :
    ¬ WeaklyLocallyCompactSpace (DenseConvexSet × ContinuumCube) := by
  intro _
  obtain ⟨N, hN, hNn⟩ := exists_compact_mem_nhds
    ((Classical.arbitrary DenseConvexSet, missing) : DenseConvexSet × ContinuumCube)
  have hK : IsCompact (Subtype.val '' (Prod.fst '' N) : Set ContinuumCube) :=
    (hN.image continuous_fst).image continuous_subtypeVal
  obtain ⟨V, hVN, hV, hcV⟩ := mem_nhds_iff.1 (isOpenMap_fst.image_mem_nhds hNn)
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hV
  obtain ⟨g, hg, hgx⟩ := exists_notMem_of_isOpen hO ⟨_, hcV⟩
  have hgK : g ∈ closure (Subtype.val '' (Prod.fst '' N) : Set ContinuumCube) :=
    closure_mono (by rintro _ ⟨h, x, rfl⟩; exact ⟨x, hVN h, rfl⟩)
      (denseRange_val.open_subset_closure_inter hO hg)
  rw [hK.isClosed.closure_eq] at hgK
  obtain ⟨x, -, hx⟩ := hgK
  exact hgx x hx

/-- The product of the convex set with the cube is not normal. -/
theorem not_normalSpace : ¬ NormalSpace (DenseConvexSet × ContinuumCube) :=
  (DoubleJones.Data.entangled_ofGraph (φ := id) .id continuous_subtypeVal
    (denseRange_val missing) val_ne_missing).not_normalSpace

end DenseConvexCubeProduct

end TopologyByExample
