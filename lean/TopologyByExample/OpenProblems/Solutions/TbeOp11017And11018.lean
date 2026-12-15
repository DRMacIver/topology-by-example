/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Resolution of `TBE-OP-11017` and `TBE-OP-11018`

We adjoin an open specializing point `none` to the 2-sphere `S² = EuclSphere 2` at a basepoint
`x₀ ∈ S²`: on `X = Option (EuclSphere 2)`, a set `U ⊆ X` is open iff `some ⁻¹' U` is open in `S²`
and `some x₀ ∈ U → none ∈ U`.

* **Deformation retraction onto `S²`:** `some : S² → X` and `r : X → S²` (sending `none ↦ x₀`)
  satisfy `r ∘ some = id` and `some ∘ r ≃ id` via the continuous homotopy
  `H (t, some x) = some x`, `H (t, none) = if t = 0 then some x₀ else none`.
* **Simply connected & path-connected:** transferred from `S²` along the deformation retraction.
* **Not aspherical:** `S²` is a retract of `X` and `¬ AsphericalSpace (EuclSphere 2)`.
* **Not arc-connected:** `{none}` is open in `X`, so any injective path `γ : Path none (some x₀)`
  would have `γ ⁻¹' {none} = {0}` open in `[0, 1]`, impossible.

This resolves both `TBE-OP-11018` and `TBE-OP-11017` affirmatively in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval
open TopologyByExample TopologyByExample.CWManifolds
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11017And11018

private abbrev S2 : Type := EuclSphere 2

private noncomputable def x₀ : S2 :=
  have : SimplyConnectedSpace S2 := sphere_simplyConnected
  Classical.choice inferInstance

private abbrev X : Type := Option S2

/-- Topology on `Option S2` where `U` is open iff `some ⁻¹' U` is open in `S2` and
`some x₀ ∈ U → none ∈ U`. -/
private abbrev instTopX : TopologicalSpace X where
  IsOpen U := IsOpen (Option.some ⁻¹' U) ∧ (Option.some x₀ ∈ U → none ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ trivial⟩
  isOpen_inter := fun _ _ ⟨hs1, hs2⟩ ⟨ht1, ht2⟩ ↦
    ⟨hs1.inter ht1, fun ⟨h1, h2⟩ ↦ ⟨hs2 h1, ht2 h2⟩⟩
  isOpen_sUnion := fun _ hS ↦
    ⟨by
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1,
     fun ⟨U, hUS, hxU⟩ ↦ ⟨U, hUS, (hS U hUS).2 hxU⟩⟩

private theorem isOpen_singleton_none :
    @IsOpen X instTopX {none} := by
  let _ : TopologicalSpace X := instTopX
  refine ⟨?_, fun h ↦ by cases h⟩
  have : Option.some ⁻¹' ({none} : Set X) = ∅ := by ext; simp
  rw [this]
  exact isOpen_empty

private theorem continuous_some :
    @Continuous S2 X _ instTopX Option.some := by
  let _ : TopologicalSpace X := instTopX
  exact continuous_def.2 fun _ hU ↦ hU.1

private noncomputable def ret : X → S2
  | some x => x
  | none => x₀

private theorem continuous_ret :
    @Continuous X S2 instTopX _ ret := by
  let _ : TopologicalSpace X := instTopX
  refine continuous_def.2 fun V hV ↦ ⟨?_, fun hx ↦ ?_⟩
  · have : Option.some ⁻¹' (ret ⁻¹' V) = V := by ext; simp [ret]
    rwa [this]
  · simpa [ret] using hx

/-- The deformation retraction homotopy `H : I × X → X` from `some ∘ ret` (`t = 0`) to `id`
(`t = 1`), fixing `some x` for all `x : S2`. -/
private noncomputable def defRetract (p : I × X) : X :=
  match p.2 with
  | some x => some x
  | none => if p.1 = 0 then some x₀ else none

private theorem continuous_defRetract :
    @Continuous (I × X) X (@instTopologicalSpaceProd I X _ instTopX) instTopX defRetract := by
  let _ : TopologicalSpace X := instTopX
  refine continuous_def.2 fun U hU ↦ ?_
  have hU_open : IsOpen U := hU
  by_cases hnone : none ∈ U
  · by_cases hx0 : some x₀ ∈ U
    · have hpre : defRetract ⁻¹' U = univ ×ˢ U := by
        ext ⟨t, z⟩
        cases z with
        | none =>
          simp only [defRetract, mem_preimage, mem_prod, mem_univ, true_and, hnone, iff_true]
          split_ifs <;> assumption
        | some x => simp [defRetract]
      rw [hpre]
      exact isOpen_univ.prod hU_open
    · have hU_sub : IsOpen (U \ {none}) := by
        refine ⟨?_, fun h ↦ (hx0 h.1).elim⟩
        have : Option.some ⁻¹' (U \ {none}) = Option.some ⁻¹' U := by ext; simp
        rw [this]; exact hU.1
      have hpre : defRetract ⁻¹' U = (univ ×ˢ (U \ {none})) ∪ (({(0 : I)}ᶜ) ×ˢ {none}) := by
        ext ⟨t, z⟩
        cases z with
        | none =>
          simp only [defRetract, mem_preimage, mem_union, mem_prod, mem_univ, Set.mem_sdiff,
            mem_singleton_iff, not_true_eq_false, and_false, false_or, mem_compl_iff, and_true]
          split_ifs with ht
          · simp [ht, hx0]
          · simp [ht, hnone]
        | some x => simp [defRetract]
      rw [hpre]
      exact (isOpen_univ.prod hU_sub).union
        (isClosed_singleton.isOpen_compl.prod isOpen_singleton_none)
  · have hx0 : some x₀ ∉ U := fun h ↦ hnone (hU.2 h)
    have hpre : defRetract ⁻¹' U = univ ×ˢ U := by
      ext ⟨t, z⟩
      cases z with
      | none =>
        simp only [defRetract, mem_preimage, mem_prod, mem_univ, true_and, hnone, iff_false]
        split_ifs <;> assumption
      | some x => simp [defRetract]
    rw [hpre]
    exact isOpen_univ.prod hU_open

private theorem simplyConnected_X : @SimplyConnectedSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  have : SimplyConnectedSpace S2 := sphere_simplyConnected
  have hjoin : ∀ z : X, Joined (some x₀) z := fun z ↦ by
    cases z with
    | some x =>
      obtain ⟨γ⟩ := PathConnectedSpace.joined x₀ x
      exact ⟨γ.map continuous_some⟩
    | none =>
      refine ⟨{
        toFun := fun t ↦ defRetract (t, none)
        continuous_toFun := continuous_defRetract.comp (continuous_id.prodMk continuous_const)
        source' := by simp [defRetract]
        target' := by simp [defRetract] }⟩
  have hpc : PathConnectedSpace X :=
    ⟨⟨some x₀⟩, fun y z ↦ (hjoin y).symm.trans (hjoin z)⟩
  have hloop : ∀ γ : Path (some x₀) (some x₀), γ.Homotopic (Path.refl (some x₀)) := fun γ ↦ by
    have h1 : γ.Homotopic ((γ.map continuous_ret).map continuous_some) := by
      refine ⟨{
        toFun := fun p ↦ defRetract (σ p.1, γ p.2)
        continuous_toFun := continuous_defRetract.comp
          ((continuous_symm.comp continuous_fst).prodMk (γ.continuous.comp continuous_snd))
        map_zero_left := fun t ↦ by
          change defRetract (σ 0, γ t) = γ t
          rw [unitInterval.symm_zero]
          cases γ t <;> simp [defRetract]
        map_one_left := fun t ↦ by
          change defRetract (σ 1, γ t) = some (ret (γ t))
          rw [unitInterval.symm_one]
          cases γ t <;> simp [defRetract, ret]
        prop' := fun s t ht ↦ by
          rcases ht with rfl | rfl
          · change defRetract (σ s, γ 0) = γ 0
            rw [γ.source]; rfl
          · change defRetract (σ s, γ 1) = γ 1
            rw [γ.target]; rfl }⟩
    obtain ⟨H2⟩ := SimplyConnectedSpace.paths_homotopic (γ.map continuous_ret) (Path.refl x₀)
    have h3 : ((γ.map continuous_ret).map continuous_some).Homotopic (Path.refl (some x₀)) :=
      ⟨{ toFun := fun p ↦ some (H2 p)
         continuous_toFun := continuous_some.comp H2.continuous
         map_zero_left := fun t ↦ congrArg Option.some (H2.map_zero_left t)
         map_one_left := fun t ↦ congrArg Option.some (H2.map_one_left t)
         prop' := fun s t ht ↦ congrArg Option.some (H2.prop' s t ht) }⟩
    exact h1.trans h3
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨hpc, fun x y ↦ ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩⟩
  obtain ⟨α⟩ := hjoin x
  obtain ⟨β⟩ := (hjoin y).symm
  have hp : ((α.trans p).trans β).Homotopic (Path.refl (some x₀)) := hloop _
  have hq : ((α.trans q).trans β).Homotopic (Path.refl (some x₀)) := hloop _
  have hpq : ((α.trans p).trans β).Homotopic ((α.trans q).trans β) := hp.trans hq.symm
  have hcancel : ∀ r : Path x y,
      (α.symm.trans (((α.trans r).trans β).trans β.symm)).Homotopic r := fun r ↦ by
    have h1 : (((α.trans r).trans β).trans β.symm).Homotopic (α.trans r) :=
      (Path.Homotopic.trans_assoc _ _ _).trans
        (((Path.Homotopic.refl _).hcomp (Path.Homotopic.trans_symm β)).trans
          (Path.Homotopic.trans_refl _))
    exact ((Path.Homotopic.refl α.symm).hcomp h1).trans
      ((Path.Homotopic.trans_assoc _ _ _).symm.trans
        (((Path.Homotopic.symm_trans α).hcomp (Path.Homotopic.refl r)).trans
          (Path.Homotopic.refl_trans r)))
  exact (hcancel p).symm.trans
    (((Path.Homotopic.refl α.symm).hcomp (hpq.hcomp (Path.Homotopic.refl β.symm))).trans
      (hcancel q))

private theorem not_aspherical_X : ¬ @AsphericalSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  intro hA
  apply sphere_not_aspherical
  refine ⟨fun x n hn ↦ ?_⟩
  have hsub : Subsingleton (HomotopyGroup.Pi n X (some x)) := hA.out (some x) n hn
  refine ⟨fun a b ↦ ?_⟩
  induction a using Quotient.inductionOn with | h f =>
  induction b using Quotient.inductionOn with | h g =>
  let fX : GenLoop (Fin n) X (some x) :=
    ⟨⟨fun u ↦ some (f u), continuous_some.comp f.val.continuous⟩,
     fun u hu ↦ congrArg Option.some (f.property u hu)⟩
  let gX : GenLoop (Fin n) X (some x) :=
    ⟨⟨fun u ↦ some (g u), continuous_some.comp g.val.continuous⟩,
     fun u hu ↦ congrArg Option.some (g.property u hu)⟩
  have hEq : (⟦fX⟧ : HomotopyGroup.Pi n X (some x)) = ⟦gX⟧ := hsub.elim _ _
  obtain ⟨H⟩ := Quotient.exact hEq
  apply Quotient.sound
  refine ⟨{
    toContinuousMap := ⟨fun p ↦ ret (H p), continuous_ret.comp H.continuous⟩
    map_zero_left := fun u ↦ by
      change ret (H.toFun (0, u)) = f u
      rw [H.map_zero_left]; rfl
    map_one_left := fun u ↦ by
      change ret (H.toFun (1, u)) = g u
      rw [H.map_one_left]; rfl
    prop' := fun t u hu ↦ by
      change ret (H.toFun (t, u)) = f u
      have hp := H.prop' t u hu
      change H.toFun (t, u) = some (f u) at hp
      rw [hp]; rfl }⟩

private theorem not_injectivelyPathConnected_X : ¬ @InjectivelyPathConnectedSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  intro hArc
  obtain ⟨γ, hγ_inj⟩ := hArc.exists_injective_path none (some x₀) (by simp)
  have hpre_open : IsOpen (γ ⁻¹' {none}) := isOpen_singleton_none.preimage γ.continuous
  have hpre_eq : γ ⁻¹' {none} = {(0 : I)} := by
    ext t
    simp only [mem_preimage, mem_singleton_iff]
    exact ⟨fun ht ↦ hγ_inj (ht.trans γ.source.symm), fun ht ↦ ht ▸ γ.source⟩
  rw [hpre_eq] at hpre_open
  have hnot_open : ¬ IsOpen ({(0 : I)} : Set I) := by
    intro h0
    have hclopen : IsClopen ({(0 : I)} : Set I) := ⟨isClosed_singleton, h0⟩
    rcases isClopen_iff.1 hclopen with h | h
    · exact absurd (Set.mem_singleton (0 : I)) (by rw [h]; exact notMem_empty _)
    · have : (1 : I) ∈ ({(0 : I)} : Set I) := h ▸ mem_univ (1 : I)
      exact zero_ne_one (mem_singleton_iff.1 this).symm
  exact hnot_open hpre_open

/-- Resolution of `TBE-OP-11018`: `Option (EuclSphere 2)` with an open specializing point at `x₀`
is simply connected, not arc-connected, and not aspherical. -/
theorem curated100Frontier11018 : Curated100Frontier11018 :=
  ⟨X, instTopX, simplyConnected_X, (fun hh ↦ (not_injectivelyPathConnected_X)
      (@TopologyByExample.ArcConnectedSpace.injectivelyPathConnectedSpace _ instTopX hh)),
      not_aspherical_X⟩

/-- Resolution of `TBE-OP-11017`: the same space is path-connected, not arc-connected, and not
aspherical. -/
theorem curated100Frontier11017 : Curated100Frontier11017 := by
  let _ : TopologicalSpace X := instTopX
  have : SimplyConnectedSpace X := simplyConnected_X
  exact ⟨X, instTopX, inferInstance, (fun hh ↦ (not_injectivelyPathConnected_X)
      (@TopologyByExample.ArcConnectedSpace.injectivelyPathConnectedSpace _ instTopX hh)),
      not_aspherical_X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11017And11018
