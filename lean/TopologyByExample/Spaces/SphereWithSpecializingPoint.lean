/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# The 2-sphere with an open specializing point

We adjoin an open specializing point `none` to the 2-sphere `S² = EuclSphere 2` at a basepoint
`basepoint ∈ S²`: on `Space = Option (EuclSphere 2)`, a set `U ⊆ Space` is open iff `some ⁻¹' U` is
open in `S²` and `some basepoint ∈ U → none ∈ U`.

* **Deformation retraction onto `S²`:** `some : S² → Space` and `r : Space → S²` (sending
  `none ↦ basepoint`) satisfy `r ∘ some = id` and `some ∘ r ≃ id` via the continuous homotopy
  `H (t, some x) = some x`, `H (t, none) = if t = 0 then some basepoint else none`.
* **Simply connected & path-connected:** transferred from `S²` along the deformation retraction.
* **Not aspherical:** `S²` is a retract of `Space` and `¬ AsphericalSpace (EuclSphere 2)`.
* **Not arc-connected:** `{none}` is open in `Space`, so any injective path
  `γ : Path none (some basepoint)` would have `γ ⁻¹' {none} = {0}` open in `[0, 1]`, impossible.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace unitInterval
open TopologyByExample TopologyByExample.CWManifolds

namespace TopologyByExample.SphereWithSpecializingPoint

/-- The underlying 2-sphere. -/
abbrev S2 : Type := EuclSphere 2

/-- The chosen basepoint on `EuclSphere 2` at which the open specializing point is attached. -/
noncomputable def basepoint : S2 :=
  have : SimplyConnectedSpace S2 := sphere_simplyConnected
  Classical.choice inferInstance

/-- The underlying set `Option (EuclSphere 2)`. -/
abbrev Space : Type := Option S2

/-- Topology on `Option (EuclSphere 2)` where `U` is open iff `some ⁻¹' U` is open in `S²` and
`some basepoint ∈ U → none ∈ U`. -/
@[instance_reducible]
def topology : TopologicalSpace Space where
  IsOpen U := IsOpen (Option.some ⁻¹' U) ∧ (Option.some basepoint ∈ U → none ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ trivial⟩
  isOpen_inter := fun _ _ ⟨hs1, hs2⟩ ⟨ht1, ht2⟩ ↦
    ⟨hs1.inter ht1, fun ⟨h1, h2⟩ ↦ ⟨hs2 h1, ht2 h2⟩⟩
  isOpen_sUnion := fun _ hS ↦
    ⟨by
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1,
     fun ⟨U, hUS, hxU⟩ ↦ ⟨U, hUS, (hS U hUS).2 hxU⟩⟩

private theorem isOpen_singleton_none : @IsOpen Space topology {none} := by
  let _ : TopologicalSpace Space := topology
  refine ⟨?_, fun h ↦ by cases h⟩
  have : Option.some ⁻¹' ({none} : Set Space) = ∅ := by ext; simp
  rw [this]
  exact isOpen_empty

private theorem continuous_some : @Continuous S2 Space _ topology Option.some := by
  let _ : TopologicalSpace Space := topology
  exact continuous_def.2 fun _ hU ↦ hU.1

private noncomputable def ret : Space → S2
  | some x => x
  | none => basepoint

private theorem continuous_ret : @Continuous Space S2 topology _ ret := by
  let _ : TopologicalSpace Space := topology
  refine continuous_def.2 fun V hV ↦ ⟨?_, fun hx ↦ ?_⟩
  · have : Option.some ⁻¹' (ret ⁻¹' V) = V := by ext; simp [ret]
    rwa [this]
  · simpa [ret] using hx

/-- The deformation retraction homotopy `H : I × Space → Space` from `some ∘ ret` (`t = 0`) to `id`
(`t = 1`), fixing `some x` for all `x : S²`. -/
private noncomputable def defRetract (p : I × Space) : Space :=
  match p.2 with
  | some x => some x
  | none => if p.1 = 0 then some basepoint else none

