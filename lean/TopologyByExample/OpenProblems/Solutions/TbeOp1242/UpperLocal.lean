/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.Family
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.PlaneGrid
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Cosmic
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.LowerLocal

/-!
# Local structure of the topologies `tauJ data J` (for the upper bounds)

For the topology `tauJ data J` of Charalambous's construction (M. G. Charalambous, *Resolving a
question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76, Section 4) we record:

* the neighbourhood filter of `tauJ data J` at a point;
* at a point where every `g α` (`α ∈ J`) is continuous within a set `S`, the trace of the
  neighbourhood filter on `S` is the euclidean one; in particular the topology is euclidean
  near points outside `⋃ α ∈ J, D α`, and along rational circles at points of `P \ Q`;
* a subset on which these traces agree carries the euclidean subspace topology, and a space
  embedded in such a subset of a zero-dimensional set is zero-dimensional;
* `tauJ data J` is regular and `T₁`, and `(ℂ, tauJ data J)` and its subspace `A` are cosmic
  (cosmicity is taken from `LowerLocal`).

These are the special cases of the local structure needed for the upper bounds. They were
written independently of the lower-bound file `LowerLocal`, which proves the neighbourhood
formula and the regularity of `tauJ data J` again in its own form; only the cosmicity proof is
shared.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper

variable {ι : Type} {K : ι → Set ℂ} {C : Set ℂ} {a : ι → ℕ → ℕ}

/-- The euclidean topology of `ℂ`, named so that it can be referred to when another topology on
`ℂ` is in the local context. -/
abbrev euclid : TopologicalSpace ℂ := inferInstance

