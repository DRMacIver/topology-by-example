/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Blocks

/-!
# The topology defined by finite exceptions to ordinal neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing

variable {M : Set ZFSet.{0}} [TransitiveModel M]

private theorem definable_basicOpen {W K : ZFSet.{0}} (hW : W ∈ M) (hK : K ∈ M)
    (hf : ZFSet.IsFunc W (TransitiveModel.powersetIn M W) K) :
    Definable1 M (BasicOpen W K) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hKmem : DefinablePred M (fun ρ => ρ 1 ∈ apply K (ρ 0)) :=
    (mem_apply_def M 2 0 1).spec hK
  have hSubset := (Delta0Pred.subset hTrans hNe 1 0).spec hW
  have hFin : DefinablePred M (fun ρ => IsFiniteIn M (ρ 0)) := definable1_isFiniteIn
  have hQ := DefinablePred.ball_const hTrans hW
    ((hKmem.reindex (fun | 0 => 2 | 1 => 0 | i => i)).imp
      ((DefinablePred.ball hTrans 1 hKmem.not).imp (Delta0Pred.mem hNe 0 3).toDefinable))
  refine (hSubset.toDefinable.and (DefinablePred.ball hTrans 0
    (hFin.and ((Delta0Pred.subset hTrans hNe 0 1).toDefinable.and hQ)).ex)).of_iff fun ρ _ => ?_
  change ((ρ 0) ⊆ W ∧ ∀ x ∈ ρ 0, ∃ B ∈ M, IsFiniteIn M B ∧ B ⊆ x ∧
    ∀ y ∈ W, y ∈ apply K x → (∀ b ∈ B, y ∉ apply K b) → y ∈ ρ 0) ↔ BasicOpen W K (ρ 0)
  constructor
  · rintro ⟨hU, h⟩
    refine ⟨hU, fun x hx => ?_⟩
    obtain ⟨B, hBM, hBfin, hBx, hAll⟩ := h x hx
    have hKW := ((TransitiveModel.mem_powersetIn hW).mp
      (apply_mem_codomain hf (hU hx))).2
    exact ⟨B.toSet, (finite_internal_iff hBM).mp hBfin, hBx,
      fun y hy hAvoid => hAll y (hKW hy) hy hAvoid⟩
  · rintro ⟨hU, h⟩
    refine ⟨hU, fun x hx => ?_⟩
    obtain ⟨B, hBfin, hBx, hAll⟩ := h x hx
    obtain ⟨C, hCM, hC, hCfin⟩ := realize_finite_aux hBfin
      (fun b hb => hTrans (hTrans hW (hU hx)) (hBx hb))
    refine ⟨C, hCM, hCfin, ?_, fun y _ hy hAvoid => hAll y hy ?_⟩
    · intro b hb
      exact hBx (hC ▸ hb)
    · intro b hb
      apply hAvoid b
      change b ∈ C.toSet
      rwa [hC]

private theorem locallyDecides {W K : ZFSet.{0}} (hW : W.IsOrdinal)
    (hx : ∀ x ∈ W, x ∈ apply K x) (hsub : ∀ x ∈ W, apply K x ⊆ insert x x)
    (hdec : ∀ x ∈ W, Decided x K (apply K x)) :
    ∀ a ∈ W, ∀ x ∈ W, ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ x.toSet ∧
      ∀ y ∈ apply K x, (∀ b ∈ B, y ∉ apply K b) → (y ∈ apply K a ↔ x ∈ apply K a) := by
  classical
  intro a
  refine ZFSet.mem_wf.induction (C := fun a => a ∈ W → ∀ x ∈ W,
    ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ x.toSet ∧ ∀ y ∈ apply K x,
      (∀ b ∈ B, y ∉ apply K b) → (y ∈ apply K a ↔ x ∈ apply K a)) a ?_
  intro a ih ha x hxW
  rcases (hW.mem hxW).mem_trichotomous (hW.mem ha) with hxa | rfl | hax
  · obtain ⟨C, hCfin, hCa, hC⟩ := hdec a ha x hxa
    have hOld (c : C) : ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ x.toSet ∧
        ∀ y ∈ apply K x, (∀ b ∈ B, y ∉ apply K b) →
          (y ∈ apply K c.val ↔ x ∈ apply K c.val) :=
      ih c.val (hCa c.property) (hW.mem_trans (hCa c.property) ha) x hxW
    choose B hBfin hBx hB using hOld
    have : Finite C := hCfin.to_subtype
    refine ⟨⋃ c, B c, Set.finite_iUnion hBfin, ?_, fun y hy hAvoid => ?_⟩
    · intro b hb
      obtain ⟨c, hc⟩ := Set.mem_iUnion.mp hb
      exact hBx c hc
    · refine hC y hy x (hx x hxW) fun c hc => hB ⟨c, hc⟩ y hy fun b hb => ?_
      exact hAvoid b (Set.mem_iUnion.mpr ⟨⟨c, hc⟩, hb⟩)
  · exact ⟨∅, Set.finite_empty, Set.empty_subset _, fun _ hy _ =>
      ⟨fun _ => hx _ ha, fun _ => hy⟩⟩
  · have hxNot : x ∉ apply K a := by
      intro h
      rcases ZFSet.mem_insert_iff.mp (hsub a ha h) with rfl | h'
      · exact ZFSet.mem_irrefl _ hax
      · exact ZFSet.mem_asymm hax h'
    refine ⟨{a}, Set.finite_singleton a, ?_, fun y _ hAvoid => ?_⟩
    · intro b hb
      exact (Set.mem_singleton_iff.mp hb).symm ▸ hax
    · exact iff_of_false (hAvoid a (Set.mem_singleton a)) hxNot

