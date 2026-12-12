/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Homotopy.LocallyContractible
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Local contractibility of compact CW complexes

On adjoining a cell, the punctured space deforms onto the previous
complex while fixing it pointwise. Near any old point this deformation
can be restricted to stay inside a prescribed neighbourhood. New points
have Euclidean neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.Lefschetz

universe u

variable {X : Type u} [TopologicalSpace X]

open CWComplexes

/-- Induction over a compact CW complex by peeling off cells of maximal
dimension. The property can be transferred along homeomorphisms. -/
private theorem compactCW_induction (P : ∀ (Y : Type u) [TopologicalSpace Y], Prop)
    (empty : ∀ (Y : Type u) [TopologicalSpace Y] [IsEmpty Y], P Y)
    (iso : ∀ {Y Z : Type u} [TopologicalSpace Y] [TopologicalSpace Z],
      (Y ≃ₜ Z) → P Z → P Y)
    (attach : ∀ {Y : Type u} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]
      {A : Set Y} {n : ℕ}, CellAttach Y A n → P A → P Y)
    (X : Type u) [TopologicalSpace X] [h : CWComplexSpace X] [CompactSpace X] :
    P X := by
  classical
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  have : Finite (Σ n, cw.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, cw.cell n)
  let U (S : Finset (Σ n, cw.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux (S : Finset (Σ n, cw.cell n)) (hs : IsClosed (U S)) : P (U S) := by
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      rcases S.eq_empty_or_nonempty with hS | hS
      · have : IsEmpty (U S) := ⟨fun z ↦ by simpa [U, hS] using z.property⟩
        exact empty _
      obtain ⟨c, hc, _, ht, ⟨ca⟩⟩ := cw_peel_max_cell S hS hs
      have hsub : U (S.erase c) ⊆ U S :=
        iUnion₂_subset fun _ hu _ hz ↦ mem_biUnion (Finset.mem_of_mem_erase hu) hz
      have : CompactSpace (U S) := isCompact_iff_compactSpace.mp hs.isCompact
      have hprev := ih (S.erase c) (Finset.erase_ssubset hc) ht
      exact attach ca (iso (subcomplexSubtypeHomeomorph hsub) hprev)
  have hU : U Finset.univ = univ := by
    simp only [U, Finset.mem_univ, iUnion_true, iUnion_sigma]
    exact Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  exact iso ((Homeomorph.setCongr hU).trans (Homeomorph.Set.univ X)).symm
    (aux Finset.univ (by rw [hU]; exact isClosed_univ))

private theorem transfer {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    (e : Y → X) (he : IsOpenEmbedding e) (y : Y)
    (r : C(Y, Z)) (j : C(Z, X)) (H : C(I × Y, X))
    (h₀ : ∀ z, H (0, z) = e z) (h₁ : ∀ z, H (1, z) = j (r z))
    (hfix : ∀ t, H (t, y) = e y) (hz : LocallyContractibleSpace Z)
    (U : Set X) (hu : U ∈ 𝓝 (e y)) :
    ∃ (V : Set X) (h : V ⊆ U), V ∈ 𝓝 (e y) ∧ (ContinuousMap.inclusion h).Nullhomotopic := by
  obtain ⟨T, hT, ho, hy⟩ := mem_nhds_iff.mp hu
  have hall : (univ : Set I) ×ˢ {y} ⊆ H ⁻¹' T := by
    rintro ⟨t, w⟩ ⟨_, hw⟩
    change w = y at hw
    subst w
    simpa only [mem_preimage, hfix] using hy
  obtain ⟨D, W, _, hw, hd, hyw, hdw⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton (ho.preimage H.continuous) hall
  have htrack (t : I) (w : Y) (hm : w ∈ W) : H (t, w) ∈ U :=
    hT (hdw ⟨hd (mem_univ t), hm⟩)
  obtain ⟨V, hV, hv, hn⟩ := hz (r y) (j ⁻¹' U)
    (j.continuous.continuousAt.preimage_mem_nhds (by rwa [← h₁, hfix]))
  let B := W ∩ r ⁻¹' V
  let S := e '' B
  have hs : S ∈ 𝓝 (e y) := he.isOpenMap.image_mem_nhds
    (inter_mem (hw.mem_nhds (hyw rfl)) (r.continuous.continuousAt.preimage_mem_nhds hv))
  have hsU : S ⊆ U := by
    rintro _ ⟨w, h, rfl⟩
    rw [← h₀]
    exact htrack 0 w h.1
  choose b hb hb' using fun s : S ↦ s.property
  have hbc : Continuous b := he.isEmbedding.continuous_iff.mpr
    (continuous_subtypeVal.congr fun s ↦ (hb' s).symm)
  let g : C(S, V) := ⟨fun s ↦ ⟨r (b s), (hb s).2⟩,
    (r.continuous.comp hbc).subtype_mk _⟩
  let k : C(↥(j ⁻¹' U), U) :=
    ⟨fun z ↦ ⟨j z.val, z.property⟩, (j.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  let F := k.comp ((ContinuousMap.inclusion hV).comp g)
  have hhom : (ContinuousMap.inclusion hsU).Homotopic F := by
    refine ⟨⟨⟨fun p ↦ ⟨H (p.1, b p.2), htrack _ _ (hb p.2).1⟩,
      (H.continuous.comp (continuous_fst.prodMk (hbc.comp continuous_snd))).subtype_mk _⟩,
      fun s ↦ Subtype.ext ((h₀ (b s)).trans (hb' s)), fun s ↦ Subtype.ext (h₁ (b s))⟩⟩
  obtain ⟨z, hz'⟩ := (hn.comp_left g).comp_right k
  exact ⟨S, hsU, hs, z, hhom.trans hz'⟩

private theorem on_open {Y : Type*} [TopologicalSpace Y] {e : Y → X}
    (he : IsOpenEmbedding e) (h : LocallyContractibleSpace Y) (y : Y)
    (U : Set X) (hu : U ∈ 𝓝 (e y)) :
    ∃ (V : Set X) (h : V ⊆ U), V ∈ 𝓝 (e y) ∧ (ContinuousMap.inclusion h).Nullhomotopic :=
  transfer e he y (.id _) ⟨e, he.continuous⟩
    ⟨fun p ↦ e p.2, he.continuous.comp continuous_snd⟩
    (fun _ ↦ rfl) (fun _ ↦ rfl) (fun _ ↦ rfl) h U hu

private theorem lc_homeomorph {Y : Type*} [TopologicalSpace Y] (e : X ≃ₜ Y)
    (h : LocallyContractibleSpace Y) : LocallyContractibleSpace X := by
  intro x U hu
  simpa using on_open e.symm.isOpenEmbedding h (e x) U (by simpa using hu)

private theorem lc_vector (n : ℕ) : LocallyContractibleSpace (Fin n → ℝ) := by
  intro x U hu
  obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.mp hu
  have : ContractibleSpace (Metric.ball x ε) :=
    (convex_ball x ε).contractibleSpace ⟨x, Metric.mem_ball_self hε⟩
  exact ⟨_, h, Metric.ball_mem_nhds x hε, (id_nullhomotopic _).comp_right (.inclusion h)⟩

private theorem lc_attach [T2Space X] {A : Set X} {n : ℕ} (ca : CellAttach X A n)
    (ha : LocallyContractibleSpace A) : LocallyContractibleSpace X := by
  intro x U hu
  by_cases hx : x ∈ A
  · cases n with
    | zero =>
      have ho : IsOpen A := isClosed_compl_iff.mp (by
        rw [ca.compl_eq_singleton_zero]; exact isClosed_singleton)
      exact on_open ho.isOpenEmbedding_subtypeVal ha ⟨x, hx⟩ U hu
    | succ n =>
      let B : Set X := {ca.center}ᶜ
      let y : B := ⟨x, fun he ↦ ca.center_mem_compl ((show x = ca.center from he) ▸ hx)⟩
      obtain ⟨H, h₀, h₁, hfix⟩ := ca.puncturedStrongDeformationRetract
      let r : C(B, A) :=
        ⟨fun z ↦ ⟨(H (1, z)).val, h₁ z⟩,
          (continuous_subtypeVal.comp (H.continuous.comp
            (continuous_const.prodMk continuous_id))).subtype_mk _⟩
      exact transfer Subtype.val isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal y
        r ⟨Subtype.val, continuous_subtypeVal⟩
        ⟨fun p ↦ (H p).val, continuous_subtypeVal.comp H.continuous⟩
        (fun z ↦ congrArg Subtype.val (h₀ z)) (fun _ ↦ rfl)
        (fun t ↦ congrArg Subtype.val (hfix t y hx)) ha U hu
  · have lc := lc_homeomorph (Homeomorph.unitBall.trans ca.eBall).symm (lc_vector n)
    exact on_open ca.isClosed_A.isOpen_compl.isOpenEmbedding_subtypeVal lc ⟨x, hx⟩ U hu

/-- Every compact CW complex is locally contractible. -/
theorem cw_locallyContractibleSpace (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [CWComplexSpace X] : LocallyContractibleSpace X :=
  compactCW_induction LocallyContractibleSpace (fun _ _ _ x ↦ isEmptyElim x)
    (fun e h ↦ lc_homeomorph e h) (fun ca ↦ lc_attach ca) X

/-- A sufficiently small neighbourhood contracts in any prescribed neighbourhood. -/
theorem cw_local {X : Type*} [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]
    (x : X) (U : Set X) (hu : U ∈ 𝓝 x) :
    ∃ V : Set X, V ∈ 𝓝 x ∧ ∃ h : V ⊆ U,
      (⟨Set.inclusion h, continuous_inclusion h⟩ : C(↥V, ↥U)).Nullhomotopic := by
  obtain ⟨V, h, hv, hn⟩ := cw_locallyContractibleSpace X x U hu
  exact ⟨V, hv, h, hn⟩

end TopologyByExample.Lefschetz