/-- `tauJ data J` is finer than the euclidean topology. -/
theorem tauJ_le (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    tauJ data J ≤ (inferInstance : TopologicalSpace ℂ) :=
  inf_le_left

/-- The neighbourhood filter of `tauJ data J`. -/
theorem nhds_tauJ (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) (x : ℂ) :
    @nhds ℂ (tauJ data J) x =
      𝓝 x ⊓ ⨅ α ∈ J, (𝓝 x ⊓ comap (data α).g (𝓝 ((data α).g x))) := by
  simp only [nhds_inf, nhds_iInf, nhds_induced]

/-- If every `g α`, `α ∈ J`, is continuous at `x` within `S`, the traces on `S` of the
neighbourhood filters of `tauJ data J` and of the euclidean topology at `x` agree. -/
theorem nhds_tauJ_inf_principal (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) {x : ℂ}
    {S : Set ℂ} (h : ∀ α ∈ J, ContinuousWithinAt (data α).g S x) :
    @nhds ℂ (tauJ data J) x ⊓ 𝓟 S = 𝓝 x ⊓ 𝓟 S := by
  refine le_antisymm (inf_le_inf_right _ (nhds_mono (tauJ_le data J))) (le_inf ?_ inf_le_right)
  rw [nhds_tauJ]
  refine le_inf inf_le_left (le_iInf₂ fun α hα ↦ le_inf inf_le_left ?_)
  exact tendsto_iff_comap.1 (h α hα)

/-- At a point outside `⋃ α ∈ J, D α`, `tauJ data J` has the euclidean neighbourhoods. -/
theorem nhds_tauJ_of_notMem (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) {x : ℂ}
    (hx : ∀ α ∈ J, x ∉ (data α).D) : @nhds ℂ (tauJ data J) x = 𝓝 x := by
  have := nhds_tauJ_inf_principal data J (S := univ) fun α hα ↦
    ((data α).g_contAt x (hx α hα)).continuousWithinAt
  simpa only [principal_univ, inf_top_eq] using this

/-- At a point of `P \ Q` on the rational circle `c`, `tauJ data J` and the euclidean topology
have the same trace on that circle. -/
theorem nhds_tauJ_inf_ratCircle (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) {x : ℂ}
    (hx : x ∈ P \ Q) {c : RatCircleIdx} (hc : x ∈ ratCircle c) :
    @nhds ℂ (tauJ data J) x ⊓ 𝓟 (ratCircle c) = 𝓝 x ⊓ 𝓟 (ratCircle c) :=
  nhds_tauJ_inf_principal data J fun α _ ↦ (data α).g_circle x hx c hc

/-- If two topologies on `ℂ` have the same traces on `W` at every point of `W`, they induce the
same topology on `W`. -/
theorem induced_val_eq_of_nhds {t : TopologicalSpace ℂ} {W : Set ℂ}
    (h : ∀ w ∈ W, @nhds ℂ t w ⊓ 𝓟 W = @nhds ℂ euclid w ⊓ 𝓟 W) :
    TopologicalSpace.induced ((↑) : W → ℂ) t = @instTopologicalSpaceSubtype ℂ (· ∈ W) euclid := by
  have key : ∀ F : Filter ℂ, comap ((↑) : W → ℂ) (F ⊓ 𝓟 W) = comap (↑) F := fun F ↦ by
    simpa only [Subtype.range_coe] using comap_inf_principal_range (m := ((↑) : W → ℂ)) (g := F)
  refine TopologicalSpace.ext_nhds fun w ↦ ?_
  rw [nhds_induced, nhds_induced (T := euclid), ← key, h _ w.property, key]

/-- If the traces agree on `W'` at `w`, they agree on any `W ⊆ W'` at `w`. -/
theorem nhds_inf_principal_of_subset {t : TopologicalSpace ℂ} {W W' : Set ℂ} (hW : W ⊆ W')
    {w : ℂ} (h : @nhds ℂ t w ⊓ 𝓟 W' = @nhds ℂ euclid w ⊓ 𝓟 W') :
    @nhds ℂ t w ⊓ 𝓟 W = @nhds ℂ euclid w ⊓ 𝓟 W := by
  rw [← inf_eq_right.2 (principal_mono.2 hW), ← inf_assoc, ← inf_assoc, h]

/-- The traces agree on a subset of a set on which they agree. -/
theorem nhds_inf_principal_mono {t : TopologicalSpace ℂ} {W W' : Set ℂ} (hW : W ⊆ W')
    (h : ∀ w ∈ W', @nhds ℂ t w ⊓ 𝓟 W' = @nhds ℂ euclid w ⊓ 𝓟 W') :
    ∀ w ∈ W, @nhds ℂ t w ⊓ 𝓟 W = @nhds ℂ euclid w ⊓ 𝓟 W := fun w hw ↦
  nhds_inf_principal_of_subset hW (h w (hW hw))

/-- A subset of a zero-dimensional subspace is zero-dimensional. -/
theorem zeroDimensionalSpace_of_subset {X : Type*} [TopologicalSpace X] {W W' : Set X}
    (hW : W ⊆ W') [ZeroDimensionalSpace W'] : ZeroDimensionalSpace W :=
  (IsEmbedding.inclusion hW).isInducing.hasSmallInductiveDimensionLT ‹_›

/-- **Zero-dimensionality transfer.** Let `f : T → ℂ` be an inducing map for a topology `t` on
`ℂ`, with values in a zero-dimensional (euclidean) subspace `W` on which `t` and the euclidean
topology have the same traces. Then `T` is zero-dimensional. -/
theorem zeroDimensionalSpace_of_isInducing {t : TopologicalSpace ℂ} {T : Type*}
    [TopologicalSpace T] {f : T → ℂ} (hf : @IsInducing T ℂ _ t f) {W : Set ℂ}
    (hfW : ∀ y, f y ∈ W) (h : ∀ w ∈ W, @nhds ℂ t w ⊓ 𝓟 W = @nhds ℂ euclid w ⊓ 𝓟 W)
    (hW : @ZeroDimensionalSpace W (@instTopologicalSpaceSubtype ℂ (· ∈ W) euclid)) :
    ZeroDimensionalSpace T := by
  let _ : TopologicalSpace W := @instTopologicalSpaceSubtype ℂ (· ∈ W) euclid
  let f' : T → W := fun y ↦ ⟨f y, hfW y⟩
  have hf' : IsInducing f' := by
    refine (isInducing_iff _).2 ?_
    change _ = induced f' (induced ((↑) : W → ℂ) euclid)
    rw [hf.eq_induced, show induced ((↑) : W → ℂ) euclid = induced (↑) t from
      (induced_val_eq_of_nhds h).symm, induced_compose]
    rfl
  exact hf'.hasSmallInductiveDimensionLT hW

/-- Composition of an inducing map into `(ℂ, t)` with an inducing map. -/
theorem isInducing_comp_of {t : TopologicalSpace ℂ} {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {g : Y → ℂ} {f : X → Y} (hg : @IsInducing Y ℂ _ t g)
    (hf : IsInducing f) : @IsInducing X ℂ _ t (g ∘ f) :=
  hg.comp hf

/-- The preimage of a euclidean closed set under an inducing (hence continuous) map into
`(ℂ, t)`, for a topology `t` finer than the euclidean one, is closed. -/
theorem isClosed_preimage_of_le {t : TopologicalSpace ℂ} (ht : t ≤ euclid) {X : Type*}
    [TopologicalSpace X] {f : X → ℂ} (hf : @IsInducing X ℂ _ t f) {s : Set ℂ}
    (hs : @IsClosed ℂ euclid s) : IsClosed (f ⁻¹' s) :=
  (hs.mono ht).preimage hf.continuous

/-- The graph topology of a function is regular. -/
theorem regularSpace_graphTop (g : ℂ → ℝ) : @RegularSpace ℂ (graphTop g) :=
  RegularSpace.inf inferInstance (regularSpace_induced g)

/-- `tauJ data J` is regular. -/
theorem regularSpace_tauJ (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    @RegularSpace ℂ (tauJ data J) :=
  RegularSpace.inf inferInstance
    (regularSpace_iInf fun _ ↦ regularSpace_iInf fun _ ↦ regularSpace_graphTop _)

/-- `tauJ data J` is `T₁`. -/
theorem t1Space_tauJ (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    @T1Space ℂ (tauJ data J) :=
  t1Space_antitone (tauJ_le data J) inferInstance

/-- The traces of `tauJ data J` and of the euclidean topology agree on `Pᶜ`. -/
theorem nhds_tauJ_compl_P (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    ∀ w ∈ (Pᶜ : Set ℂ), @nhds ℂ (tauJ data J) w ⊓ 𝓟 Pᶜ = 𝓝 w ⊓ 𝓟 Pᶜ := fun w hw ↦ by
  rw [nhds_tauJ_of_notMem data J fun α _ hwD ↦ hw ((data α).D_subset hwD).2]

/-- The traces of `tauJ data J` and of the euclidean topology agree on `ratCircle c \ Q`. -/
theorem nhds_tauJ_ratCircle_diff_Q (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι)
    (c : RatCircleIdx) :
    ∀ w ∈ ratCircle c \ Q, @nhds ℂ (tauJ data J) w ⊓ 𝓟 (ratCircle c \ Q) =
      𝓝 w ⊓ 𝓟 (ratCircle c \ Q) := fun _ hw ↦
  nhds_inf_principal_of_subset sdiff_subset
    (nhds_tauJ_inf_ratCircle data J ⟨ratCircle_subset_P c hw.1, hw.2⟩ hw.1)

/-- The traces of `tauJ data J` and of the euclidean topology agree on any set missing every
`D α`, `α ∈ J`. -/
theorem nhds_tauJ_of_forall_notMem (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι)
    {W : Set ℂ} (hW : ∀ w ∈ W, ∀ α ∈ J, w ∉ (data α).D) :
    ∀ w ∈ W, @nhds ℂ (tauJ data J) w ⊓ 𝓟 W = @nhds ℂ euclid w ⊓ 𝓟 W := fun w hw ↦ by
  rw [nhds_tauJ_of_notMem data J (hW w hw)]

/-- `(ℂ, tauJ data J)` is cosmic (proved in `LowerLocal` as `isCosmicSpace_tauJ`; restated
here with the explicit topology). -/
theorem isCosmicSpace_tauJ (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    @IsCosmicSpace ℂ (tauJ data J) :=
  TbeOp1242.isCosmicSpace_tauJ data J

/-- The subspace `A` of `(ℂ, tauJ data J)` is cosmic. -/
theorem isCosmicSpace_A (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    @IsCosmicSpace {z : ℂ // z ∈ A} (@instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data J)) :=
  @isCosmicSpace_subspace ℂ (tauJ data J) (isCosmicSpace_tauJ data J) A

end TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper
