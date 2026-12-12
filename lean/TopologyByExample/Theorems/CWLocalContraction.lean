/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.LocallyContractible
import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Uniform local contractibility of compact metrizable CW complexes

At an attaching point the radial deformation fixes the point at every time.
Compactness of the time interval gives a neighbourhood whose entire deformation
lies in any prescribed larger neighbourhood. Follow the deformation with a
local contraction in the previous subcomplex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def LocalContractionAt (x : X) : Prop :=
  ∀ U : Set X, U ∈ 𝓝 x → ∃ (V : Set X) (hVU : V ⊆ U),
    V ∈ 𝓝 x ∧ (ContinuousMap.inclusion hVU).Nullhomotopic

private lemma contraction_embedding {f : X → Y} (hf : IsOpenEmbedding f)
    {x : X} (h : LocalContractionAt x) : LocalContractionAt (f x) := by
  intro U hu
  obtain ⟨V, hVU, hv, hc⟩ := h (f ⁻¹' U) (hf.continuous.continuousAt.preimage_mem_nhds hu)
  have hsub : f '' V ⊆ U := image_subset_iff.mpr hVU
  refine ⟨f '' V, hsub, ?_, ?_⟩
  · obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hv
    exact Filter.mem_of_superset ((hf.isOpenMap W ho).mem_nhds (mem_image_of_mem _ hx))
      (image_mono hw)
  · let e := hf.toIsEmbedding.homeomorphImage V
    let g : C((f ⁻¹' U : Set X), U) :=
      ⟨fun a ↦ ⟨f a.val, a.property⟩, (hf.continuous.comp continuous_subtypeVal).subtype_mk _⟩
    have heq : ContinuousMap.inclusion hsub =
        g.comp ((ContinuousMap.inclusion hVU).comp e.symm.toContinuousMap) := by
      apply ContinuousMap.ext
      intro a
      exact Subtype.ext (congrArg (fun y : f '' V ↦ y.val) (e.apply_symm_apply a).symm)
    rw [heq]
    exact (hc.comp_left _).comp_right _

private lemma contraction_equiv (e : X ≃ₜ Y) (h : LocallyContractibleSpace Y) :
    LocallyContractibleSpace X := by
  intro x
  simpa only [LocalContractionAt, e.symm_apply_apply] using
    (contraction_embedding e.symm.isOpenEmbedding (x := e x) (h (e x)))

private lemma contraction_fixed {f : C(X, Y)} {r : C(Y, X)}
    (H : C(I × Y, Y)) (h0 : ∀ y, H (0, y) = y) (h1 : ∀ y, H (1, y) = f (r y))
    (x : X) (hr : r (f x) = x) (hfix : ∀ t, H (t, f x) = f x)
    (h : LocalContractionAt x) : LocalContractionAt (f x) := by
  intro U hu
  obtain ⟨W, hw, hn, hc⟩ := h (f ⁻¹' U) (f.continuous.continuousAt.preimage_mem_nhds hu)
  have ht : univ ×ˢ {f x} ⊆ H ⁻¹' interior U := by
    rintro ⟨t, y⟩ ⟨_, hy⟩
    change y = f x at hy
    change H (t, y) ∈ interior U
    rw [hy, hfix]
    exact mem_interior_iff_mem_nhds.mpr hu
  obtain ⟨T, V, _, ho, hT, hV, hTV⟩ := generalized_tube_lemma isCompact_univ
    isCompact_singleton (isOpen_interior.preimage H.continuous) ht
  let S := V ∩ r ⁻¹' W
  have hs : S ∈ 𝓝 (f x) := Filter.inter_mem (ho.mem_nhds (hV rfl))
    (r.continuous.continuousAt.preimage_mem_nhds (hr.symm ▸ hn))
  have hH (t : I) (y : S) : H (t, y) ∈ U :=
    interior_subset (hTV (a := (t, y.val)) ⟨hT (mem_univ _), y.property.1⟩)
  have hsub : S ⊆ U := fun y hy ↦ h0 y ▸ hH 0 ⟨y, hy⟩
  let a : C(S, W) :=
    ⟨fun y ↦ ⟨r y.val, y.property.2⟩, (r.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  let b : C((f ⁻¹' U : Set X), U) :=
    ⟨fun y ↦ ⟨f y.val, y.property⟩, (f.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  obtain ⟨z, hz⟩ := (hc.comp_left a).comp_right b
  refine ⟨S, hsub, hs, z, ContinuousMap.Homotopic.trans ?_ hz⟩
  exact ⟨{
    toFun := fun p ↦ ⟨H (p.1, p.2.val), hH p.1 p.2⟩
    continuous_toFun := (H.continuous.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
    map_zero_left := fun y ↦ Subtype.ext (h0 y.val)
    map_one_left := fun y ↦ Subtype.ext (h1 y.val) }⟩

private lemma attach_local [T2Space Y] {A : Set Y} {n : ℕ} (ca : CellAttach Y A n)
    (h : LocallyContractibleSpace A) : LocallyContractibleSpace Y := by
  intro y
  by_cases hy : y ∈ A
  · cases n with
    | zero =>
      have hA : IsOpen A := isClosed_compl_iff.mp (by rw [ca.compl_eq_singleton_zero]; simp)
      exact contraction_embedding hA.isOpenEmbedding_subtypeVal (x := ⟨y, hy⟩) (h _)
    | succ k =>
      let P : Set Y := {ca.center}ᶜ
      have hp : A ⊆ P := fun _ ha he ↦ ca.center_mem_compl (he ▸ ha)
      obtain ⟨H, h0, h1, hfix⟩ := ca.puncturedStrongDeformationRetract
      let r : C(P, A) := ⟨fun u ↦ ⟨(H (1, u)).val, h1 u⟩,
        (continuous_subtypeVal.comp (H.continuous.comp
          (continuous_const.prodMk continuous_id))).subtype_mk _⟩
      let a : A := ⟨y, hy⟩
      let p := ContinuousMap.inclusion hp a
      exact contraction_embedding isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal
        (x := p) (contraction_fixed (f := ContinuousMap.inclusion hp) (r := r)
          H h0 (fun _ ↦ rfl) a (Subtype.ext (congrArg (fun u : P ↦ u.val) (hfix 1 p hy)))
          (fun t ↦ hfix t p hy) (h _))
  · have : StronglyLocallyContractibleSpace (Fin n → ℝ) :=
      .of_bases (fun x ↦ Metric.nhds_basis_ball (x := x))
        fun x _ hr ↦ (convex_ball x _).contractibleSpace ⟨x, Metric.mem_ball_self hr⟩
    have := (Metric.isOpen_ball (x := (0 : Fin n → ℝ)) (ε := 1)).stronglyLocallyContractibleSpace
    have hh := contraction_equiv ca.eBall.symm
      StronglyLocallyContractibleSpace.locallyContractible
    exact contraction_embedding ca.isClosed_A.isOpen_compl.isOpenEmbedding_subtypeVal
      (x := ⟨y, hy⟩) (hh _)

/-- Every compact CW complex is locally contractible. -/
theorem cw_compact_locallyContractible [h : CWComplexSpace X] [CompactSpace X] :
    LocallyContractibleSpace X := by
  classical
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  let := cw
  have : Finite (Σ n, cw.cell n) :=
    CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, cw.cell n)
  have aux : ∀ S : Finset (Σ n, cw.cell n), IsClosed (⋃ c ∈ S, cwOpenCell c.1 c.2) →
      LocallyContractibleSpace (⋃ c ∈ S, cwOpenCell c.1 c.2 : Set X) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hS
      by_cases hn : S.Nonempty
      · obtain ⟨c, hc, _, hc', ⟨ca⟩⟩ := cw_peel_max_cell S hn hS
        have hsub : (⋃ i ∈ S.erase c, cwOpenCell i.1 i.2) ⊆ (⋃ i ∈ S, cwOpenCell i.1 i.2) :=
          iUnion₂_subset fun i hi _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase hi) hx
        exact attach_local ca (contraction_equiv
          (subcomplexSubtypeHomeomorph hsub) (ih _ (Finset.erase_ssubset hc) hc'))
      · rintro ⟨y, hy⟩
        simp [Finset.not_nonempty_iff_eq_empty.mp hn] at hy
  have hall : (⋃ c ∈ (Finset.univ : Finset (Σ n, cw.cell n)), cwOpenCell c.1 c.2) = univ := by
    ext x
    simp only [Finset.mem_univ, iUnion_true, mem_univ, iff_true]
    have hx : x ∈ ⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i := by
      exact (show (⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i) = univ from
        CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hn
    exact mem_iUnion.mpr ⟨⟨n, i⟩, hi⟩
  have hs := aux Finset.univ (by rw [hall]; exact isClosed_univ)
  rw [hall] at hs
  exact contraction_equiv (Homeomorph.Set.univ X).symm hs


/-- In a compact metrizable CW complex, sufficiently small balls contract
inside the prescribed larger balls about the same centres. -/
theorem uniform_local_contraction {Z : Type*} [MetricSpace Z] [CompactSpace Z]
    [CWComplexSpace Z] {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x : Z, ∃ h : Metric.ball x δ ⊆ Metric.ball x ε,
      (ContinuousMap.inclusion h).Nullhomotopic := by
  have hp := half_pos hε
  choose V hs hv hc using fun y : Z ↦ cw_compact_locallyContractible y _
    (Metric.ball_mem_nhds y hp)
  have hcov : univ ⊆ ⋃ y : Z, interior (V y) :=
    fun y _ ↦ mem_iUnion.mpr ⟨y, mem_interior_iff_mem_nhds.mpr (hv y)⟩
  obtain ⟨δ, hδ, HD⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun _ ↦ isOpen_interior) hcov
  refine ⟨δ, hδ, fun x ↦ ?_⟩
  obtain ⟨y, hy⟩ := HD x (mem_univ _)
  have hxy := Metric.mem_ball.mp (hs y (interior_subset (hy (Metric.mem_ball_self hδ))))
  have ha : Metric.ball x δ ⊆ V y := hy.trans interior_subset
  have hb : Metric.ball y (ε / 2) ⊆ Metric.ball x ε := by
    intro z hz
    rw [Metric.mem_ball] at hz ⊢
    linarith [dist_triangle z y x, dist_comm y x]
  exact ⟨ha.trans ((hs y).trans hb), ((hc y).comp_left (ContinuousMap.inclusion ha)).comp_right
    (ContinuousMap.inclusion hb)⟩

end TopologyByExample.CWComplexes.Lefschetz