private theorem continuous_defRetract :
    @Continuous (I × Space) Space (@instTopologicalSpaceProd I Space _ topology)
      topology defRetract := by
  let _ : TopologicalSpace Space := topology
  refine continuous_def.2 fun U hU ↦ ?_
  have hU_open : IsOpen U := hU
  by_cases hnone : none ∈ U
  · by_cases hx0 : some basepoint ∈ U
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
  · have hx0 : some basepoint ∉ U := fun h ↦ hnone (hU.2 h)
    have hpre : defRetract ⁻¹' U = univ ×ˢ U := by
      ext ⟨t, z⟩
      cases z with
      | none =>
        simp only [defRetract, mem_preimage, mem_prod, mem_univ, true_and, hnone, iff_false]
        split_ifs <;> assumption
      | some x => simp [defRetract]
    rw [hpre]
    exact isOpen_univ.prod hU_open

/-- `Space` with `topology` is simply connected. -/
theorem simplyConnectedSpace : @SimplyConnectedSpace Space topology := by
  let _ : TopologicalSpace Space := topology
  have : SimplyConnectedSpace S2 := sphere_simplyConnected
  have hjoin : ∀ z : Space, Joined (some basepoint) z := fun z ↦ by
    cases z with
    | some x =>
      obtain ⟨γ⟩ := PathConnectedSpace.joined basepoint x
      exact ⟨γ.map continuous_some⟩
    | none =>
      refine ⟨{
        toFun := fun t ↦ defRetract (t, none)
        continuous_toFun := continuous_defRetract.comp (continuous_id.prodMk continuous_const)
        source' := by simp [defRetract]
        target' := by simp [defRetract] }⟩
  have hpc : PathConnectedSpace Space :=
    ⟨⟨some basepoint⟩, fun y z ↦ (hjoin y).symm.trans (hjoin z)⟩
  have hloop : ∀ γ : Path (some basepoint) (some basepoint),
      γ.Homotopic (Path.refl (some basepoint)) := fun γ ↦ by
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
    obtain ⟨H2⟩ := SimplyConnectedSpace.paths_homotopic (γ.map continuous_ret) (Path.refl basepoint)
    have h3 : ((γ.map continuous_ret).map continuous_some).Homotopic (Path.refl (some basepoint)) :=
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
  have hp : ((α.trans p).trans β).Homotopic (Path.refl (some basepoint)) := hloop _
  have hq : ((α.trans q).trans β).Homotopic (Path.refl (some basepoint)) := hloop _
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

/-- `Space` with `topology` is path-preconnected. -/
theorem pathPreconnectedSpace : @PathPreconnectedSpace Space topology := by
  let _ : TopologicalSpace Space := topology
  have : SimplyConnectedSpace Space := simplyConnectedSpace
  infer_instance

/-- `Space` with `topology` is not aspherical. -/
theorem not_asphericalSpace : ¬ @AsphericalSpace Space topology := by
  let _ : TopologicalSpace Space := topology
  intro hA
  apply sphere_not_aspherical
  refine ⟨fun x n hn ↦ ?_⟩
  have hsub : Subsingleton (HomotopyGroup.Pi n Space (some x)) := hA.out (some x) n hn
  refine ⟨fun a b ↦ ?_⟩
  induction a using Quotient.inductionOn with | h f =>
  induction b using Quotient.inductionOn with | h g =>
  let fX : GenLoop (Fin n) Space (some x) :=
    ⟨⟨fun u ↦ some (f u), continuous_some.comp f.val.continuous⟩,
     fun u hu ↦ congrArg Option.some (f.property u hu)⟩
  let gX : GenLoop (Fin n) Space (some x) :=
    ⟨⟨fun u ↦ some (g u), continuous_some.comp g.val.continuous⟩,
     fun u hu ↦ congrArg Option.some (g.property u hu)⟩
  have hEq : (⟦fX⟧ : HomotopyGroup.Pi n Space (some x)) = ⟦gX⟧ := hsub.elim _ _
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

/-- `Space` with `topology` is not arc-connected. -/
theorem not_arcConnectedSpace : ¬ @ArcConnectedSpace Space topology := by
  let _ : TopologicalSpace Space := topology
  intro hArc
  obtain ⟨γ, hγ_inj⟩ := hArc.exists_injective_path none (some basepoint) (by simp)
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

end TopologyByExample.SphereWithSpecializingPoint
