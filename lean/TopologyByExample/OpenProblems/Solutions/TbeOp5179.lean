/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Spaces.ContinuumCube

/-!
# TBE-OP-5179: regular, path connected, separable, not Lindelöf, weakly locally compact

We prove the row using the punctured continuum cube `{f : ContinuumCube // f ≠ fun _ ↦ 1}`. As an
open subspace of the compact Hausdorff separable space `ContinuumCube = [0, 1]^{[0, 1]}`, it is
regular, locally compact (hence weakly locally compact), and separable. Every point joins to the
constant `0` function along the straight line `t ↦ t • f` avoiding `fun _ ↦ 1`, so it is path
connected; the open cover `{f | f r ≠ 1}` (`r ∈ [0, 1]`) has no countable subcover. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5179

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private abbrev PuncturedCube : Type :=
  {f : ContinuumCube // f ≠ fun _ ↦ (1 : unitInterval)}

private theorem isOpen_punctured :
    IsOpen ({f : ContinuumCube | f ≠ fun _ ↦ (1 : unitInterval)}) := by
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  exact isClosed_singleton.isOpen_compl

private theorem pathPreconnectedSpace_punctured : PathPreconnectedSpace PuncturedCube := by
  let zeroPt : PuncturedCube := ⟨fun _ ↦ 0, fun h ↦ zero_ne_one (congrFun h 0)⟩
  have hjoin : ∀ f : PuncturedCube, Joined zeroPt f := fun f ↦ by
    have hne : ∃ r : unitInterval, f.val r ≠ 1 := by
      by_contra hall
      push Not at hall
      exact f.property (funext hall)
    obtain ⟨r₀, hr₀⟩ := hne
    have hr₀lt : (f.val r₀ : ℝ) < 1 := lt_of_le_of_ne (f.val r₀).property.2
      (fun h ↦ hr₀ (Subtype.ext h))
    refine ⟨{
      toFun := fun t ↦ ⟨fun r ↦ ⟨(t : ℝ) * (f.val r : ℝ),
        mul_nonneg t.property.1 (f.val r).property.1,
        (mul_le_mul_of_nonneg_left (f.val r).property.2 t.property.1).trans
          (by simpa using t.property.2)⟩, fun h ↦ by
        have heq : (t : ℝ) * (f.val r₀ : ℝ) = 1 :=
          congrArg Subtype.val (congrFun h r₀)
        have hle : (t : ℝ) * (f.val r₀ : ℝ) ≤ (f.val r₀ : ℝ) := by
          have := mul_le_mul_of_nonneg_right t.property.2 (f.val r₀).property.1
          simpa using this
        linarith⟩
      continuous_toFun := by
        refine Continuous.subtype_mk (continuous_pi fun r ↦ ?_) _
        exact (continuous_subtypeVal.mul continuous_const).subtype_mk _
      source' := Subtype.ext (funext fun r ↦ Subtype.ext (by simp [zeroPt]))
      target' := Subtype.ext (funext fun r ↦ Subtype.ext (by simp)) }⟩
  exact ⟨fun x y ↦ (hjoin x).symm.trans (hjoin y)⟩

private theorem separableSpace_punctured : TopologicalSpace.SeparableSpace PuncturedCube := by
  have : TopologicalSpace.SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense ContinuumCube
  refine ⟨⟨Subtype.val ⁻¹' D, hDcnt.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  obtain ⟨x, hx⟩ := hUne
  have hWopen : IsOpen (V ∩ {f : ContinuumCube | f ≠ fun _ ↦ (1 : unitInterval)}) :=
    hVo.inter isOpen_punctured
  obtain ⟨y, hyW, hyD⟩ := hDdense.inter_open_nonempty _ hWopen ⟨x.val, hx, x.property⟩
  exact ⟨⟨y, hyW.2⟩, hyW.1, hyD⟩

private theorem not_lindelofSpace_punctured : ¬LindelofSpace PuncturedCube := by
  intro hL
  let U : unitInterval → Set PuncturedCube := fun r ↦ {f | f.val r ≠ 1}
  have hUo : ∀ r : unitInterval, IsOpen (U r) := fun r ↦
    isClosed_singleton.isOpen_compl.preimage ((continuous_apply r).comp continuous_subtypeVal)
  have hcov : (Set.univ : Set PuncturedCube) ⊆ ⋃ r : unitInterval, U r := fun f _ ↦ by
    by_contra h
    exact f.property (funext fun r ↦ by
      by_contra hne
      exact h (Set.mem_iUnion.2 ⟨r, hne⟩))
  obtain ⟨S, hScnt, hScov⟩ := isLindelof_univ.elim_countable_subcover U hUo hcov
  have hne : ∃ r₀ : unitInterval, r₀ ∉ S := by
    by_contra h
    push Not at h
    have hIcnt : (Set.univ : Set unitInterval).Countable := hScnt.mono fun r _ ↦ h r
    have hIle : Cardinal.mk unitInterval ≤ Cardinal.aleph0 :=
      Cardinal.mk_le_aleph0_iff.2 (Set.countable_univ_iff.1 hIcnt)
    rw [Cardinal.mk_Icc_real zero_lt_one] at hIle
    exact not_lt_of_ge hIle Cardinal.aleph0_lt_continuum
  obtain ⟨r₀, hr₀⟩ := hne
  classical
  let g : ContinuumCube := fun r ↦ if r = r₀ then 0 else 1
  have hgne : g ≠ fun _ ↦ (1 : unitInterval) := fun h ↦ by
    have := congrFun h r₀
    simp [g] at this
  obtain ⟨r, hrS, hgr⟩ := Set.mem_iUnion₂.1 (hScov (Set.mem_univ ⟨g, hgne⟩))
  have hrr₀ : r ≠ r₀ := fun h ↦ hr₀ (h ▸ hrS)
  exact hgr (by simp [g, hrr₀])

/-- TBE-OP-5179 holds: the punctured continuum cube `{f : ContinuumCube // f ≠ fun _ ↦ 1}`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x038RegularAndPathConnectedAndSeparableAndNotLindelHFA04BF := by
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  have : LocallyCompactSpace PuncturedCube := isOpen_punctured.locallyCompactSpace
  exact ⟨PuncturedCube, inferInstance,
    not_lindelofSpace_punctured,
    pathPreconnectedSpace_punctured,
    inferInstance,
    separableSpace_punctured,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5179