/-- The ordinal blocks and their complements are open in the internal topology determined
by finite exceptions to the blocks. -/
theorem basic_topology {K : ZFSet.{0}} (hk : K ∈ M)
    (hf : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) K)
    (hx : ∀ x ∈ aleph1In M, x ∈ apply K x)
    (hsub : ∀ x ∈ aleph1In M, apply K x ⊆ insert x x)
    (hdec : ∀ x ∈ aleph1In M, Decided x K (apply K x)) :
    ∃ T ∈ M, IsTopologyIn M (aleph1In M) T ∧
      (∀ U ∈ M, U ∈ T ↔ BasicOpen (aleph1In M) K U) ∧
      ∀ x ∈ aleph1In M, apply K x ∈ T ∧ (aleph1In M \ apply K x) ∈ T := by
  let W := aleph1In M
  have hW : W ∈ M := aleph1In_mem
  have hTrans := TransitiveModel.trans (M := M)
  let T := ZFSet.sep (BasicOpen W K) (TransitiveModel.powersetIn M W)
  have hT : T ∈ M :=
    TransitiveModel.sep_mem_of_definable (definable_basicOpen hW hk hf)
      (TransitiveModel.powersetIn_mem hW)
  have hMem {U : ZFSet.{0}} (hU : U ∈ M) : U ∈ T ↔ BasicOpen W K U := by
    change U ∈ ZFSet.sep (BasicOpen W K) (TransitiveModel.powersetIn M W) ↔ _
    rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hW]
    exact ⟨And.right, fun h => ⟨⟨hU, h.1⟩, h⟩⟩
  have hK (x : ZFSet.{0}) (hxW : x ∈ W) : apply K x ∈ M ∧ apply K x ⊆ W :=
    (TransitiveModel.mem_powersetIn hW).mp (apply_mem_codomain hf hxW)
  refine ⟨T, hT, ⟨?_, ?_, ?_, ?_⟩, fun _ hU => hMem hU, ?_⟩
  · exact (hMem hW).mpr ⟨fun _ h => h, fun x hxW =>
      ⟨∅, Set.finite_empty, Set.empty_subset _, fun _ hy _ => (hK x hxW).2 hy⟩⟩
  · exact fun U hU => ((hMem (hTrans hT hU)).mp hU).1
  · intro U hUT V hVT
    have hU := (hMem (hTrans hT hUT)).mp hUT
    have hV := (hMem (hTrans hT hVT)).mp hVT
    refine ⟨V ∩ U, (hMem (TransitiveModel.inter_mem (hTrans hT hVT) (hTrans hT hUT))).mpr ?_,
      fun _ _ => ZFSet.mem_inter⟩
    refine ⟨fun _ hp => hU.1 (ZFSet.mem_inter.mp hp).2, fun x hxVU => ?_⟩
    obtain ⟨hxV, hxU⟩ := ZFSet.mem_inter.mp hxVU
    obtain ⟨B, hBfin, hBx, hB⟩ := hU.2 x hxU
    obtain ⟨C, hCfin, hCx, hC⟩ := hV.2 x hxV
    exact ⟨B ∪ C, hBfin.union hCfin, Set.union_subset hBx hCx, fun y hy hAvoid =>
      ZFSet.mem_inter.mpr ⟨hC y hy (fun c hc => hAvoid c (Or.inr hc)),
        hB y hy (fun b hb => hAvoid b (Or.inl hb))⟩⟩
  · intro F hFM hFT
    refine ⟨ZFSet.sUnion F, (hMem (TransitiveModel.sUnion_mem hFM)).mpr ?_,
      fun _ _ => ZFSet.mem_sUnion⟩
    have hOpen (U : ZFSet.{0}) (hUF : U ∈ F) : BasicOpen W K U :=
      (hMem (hTrans hFM hUF)).mp (hFT hUF)
    refine ⟨?_, ?_⟩
    · intro x hxUF
      obtain ⟨U, hUF, hxU⟩ := ZFSet.mem_sUnion.mp hxUF
      exact (hOpen U hUF).1 hxU
    · intro x hxUF
      obtain ⟨U, hUF, hxU⟩ := ZFSet.mem_sUnion.mp hxUF
      obtain ⟨B, hBfin, hBx, hB⟩ := (hOpen U hUF).2 x hxU
      exact ⟨B, hBfin, hBx, fun y hy hAvoid => ZFSet.mem_sUnion.mpr ⟨U, hUF, hB y hy hAvoid⟩⟩
  · intro a ha
    have hLoc := locallyDecides (isOrdinal_aleph1In (M := M)) hx hsub hdec a ha
    refine ⟨(hMem (hK a ha).1).mpr ⟨(hK a ha).2, ?_⟩,
      (hMem (TransitiveModel.sdiff_mem hW (hK a ha).1)).mpr
        ⟨fun _ h => (ZFSet.mem_sdiff.mp h).1, ?_⟩⟩
    · intro x hxK
      obtain ⟨B, hBfin, hBx, hB⟩ := hLoc x ((hK a ha).2 hxK)
      exact ⟨B, hBfin, hBx, fun y hy hAvoid => (hB y hy hAvoid).mpr hxK⟩
    · intro x hxDiff
      obtain ⟨hxW, hxNot⟩ := ZFSet.mem_sdiff.mp hxDiff
      obtain ⟨B, hBfin, hBx, hB⟩ := hLoc x hxW
      exact ⟨B, hBfin, hBx, fun y hy hAvoid => ZFSet.mem_sdiff.mpr
        ⟨(hK x hxW).2 hy, fun hyK => hxNot ((hB y hy hAvoid).mp hyK)⟩⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
