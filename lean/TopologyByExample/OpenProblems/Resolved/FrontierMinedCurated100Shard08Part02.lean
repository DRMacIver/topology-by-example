/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Normed.Order.Lattice
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Instances.Rat
import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.Sober
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
public import TopologyByExample.Spaces.BernsteinMichaelLine
public import TopologyByExample.Spaces.BetaNatClusterClosure
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.CountableExceptionHedgehog
public import TopologyByExample.Spaces.FiniteModificationPower
public import TopologyByExample.Spaces.HewittCondensedBernsteinNiemytzki
public import TopologyByExample.Spaces.IsolatedRationalsLine
public import TopologyByExample.Spaces.LexicographicPlaneGroup
public import TopologyByExample.Spaces.MadNoetherian
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.RationalComb
public import TopologyByExample.Spaces.RealDirectSumWedge
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.ShrinkingBouquet
public import TopologyByExample.Spaces.SierpinskiSum
public import TopologyByExample.Spaces.SparseTwin035
public import TopologyByExample.Spaces.SparseTwin042
public import TopologyByExample.Spaces.SparseTwin048
public import TopologyByExample.Spaces.TraceCodeSpace
public import TopologyByExample.Spaces.UnitIntervalUpperENat
public import TopologyByExample.Spaces.UpperUnitIntervalHalf
public import TopologyByExample.Theorems.CWDispersion
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.HyperconnectedDispersion
public import TopologyByExample.Theorems.NoetherianLocallyPathConnected
public import TopologyByExample.Theorems.SierpinskiProduct
public import TopologyByExample.Theorems.SparseTwin074
public import TopologyByExample.Theorems.SubmetrizableCccCard
public import TopologyByExample.Theorems.TinyBundle015
import TopologyByExample.Spaces.QuasicomponentPairs
import TopologyByExample.Theorems.Consolidated.KorovinOrbits

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard08Part02`

Consolidated from 48 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp10996.lean
section _Consolidated_001

/-!
# TBE-OP-10996

TBE-OP-10996 has a positive answer: `Bouquet` has a countable dispersion set, is locally arc
connected, and is not well-filtered. The proof uses `TopologyByExample.Spaces.ShrinkingBouquet`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10996

open TopologyByExample.ShrinkingBouquet

/-- TBE-OP-10996 has a positive answer: `Bouquet` has a countable dispersion set, is locally arc
connected, and is not well-filtered. -/
theorem curated100Frontier10996 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10996 :=
  ⟨ShrinkingBouquet.Bouquet, inferInstance, inferInstance, inferInstance,
    ShrinkingBouquet.Bouquet.notWellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10996

end
end _Consolidated_001

-- Source: TbeOp11001.lean
section _Consolidated_002

/-!
# Totally separated linearly orderable spaces are zero-dimensional (TBE-OP-11001)

Every totally separated space with the order topology of a linear order is zero-dimensional
(`TopologyByExample.zeroDimensionalSpace_of_orderTopology_of_totallySeparated`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11001

/-- TBE-OP-11001 has a negative answer: every totally separated linearly orderable space is
zero-dimensional. -/
theorem not_curated100Frontier11001 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11001 := by
  rintro ⟨X, _, ⟨o, ho⟩, hT, hZ⟩
  let := o
  exact hZ zeroDimensionalSpace_of_orderTopology_of_totallySeparated


end TopologyByExample.OpenProblems.Solutions.TbeOp11001

end
end _Consolidated_002

-- Source: TbeOp11003.lean
section _Consolidated_003

/-!
# TBE-OP-11003

TBE-OP-11003: there is a locally arc connected Noetherian space that is not radial. The proof uses
`TopologyByExample.Spaces.MadNoetherian`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11003

/-- TBE-OP-11003: there is a locally arc connected Noetherian space that is not radial. -/
theorem curated100Frontier11003 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11003 :=
  ⟨MadNoetherian.Space, inferInstance, MadNoetherian.locallyInjectivelyPathConnectedSpace,
    MadNoetherian.noetherianSpace, MadNoetherian.not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11003

end
end _Consolidated_003

-- Source: TbeOp11009And11010.lean
section _Consolidated_004

/-!
# Resolutions of `TBE-OP-11009` and `TBE-OP-11010`

Every Noetherian well-filtered space is quasi-sober, and every Noetherian quasi-sober (in
particular, Noetherian sober) space has finitely many irreducible components each with a generic
point, hence a finite dense subset (so it is separable). This refutes both `TBE-OP-11009` and
`TBE-OP-11010` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11009And11010

/-- Refutation of `TBE-OP-11009`: every Noetherian sober space is separable. -/
theorem not_curated100Frontier11009 : ¬ Curated100Frontier11009 := by
  rintro ⟨X, _, _, hSob, hNotSep⟩
  have _ : QuasiSober X := hSob.toQuasiSober
  exact hNotSep noetherian_quasiSober_separable

/-- Refutation of `TBE-OP-11010`: every Noetherian well-filtered space is separable. -/
theorem not_curated100Frontier11010 : ¬ Curated100Frontier11010 := by
  rintro ⟨X, _, _, _, hNotSep⟩
  exact hNotSep noetherian_wellFiltered_separable

end TopologyByExample.OpenProblems.Solutions.TbeOp11009And11010

end
end _Consolidated_004

-- Source: TbeOp11017And11018.lean
section _Consolidated_005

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
  have : Option.some ⁻¹' ({none} : Set X) = ∅ := by ext; simp only [mem_preimage,
      mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]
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
  · have : Option.some ⁻¹' (ret ⁻¹' V) = V := by ext; simp only [mem_preimage, ret]
    rwa [this]
  · simpa only [mem_preimage, ret] using hx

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
        | some x => simp only [mem_preimage, defRetract, mem_prod, mem_univ, true_and]
      rw [hpre]
      exact isOpen_univ.prod hU_open
    · have hU_sub : IsOpen (U \ {none}) := by
        refine ⟨?_, fun h ↦ (hx0 h.1).elim⟩
        have : Option.some ⁻¹' (U \ {none}) = Option.some ⁻¹' U := by ext; simp only [
            preimage_sdiff, mem_sdiff, mem_preimage, mem_singleton_iff, reduceCtorEq,
            not_false_eq_true, and_true]
        rw [this]; exact hU.1
      have hpre : defRetract ⁻¹' U = (univ ×ˢ (U \ {none})) ∪ (({(0 : I)}ᶜ) ×ˢ {none}) := by
        ext ⟨t, z⟩
        cases z with
        | none =>
          simp only [defRetract, mem_preimage, mem_union, mem_prod, mem_univ, Set.mem_sdiff,
            mem_singleton_iff, not_true_eq_false, and_false, false_or, mem_compl_iff, and_true]
          split_ifs with ht
          · simp only [hx0, ht, not_true_eq_false]
          · simp only [hnone, ht, not_false_eq_true]
        | some x => simp only [mem_preimage, defRetract, mem_union, mem_prod, mem_univ, mem_sdiff,
            mem_singleton_iff, reduceCtorEq, not_false_eq_true, and_true, true_and, mem_compl_iff,
            and_false, or_false]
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
      | some x => simp only [mem_preimage, defRetract, mem_prod, mem_univ, true_and]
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
        source' := by simp only [defRetract, ↓reduceIte]
        target' := by simp only [defRetract, one_ne_zero, ↓reduceIte] }⟩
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

end
end _Consolidated_005

-- Source: TbeOp11021.lean
section _Consolidated_006

/-!
# CW-complexes with a countable dispersion set are Baire spaces (TBE-OP-11021)

A CW-complex in which the complement of a countable set is totally disconnected has no cells of
dimension two or more (`TopologyByExample.CWDispersion.isEmpty_cell_of_two_le`), and a CW-complex
of dimension at most one is Fréchet–Urysohn and a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.CWDispersion

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11021

/-- **TBE-OP-11021**: a CW-complex with a countable dispersion set is a Baire space. -/
theorem not_curated100Frontier11021 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11021 := by
  rintro ⟨X, _, hcw, ⟨D, hD, htd⟩, hb⟩
  have := hcw.t2
  obtain ⟨cw⟩ := hcw.cw
  exact hb (baireSpace_of_dim_le_one fun _ hn ↦ isEmpty_cell_of_two_le hD htd hn)

end TopologyByExample.OpenProblems.Solutions.TbeOp11021

end
end _Consolidated_006

-- Source: TbeOp11022.lean
section _Consolidated_007

/-!
# The rational grid (TBE-OP-11022)

The rational grid is the set of points of the plane with at least one rational coordinate.

* It is locally path connected: in an open square around a point of the grid, every point of
  the grid is joined to a fixed point with both coordinates rational by at most two segments,
  each on a horizontal or vertical line with rational coordinate. A Hausdorff locally path
  connected space is locally arc connected.
* The points with both coordinates rational form a countable dispersion set: for a rational
  `c`, no other point of the grid lies on the lines `x + y = c` and `x - y = c`, and these lines
  separate any two distinct points.
* It is not a Baire space: it is the union of countably many rational horizontal and vertical
  lines, each closed with empty interior.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11022

namespace RationalGrid

/-- The rational grid: the points of the plane with at least one rational coordinate. -/
def grid : Set (ℝ × ℝ) := {p | (∃ q : ℚ, p.1 = q) ∨ ∃ q : ℚ, p.2 = q}

/-- The points of the plane with both coordinates rational. -/
def ratPts : Set (ℝ × ℝ) := range fun q : ℚ × ℚ ↦ ((q.1 : ℝ), (q.2 : ℝ))

theorem memBall {c p : ℝ × ℝ} {ε : ℝ} :
    p ∈ ball c ε ↔ |p.1 - c.1| < ε ∧ |p.2 - c.2| < ε := by
  rw [mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq, max_lt_iff]

/-- A segment inside an open ball and on a line of the grid lies in the grid. -/
theorem joinedFst {c : ℝ × ℝ} {ε : ℝ} (q : ℚ) {x y : ℝ × ℝ} (hx : x ∈ ball c ε)
    (hy : y ∈ ball c ε) (hxq : x.1 = q) (hyq : y.1 = q) : JoinedIn (ball c ε ∩ grid) x y := by
  refine JoinedIn.of_segment_subset ?_
  have hconv : Convex ℝ (ball c ε ∩ Prod.fst ⁻¹' {(q : ℝ)}) :=
    (convex_ball c ε).inter ((convex_singleton _).linear_preimage (LinearMap.fst ℝ ℝ ℝ))
  refine (hconv.segment_subset ⟨hx, hxq⟩ ⟨hy, hyq⟩).trans ?_
  rintro z ⟨hz, hzq⟩
  exact ⟨hz, Or.inl ⟨q, hzq⟩⟩

/-- A segment inside an open ball and on a line of the grid lies in the grid. -/
theorem joinedSnd {c : ℝ × ℝ} {ε : ℝ} (q : ℚ) {x y : ℝ × ℝ} (hx : x ∈ ball c ε)
    (hy : y ∈ ball c ε) (hxq : x.2 = q) (hyq : y.2 = q) : JoinedIn (ball c ε ∩ grid) x y := by
  refine JoinedIn.of_segment_subset ?_
  have hconv : Convex ℝ (ball c ε ∩ Prod.snd ⁻¹' {(q : ℝ)}) :=
    (convex_ball c ε).inter ((convex_singleton _).linear_preimage (LinearMap.snd ℝ ℝ ℝ))
  refine (hconv.segment_subset ⟨hx, hxq⟩ ⟨hy, hyq⟩).trans ?_
  rintro z ⟨hz, hzq⟩
  exact ⟨hz, Or.inr ⟨q, hzq⟩⟩

/-- The trace of an open ball on the grid is path connected. -/
theorem isPathConnectedBall (c : ℝ × ℝ) {ε : ℝ} (hε : 0 < ε) :
    IsPathConnected (ball c ε ∩ grid) := by
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (sub_lt_self c.1 hε)
  obtain ⟨s, hs1, hs2⟩ := exists_rat_btwn (sub_lt_self c.2 hε)
  have hlt (a b : ℝ) (h1 : b - ε < a) (h2 : a < b) : |a - b| < ε := by
    rw [abs_lt]; constructor <;> linarith
  have hr : |(r : ℝ) - c.1| < ε := hlt _ _ hr1 hr2
  have hs : |(s : ℝ) - c.2| < ε := hlt _ _ hs1 hs2
  have hbase : ((r : ℝ), (s : ℝ)) ∈ ball c ε := memBall.2 ⟨hr, hs⟩
  refine ⟨((r : ℝ), (s : ℝ)), ⟨hbase, Or.inl ⟨r, rfl⟩⟩, fun {p} hp ↦ ?_⟩
  obtain ⟨hpb, hpg⟩ := hp
  have hp' := memBall.1 hpb
  rcases hpg with ⟨q, hq⟩ | ⟨q, hq⟩
  · have hm : ((q : ℝ), (s : ℝ)) ∈ ball c ε := memBall.2 ⟨hq ▸ hp'.1, hs⟩
    exact (joinedSnd s hbase hm rfl rfl).trans (joinedFst q hm hpb rfl hq)
  · have hm : ((r : ℝ), (q : ℝ)) ∈ ball c ε := memBall.2 ⟨hr, hq ▸ hp'.2⟩
    exact (joinedFst r hbase hm rfl rfl).trans (joinedSnd q hm hpb rfl hq)

/-- The rational grid is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace grid := by
  refine LocallyPathConnectedSpace.of_bases (p := fun _ ε ↦ 0 < ε)
    (s := fun x ε ↦ Subtype.val ⁻¹' (ball x.val ε ∩ grid)) (fun x ↦ ?_) fun x ε hε ↦
      (isPathConnectedBall x.val hε).preimage_coe inter_subset_right
  rw [nhds_subtype]
  refine (nhds_basis_ball.comap Subtype.val).congr (fun _ ↦ Iff.rfl) fun ε _ ↦ ?_
  ext z
  exact ⟨fun h ↦ ⟨h, z.property⟩, fun h ↦ h.1⟩

/-- The rational grid is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace grid := by
  have := locallyPathConnectedSpace
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := grid)
  exact .of_locallyInjectivelyPathConnectedSpace

/-- A real function on the grid that never takes a rational value on a preconnected set is
constant on it. -/
theorem eqOfPreconnected {t : Set grid} (ht : IsPreconnected t) {φ : grid → ℝ}
    (hφ : Continuous φ) (hrat : ∀ p ∈ t, ∀ c : ℚ, φ p ≠ c) {x y : grid} (hx : x ∈ t)
    (hy : y ∈ t) : φ x = φ y := by
  have himg := ht.image φ hφ.continuousOn
  have key {a b : grid} (ha : a ∈ t) (hb : b ∈ t) : ¬ φ a < φ b := fun hlt ↦ by
    obtain ⟨c, hc1, hc2⟩ := exists_rat_btwn hlt
    obtain ⟨p, hp, hpc⟩ :=
      himg.Icc_subset (mem_image_of_mem φ ha) (mem_image_of_mem φ hb) ⟨hc1.le, hc2.le⟩
    exact hrat p hp c hpc
  exact le_antisymm (not_lt.1 (key hy hx)) (not_lt.1 (key hx hy))

/-- The points with both coordinates rational form a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet grid := by
  refine ⟨⟨Subtype.val ⁻¹' ratPts, (countable_range _).preimage Subtype.val_injective, ?_⟩⟩
  intro t hts ht x hx y hy
  have hnot (p : grid) (hp : p ∈ t) (a b : ℚ) (h1 : p.val.1 = a) (h2 : p.val.2 = b) : False :=
    hts hp ⟨(a, b), Prod.ext h1.symm h2.symm⟩
  have hsum : x.val.1 + x.val.2 = y.val.1 + y.val.2 := by
    refine eqOfPreconnected ht (φ := fun p ↦ p.val.1 + p.val.2) (by fun_prop)
      (fun p hp c hc ↦ ?_) hx hy
    rcases p.property with ⟨q, hq⟩ | ⟨q, hq⟩
    · exact hnot p hp q (c - q) hq (by push_cast; linarith)
    · exact hnot p hp (c - q) q (by push_cast; linarith) hq
  have hdiff : x.val.1 - x.val.2 = y.val.1 - y.val.2 := by
    refine eqOfPreconnected ht (φ := fun p ↦ p.val.1 - p.val.2) (by fun_prop)
      (fun p hp c hc ↦ ?_) hx hy
    rcases p.property with ⟨q, hq⟩ | ⟨q, hq⟩
    · exact hnot p hp q (q - c) hq (by push_cast; linarith)
    · exact hnot p hp (c + q) q (by push_cast; linarith) hq
  exact Subtype.ext (Prod.ext (by linarith) (by linarith))

/-- The lines of the grid, indexed by a rational and a choice of direction. -/
def line : ℚ × Bool → Set grid
  | (q, true) => {x | x.val.1 = q}
  | (q, false) => {x | x.val.2 = q}

/-- The rational grid is not a Baire space. -/
theorem notBaireSpace : ¬ BaireSpace grid := by
  intro hB
  have hne : Nonempty grid := ⟨⟨(0, 0), Or.inl ⟨0, by simp only [Rat.cast_zero]⟩⟩⟩
  have hclosed : ∀ i, IsClosed (line i) := by
    rintro ⟨q, _ | _⟩
    · exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const
    · exact isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  have hunion : ⋃ i, line i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases x.property with ⟨q, hq⟩ | ⟨q, hq⟩
    · exact mem_iUnion.2 ⟨(q, true), hq⟩
    · exact mem_iUnion.2 ⟨(q, false), hq⟩
  obtain ⟨i, y, hy⟩ := nonempty_interior_of_iUnion_of_closed hclosed hunion
  have hnhds : line i ∈ 𝓝 y := mem_interior_iff_mem_nhds.1 hy
  rw [nhds_subtype] at hnhds
  obtain ⟨ε, hε, hsub⟩ := (nhds_basis_ball.comap Subtype.val).mem_iff.1 hnhds
  have h2 : 0 < ε / 2 := half_pos hε
  have habs : |ε / 2| < ε := by rw [abs_of_pos h2]; linarith
  have hrat (a : ℝ) : ∃ s : ℚ, |(s : ℝ) - a| < ε := by
    obtain ⟨s, hs1, hs2⟩ := exists_rat_btwn (lt_add_of_pos_right a hε)
    exact ⟨s, by rw [abs_lt]; constructor <;> linarith⟩
  obtain ⟨q, _ | _⟩ := i
  · obtain ⟨s, hs⟩ := hrat y.val.1
    have hz : ((s : ℝ), y.val.2 + ε / 2) ∈ ball y.val ε :=
      memBall.2 ⟨hs, by simpa only [add_sub_cancel_left] using habs⟩
    have := hsub (show (⟨_, Or.inl ⟨s, rfl⟩⟩ : grid) ∈ Subtype.val ⁻¹' ball y.val ε from hz)
    have hyq : y.val.2 = q := hsub (mem_ball_self hε)
    change y.val.2 + ε / 2 = q at this
    linarith
  · obtain ⟨s, hs⟩ := hrat y.val.2
    have hz : (y.val.1 + ε / 2, (s : ℝ)) ∈ ball y.val ε :=
      memBall.2 ⟨by simpa only [add_sub_cancel_left] using habs, hs⟩
    have := hsub (show (⟨_, Or.inr ⟨s, rfl⟩⟩ : grid) ∈ Subtype.val ⁻¹' ball y.val ε from hz)
    have hyq : y.val.1 = q := hsub (mem_ball_self hε)
    change y.val.1 + ε / 2 = q at this
    linarith

end RationalGrid

/-- `Curated100Frontier11022` holds: the rational grid has a countable dispersion set, is locally
arc connected, and is not a Baire space. -/
theorem curated100Frontier11022 : OpenProblems.FrontierMined.Curated100Frontier11022 :=
  ⟨RationalGrid.grid, inferInstance, RationalGrid.hasCountableDispersionSet,
    RationalGrid.locallyArcConnectedSpace, RationalGrid.notBaireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11022

end
end _Consolidated_007

-- Source: TbeOp11023.lean
section _Consolidated_008

/-!
# Resolution of `TBE-OP-11023`

By the Banach category theorem (`TopologyByExample.isMeagre_sUnion_open`), every homogeneous
topological space of the second category (`¬ IsMeagre Set.univ`) is a Baire space
(`TopologyByExample.homogeneous_not_isMeagre_univ_baireSpace`). This refutes `TBE-OP-11023` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11023

/-- Resolution of `TBE-OP-11023`: no homogeneous second-category space fails to be Baire. -/
theorem not_curated100Frontier11023 : ¬ Curated100Frontier11023 := by
  rintro ⟨X, inst, hHom, hSec, hNotBaire⟩
  exact hNotBaire (@homogeneous_not_isMeagre_univ_baireSpace X inst hHom hSec)

end TopologyByExample.OpenProblems.Solutions.TbeOp11023

end
end _Consolidated_008

-- Source: TbeOp11025.lean
section _Consolidated_009

/-!
# Pseudocompact zero-dimensional spaces are Baire spaces (TBE-OP-11025)

Let `X` be pseudocompact with a basis of clopen sets, let `f n` be dense open sets and `U` a
nonempty open set. Choose nonempty clopen sets `C 0 ⊇ C 1 ⊇ ⋯` with `C 0 ⊆ U ∩ f 0` and
`C (n + 1) ⊆ C n ∩ f (n + 1)`. If the `C n` had empty intersection, the function sending `x` to
the least `n` with `x ∉ C n` would be locally constant, hence continuous, and unbounded, which is
impossible. So `U` meets `⋂ n, f n`. No separation axiom is assumed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11025

variable {X : Type*} [TopologicalSpace X]

/-- In a pseudocompact space, a decreasing sequence of nonempty clopen sets has nonempty
intersection. -/
theorem iInter_nonempty_of_antitone [PseudocompactSpace X] (C : ℕ → Set X)
    (hC : ∀ n, IsClopen (C n)) (hne : ∀ n, (C n).Nonempty) (hanti : Antitone C) :
    (⋂ n, C n).Nonempty := by
  by_contra hempty
  have hex : ∀ x, ∃ n, x ∉ C n := by
    intro x
    by_contra h
    push Not at h
    exact hempty ⟨x, mem_iInter.2 h⟩
  classical
  let F : X → ℕ := fun x ↦ Nat.find (hex x)
  have hfiber : ∀ k, F ⁻¹' {k} = (⋂ j ∈ {j | j < k}, C j) ∩ (C k)ᶜ := by
    intro k
    ext x
    simp only [mem_preimage, mem_singleton_iff, F, Nat.find_eq_iff, mem_inter_iff, mem_iInter,
      mem_compl_iff, not_not]
    tauto
  have hF : Continuous F := by
    refine (IsLocallyConstant.iff_isOpen_fiber.2 fun k ↦ ?_).continuous
    rw [hfiber]
    exact ((finite_lt_nat k).isOpen_biInter fun j _ ↦ (hC j).isOpen).inter
      (hC k).isClosed.isOpen_compl
  let f : C(X, ℝ) := ⟨fun x ↦ (F x : ℝ), continuous_of_discreteTopology.comp hF⟩
  obtain ⟨M, hM⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range f).1
  obtain ⟨x, hx⟩ := hne (⌈M⌉₊)
  have hle : ⌈M⌉₊ < F x := by
    by_contra h
    push Not at h
    exact Nat.find_spec (hex x) (hanti h hx)
  have : (F x : ℝ) ≤ M := hM ⟨x, rfl⟩
  have h2 : (⌈M⌉₊ : ℝ) < F x := by exact_mod_cast hle
  linarith [Nat.le_ceil M]

/-- A pseudocompact zero-dimensional space is a Baire space. -/
theorem baireSpace [PseudocompactSpace X] [ZeroDimensionalSpace X] : BaireSpace X := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro U hU hUne
  let S := {V : Set X // IsClopen V ∧ V.Nonempty}
  have step : ∀ (n : ℕ) (V : Set X), IsOpen V → V.Nonempty →
      ∃ c : S, c.val ⊆ V ∩ f n := by
    intro n V hV hVne
    obtain ⟨x, hxV, hxf⟩ := (hfd n).inter_open_nonempty V hV hVne
    obtain ⟨c, hc, hxc, hcV⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (show x ∈ V ∩ f n from ⟨hxV, hxf⟩) (hV.inter (hfo n))
    exact ⟨⟨c, hc, x, hxc⟩, hcV⟩
  choose g hg using step
  let C : ℕ → S := fun n ↦ Nat.rec (g 0 U hU hUne)
    (fun n c ↦ g (n + 1) c.val c.property.1.isOpen c.property.2) n
  have hC0 : (C 0).val ⊆ U ∩ f 0 := hg 0 U hU hUne
  have hCs : ∀ n, (C (n + 1)).val ⊆ (C n).val ∩ f (n + 1) := fun n ↦
    hg (n + 1) (C n).val (C n).property.1.isOpen (C n).property.2
  have hanti : Antitone fun n ↦ (C n).val :=
    antitone_nat_of_succ_le fun n ↦ (hCs n).trans inter_subset_left
  obtain ⟨y, hy⟩ := iInter_nonempty_of_antitone (fun n ↦ (C n).val) (fun n ↦ (C n).property.1)
    (fun n ↦ (C n).property.2) hanti
  rw [mem_iInter] at hy
  refine ⟨y, (hC0 (hy 0)).1, mem_iInter.2 fun n ↦ ?_⟩
  cases n with
  | zero => exact (hC0 (hy 0)).2
  | succ n => exact (hCs n (hy (n + 1))).2

/-- `TBE-OP-11025` has a negative answer: every pseudocompact zero-dimensional space is a Baire
space. -/
theorem not_curated100Frontier11025 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11025 := by
  rintro ⟨X, _, hp, hz, hb⟩
  exact hb baireSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp11025

end
end _Consolidated_009

-- Source: TbeOp11026.lean
section _Consolidated_010

/-!
# Resolution of `TBE-OP-11026`

Every submetrizable space satisfying the countable chain condition has cardinality at most `𝔠`
(hence at most `2 ^ 𝔠`), refuting `TBE-OP-11026` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11026

/-- Refutation of `TBE-OP-11026`: every ccc submetrizable space has cardinality at most `2 ^ 𝔠`. -/
theorem not_curated100Frontier11026 : ¬ Curated100Frontier11026 := by
  rintro ⟨X, _, hccc, _, hNotCard⟩
  exact hNotCard (cardinal_le_two_pow_continuum_of_ccc_submetrizable hccc)

end TopologyByExample.OpenProblems.Solutions.TbeOp11026

end
end _Consolidated_010

-- Source: TbeOp11038.lean
section _Consolidated_011

/-!
# A homogeneous regular space that is not completely regular (TBE-OP-11038)

There is a homogeneous regular space that is not completely regular: the finite modifications of
the universal tuple in a power of the Tychonoff corkscrew. Changing one coordinate embeds the
corkscrew, whose two ends are not separated by any continuous real function.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11038

open TopologyByExample.FiniteModificationPower

/-- TBE-OP-11038: there is a homogeneous regular space that is not completely regular. -/
theorem curated100Frontier11038 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11038 := by
  refine ⟨FinMod TychonoffCorkscrew.Space, inferInstance, homogeneousSpace, inferInstance, ?_⟩
  intro hcr
  let a : TychonoffCorkscrew.Space := .neg
  let b : TychonoffCorkscrew.Space := .pos
  have hne : inj a a ≠ inj a b := fun h ↦ by
    have := congrFun (congrArg Subtype.val h) (a, 0)
    simp only [inj, update_eq_self, update_self, reduceCtorEq, a, b] at this
  obtain ⟨f, hf, hfa, hfb⟩ := hcr.completely_regular (inj a a) {inj a b} isClosed_singleton
    (by simpa only [mem_singleton_iff, ne_eq] using hne)
  have := TychonoffCorkscrew.ideal_values_eq (hf.comp (continuous_inj a))
  simp only [comp_apply] at this
  have hb : f (inj a b) = 1 := hfb rfl
  rw [this, hb] at hfa
  exact one_ne_zero hfa

end TopologyByExample.OpenProblems.Solutions.TbeOp11038

end
end _Consolidated_011

-- Source: TbeOp11040And11140.lean
section _Consolidated_012

/-!
# Resolutions of `TBE-OP-11040` and `TBE-OP-11140`

We construct McCord's 6-point Alexandrov space `X = Fin 3 × Bool` (with partial order
`p ≤ q ↔ p = q ∨ p.1 < q.1` and upper-set open sets):
* **Noetherian and scattered:** `X` is finite and `T₀`, hence both Noetherian and scattered.
* **Simply connected:** `X` is covered by the two open sets `V₀ = X \ {(0, true)}` and
  `V₁ = X \ {(0, false)}`, each of which has a minimum element and is therefore contractible (hence
  simply connected), with path-connected intersection `V₀ ∩ V₁`. By a Lebesgue-number subdivision on
  `[0, 1]`, every loop based at `(2, false)` is nullhomotopic.
* **Not contractible:** `X` has no beat points; for any homotopy `H` starting at `id`, the set
  `{t | H (t, ·) = id}` is both open and closed in `[0, 1]`, so `H` cannot end at a constant map.

This resolves both `TBE-OP-11040` and `TBE-OP-11140` affirmatively in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11040And11140

private abbrev X : Type := Fin 3 × Bool

private def leX (p q : X) : Prop := p = q ∨ p.1 < q.1

private theorem leX_refl (p : X) : leX p p := Or.inl rfl

private theorem leX_trans {p q r : X} (h1 : leX p q) (h2 : leX q r) : leX p r := by
  rcases h1 with rfl | h1
  · exact h2
  · rcases h2 with rfl | h2
    · exact Or.inr h1
    · exact Or.inr (lt_trans h1 h2)

private theorem leX_antisymm {p q : X} (h1 : leX p q) (h2 : leX q p) : p = q := by
  rcases h1 with rfl | h1
  · rfl
  · rcases h2 with rfl | h2
    · rfl
    · exact absurd (lt_trans h1 h2) (lt_irrefl _)

private theorem not_gt_two (i : Fin 3) : ¬ ((2 : Fin 3) < i) := by fin_cases i <;> decide
private theorem not_lt_zero (i : Fin 3) : ¬ (i < (0 : Fin 3)) := by fin_cases i <;> decide
private theorem not_between_one_two (i : Fin 3) : ¬ ((1 : Fin 3) < i ∧ i < 2) := by
  fin_cases i <;> decide
private theorem not_between_zero_one (i : Fin 3) : ¬ ((0 : Fin 3) < i ∧ i < 1) := by
  fin_cases i <;> decide

private local instance instTopX : TopologicalSpace X where
  IsOpen U := ∀ p q, p ∈ U → leX p q → q ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hU hV p q hp hle := ⟨hU p q hp.1 hle, hV p q hp.2 hle⟩
  isOpen_sUnion _ hS p q hp hle := by
    obtain ⟨U, hUS, hpU⟩ := mem_sUnion.1 hp
    exact mem_sUnion.2 ⟨U, hUS, hS U hUS p q hpU hle⟩

private theorem isOpen_upSet (p : X) : IsOpen {q : X | leX p q} :=
  fun _ _ h1 h2 ↦ leX_trans h1 h2

private theorem isClosed_downSet (p : X) : IsClosed {q : X | leX q p} := by
  rw [← isOpen_compl_iff]
  intro q r hq hle hr
  exact hq (leX_trans hle hr)

private theorem continuous_mono {f : X → X} (hf : Continuous f) {p q : X} (hle : leX p q) :
    leX (f p) (f q) := by
  have hopen : IsOpen (f ⁻¹' {r : X | leX (f p) r}) := (isOpen_upSet (f p)).preimage hf
  exact hopen p q (leX_refl (f p)) hle

private theorem t0Space_X : T0Space X := by
  refine ⟨fun p q h ↦ leX_antisymm ?_ ?_⟩
  · have h1 : p ∈ {r : X | leX p r} := leX_refl p
    exact (h.mem_open_iff (isOpen_upSet p)).1 h1
  · have h2 : q ∈ {r : X | leX q r} := leX_refl q
    exact (h.mem_open_iff (isOpen_upSet q)).2 h2

private theorem scattered_X : ScatteredSpace X :=
  have _ : T0Space X := t0Space_X
  ScatteredSpace.of_finite

private theorem eq_of_gt_eq {f : X → X} (hmono : ∀ {x y}, leX x y → leX (f x) (f y))
    (hle : ∀ x, leX x (f x)) : ∀ x, f x = x := by
  have h2 : ∀ b : Bool, f (2, b) = (2, b) := fun b ↦ by
    rcases hle (2, b) with h | h
    · exact h.symm
    · exact absurd h (not_gt_two _)
  have h1 : ∀ b : Bool, f (1, b) = (1, b) := fun b ↦ by
    have hlf : leX (f (1, b)) (2, false) :=
      h2 false ▸ hmono (Or.inr (by decide : (1 : Fin 3) < 2))
    have hlt : leX (f (1, b)) (2, true) :=
      h2 true ▸ hmono (Or.inr (by decide : (1 : Fin 3) < 2))
    rcases hle (1, b) with h | h
    · exact h.symm
    · rcases hlf with h' | h'
      · rcases hlt with h'' | h''
        · exact absurd (congrArg Prod.snd (h'.symm.trans h'')) Bool.false_ne_true
        · exact absurd ⟨h, h''⟩ (not_between_one_two _)
      · exact absurd ⟨h, h'⟩ (not_between_one_two _)
  have h0 : ∀ b : Bool, f (0, b) = (0, b) := fun b ↦ by
    have hlf : leX (f (0, b)) (1, false) :=
      h1 false ▸ hmono (Or.inr (by decide : (0 : Fin 3) < 1))
    have hlt : leX (f (0, b)) (1, true) :=
      h1 true ▸ hmono (Or.inr (by decide : (0 : Fin 3) < 1))
    rcases hle (0, b) with h | h
    · exact h.symm
    · rcases hlf with h' | h'
      · rcases hlt with h'' | h''
        · exact absurd (congrArg Prod.snd (h'.symm.trans h'')) Bool.false_ne_true
        · exact absurd ⟨h, h''⟩ (not_between_zero_one _)
      · exact absurd ⟨h, h'⟩ (not_between_zero_one _)
  rintro ⟨i, b⟩
  fin_cases i
  · exact h0 b
  · exact h1 b
  · exact h2 b

private theorem eq_of_lt_eq {f : X → X} (hmono : ∀ {x y}, leX x y → leX (f x) (f y))
    (hle : ∀ x, leX (f x) x) : ∀ x, f x = x := by
  have h0 : ∀ b : Bool, f (0, b) = (0, b) := fun b ↦ by
    rcases hle (0, b) with h | h
    · exact h
    · exact absurd h (not_lt_zero _)
  have h1 : ∀ b : Bool, f (1, b) = (1, b) := fun b ↦ by
    have hlf : leX (0, false) (f (1, b)) :=
      h0 false ▸ hmono (Or.inr (by decide : (0 : Fin 3) < 1))
    have hlt : leX (0, true) (f (1, b)) :=
      h0 true ▸ hmono (Or.inr (by decide : (0 : Fin 3) < 1))
    rcases hle (1, b) with h | h
    · exact h
    · rcases hlf with h' | h'
      · rcases hlt with h'' | h''
        · exact absurd (congrArg Prod.snd (h'.trans h''.symm)) Bool.false_ne_true
        · exact absurd ⟨h'', h⟩ (not_between_zero_one _)
      · exact absurd ⟨h', h⟩ (not_between_zero_one _)
  have h2 : ∀ b : Bool, f (2, b) = (2, b) := fun b ↦ by
    have hlf : leX (1, false) (f (2, b)) :=
      h1 false ▸ hmono (Or.inr (by decide : (1 : Fin 3) < 2))
    have hlt : leX (1, true) (f (2, b)) :=
      h1 true ▸ hmono (Or.inr (by decide : (1 : Fin 3) < 2))
    rcases hle (2, b) with h | h
    · exact h
    · rcases hlf with h' | h'
      · rcases hlt with h'' | h''
        · exact absurd (congrArg Prod.snd (h'.trans h''.symm)) Bool.false_ne_true
        · exact absurd ⟨h'', h⟩ (not_between_one_two _)
      · exact absurd ⟨h', h⟩ (not_between_one_two _)
  rintro ⟨i, b⟩
  fin_cases i
  · exact h0 b
  · exact h1 b
  · exact h2 b

private theorem not_contractible_X : ¬ ContractibleSpace X := by
  intro hContr
  obtain ⟨c, ⟨H⟩⟩ := (contractible_iff_id_nullhomotopic X).1 hContr
  let A : Set unitInterval := {t | ∀ x : X, H (t, x) = x}
  have h0A : (0 : unitInterval) ∈ A := fun x ↦ H.apply_zero x
  have h1A : (1 : unitInterval) ∉ A := fun h1 ↦ by
    have h1f : H (1, (0, false)) = (0, false) := h1 (0, false)
    have h1t : H (1, (0, true)) = (0, true) := h1 (0, true)
    have hc1 : H (1, (0, false)) = c := H.apply_one (0, false)
    have hc2 : H (1, (0, true)) = c := H.apply_one (0, true)
    exact Bool.false_ne_true (congrArg Prod.snd (h1f.symm.trans (hc1.trans (hc2.symm.trans h1t))))
  have hAopen : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    have hmem : ∀ x : X, {s : unitInterval | leX x (H (s, x))} ∈ 𝓝 t := fun x ↦ by
      have hcont : Continuous (fun s : unitInterval ↦ H (s, x)) :=
        H.continuous.comp (continuous_id.prodMk continuous_const)
      exact ((isOpen_upSet x).preimage hcont).mem_nhds (by simp [ht x, leX_refl])
    filter_upwards [Filter.eventually_all.2 hmem] with s hs
    exact eq_of_gt_eq
      (fun hxy ↦ continuous_mono (H.continuous.comp (continuous_const.prodMk continuous_id)) hxy)
      hs
  have hAclosed : IsClosed A := by
    rw [← closure_subset_iff_isClosed]
    intro t ht
    have hle : ∀ x : X, leX (H (t, x)) x := fun x ↦ by
      have hcl : IsClosed {s : unitInterval | leX (H (s, x)) x} :=
        (isClosed_downSet x).preimage (H.continuous.comp (continuous_id.prodMk continuous_const))
      have hsub : A ⊆ {s : unitInterval | leX (H (s, x)) x} := fun s hs ↦ by
        simp only [mem_ofPred_eq, hs x, leX_refl]
      exact hcl.closure_subset_iff.2 hsub ht
    exact eq_of_lt_eq
      (fun hxy ↦ continuous_mono (H.continuous.comp (continuous_const.prodMk continuous_id)) hxy)
      hle
  rcases isClopen_iff.1 ⟨hAclosed, hAopen⟩ with hEq | hEq
  · rw [hEq] at h0A; exact h0A
  · exact h1A (hEq.symm ▸ trivial)

/-! ### Simple connectedness via two contractible open charts -/

private def V0 : Set X := {p | p ≠ (0, true)}
private def V1 : Set X := {p | p ≠ (0, false)}

private theorem isOpen_V0 : IsOpen V0 := fun p q hp hle hq ↦ by
  subst hq
  rcases hle with rfl | hlt
  · exact hp rfl
  · exact not_lt_zero _ hlt

private theorem isOpen_V1 : IsOpen V1 := fun p q hp hle hq ↦ by
  subst hq
  rcases hle with rfl | hlt
  · exact hp rfl
  · exact not_lt_zero _ hlt

private theorem contractible_of_bottom {U : Set X} (b : U)
    (hb : ∀ p : U, leX b.val p.val) : ContractibleSpace U := by
  refine (contractible_iff_id_nullhomotopic U).2 ⟨b, ⟨⟨⟨fun sp ↦ if sp.1 = 1 then b else sp.2,
    ?_⟩, fun p ↦ by simp, fun p ↦ by simp⟩⟩⟩
  rw [continuous_def]
  intro W hW
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
  by_cases hbO : b.val ∈ O
  · have hEq : (fun sp : unitInterval × U ↦ if sp.1 = 1 then b else sp.2) ⁻¹'
        (Subtype.val ⁻¹' O) = univ := by
      apply eq_univ_of_forall
      rintro ⟨s, p⟩
      simp only [mem_preimage]
      split_ifs
      · exact hbO
      · exact hO b.val p.val hbO (hb p)
    rw [hEq]
    exact isOpen_univ
  · have hEq : (fun sp : unitInterval × U ↦ if sp.1 = 1 then b else sp.2) ⁻¹'
        (Subtype.val ⁻¹' O) = ({s : unitInterval | s ≠ 1}) ×ˢ (Subtype.val ⁻¹' O) := by
      ext ⟨s, p⟩
      simp only [mem_preimage, mem_prod, mem_ofPred_eq]
      split_ifs with hs
      · exact ⟨fun h ↦ absurd h hbO, fun h ↦ absurd hs h.1⟩
      · exact ⟨fun h ↦ ⟨hs, h⟩, fun h ↦ h.2⟩
    rw [hEq]
    exact (isClosed_singleton.isOpen_compl).prod (hO.preimage continuous_subtypeVal)

private theorem contractible_V0 : ContractibleSpace V0 :=
  contractible_of_bottom ⟨(0, false), by change ((0 : Fin 3), false) ≠ (0, true); decide⟩
    fun ⟨⟨i, b⟩, hp⟩ ↦ by
      fin_cases i
      · cases b
        · exact Or.inl rfl
        · exact absurd rfl hp
      · exact Or.inr (by change (0 : Fin 3) < 1; decide)
      · exact Or.inr (by change (0 : Fin 3) < 2; decide)

private theorem contractible_V1 : ContractibleSpace V1 :=
  contractible_of_bottom ⟨(0, true), by change ((0 : Fin 3), true) ≠ (0, false); decide⟩
    fun ⟨⟨i, b⟩, hp⟩ ↦ by
      fin_cases i
      · cases b
        · exact absurd rfl hp
        · exact Or.inl rfl
      · exact Or.inr (by change (0 : Fin 3) < 1; decide)
      · exact Or.inr (by change (0 : Fin 3) < 2; decide)

/-- Helper: a path in `X` from `q` to `p` whenever `leX p q`. -/
private noncomputable def pathOfLe {p q : X} (hle : leX p q) : Path q p where
  toFun t := if t = 1 then p else q
  continuous_toFun := by
    rw [continuous_def]
    intro O hO
    by_cases hpO : p ∈ O
    · have hEq : (fun t : unitInterval ↦ if t = 1 then p else q) ⁻¹' O = univ := by
        apply eq_univ_of_forall; intro t; simp only [mem_preimage]
        split_ifs
        · exact hpO
        · exact hO p q hpO hle
      rw [hEq]; exact isOpen_univ
    · by_cases hqO : q ∈ O
      · have hEq : (fun t : unitInterval ↦ if t = 1 then p else q) ⁻¹' O =
            {t : unitInterval | t ≠ 1} := by
          ext t; simp only [mem_preimage, mem_ofPred_eq]
          split_ifs with ht
          · exact ⟨fun h ↦ absurd h hpO, fun h ↦ absurd ht h⟩
          · exact ⟨fun _ ↦ ht, fun _ ↦ hqO⟩
        rw [hEq]; exact isClosed_singleton.isOpen_compl
      · have hEq : (fun t : unitInterval ↦ if t = 1 then p else q) ⁻¹' O = ∅ := by
          ext t; simp only [mem_preimage, mem_empty_iff_false, iff_false]
          split_ifs <;> assumption
        rw [hEq]; exact isOpen_empty
  source' := by simp only [zero_ne_one, ↓reduceIte]
  target' := by simp only [↓reduceIte]

private def x0 : X := (2, false)

/-- Canonical path from `x0 = (2, false)` to `p`, staying in `V0 ∩ V1` when `p ∈ V0 ∩ V1`,
in `V0` when `p ∈ V0`, and in `V1` when `p ∈ V1`. -/
private noncomputable def canonPath (p : X) : Path x0 p :=
  match p with
  | (2, false) => Path.refl x0
  | (1, false) => pathOfLe (Or.inr (by decide : (1 : Fin 3) < 2))
  | (1, true) => pathOfLe (Or.inr (by decide : (1 : Fin 3) < 2))
  | (2, true) =>
    (pathOfLe (p := (1, false)) (q := x0) (Or.inr (by decide : (1 : Fin 3) < 2))).trans
      (pathOfLe (p := (1, false)) (q := (2, true)) (Or.inr (by decide : (1 : Fin 3) < 2))).symm
  | (0, false) => pathOfLe (Or.inr (by decide : (0 : Fin 3) < 2))
  | (0, true) => pathOfLe (Or.inr (by decide : (0 : Fin 3) < 2))

private theorem pathOfLe_mem {p q : X} (hle : leX p q) {S : Set X} (hp : p ∈ S) (hq : q ∈ S)
    (t : unitInterval) : pathOfLe hle t ∈ S := by
  change (if t = 1 then p else q) ∈ S
  split_ifs <;> assumption

private theorem canonPath_mem_V0 {p : X} (hp : p ∈ V0) (t : unitInterval) :
    canonPath p t ∈ V0 := by
  have hx0V0 : x0 ∈ V0 := by change ((2 : Fin 3), false) ≠ (0, true); decide
  rcases p with ⟨i, b⟩
  fin_cases i <;> cases b
  · exact pathOfLe_mem (Or.inr (by decide : (0 : Fin 3) < 2))
      (by change ((0 : Fin 3), false) ≠ (0, true); decide) hx0V0 t
  · exact absurd rfl hp
  · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
      (by change ((1 : Fin 3), false) ≠ (0, true); decide) hx0V0 t
  · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
      (by change ((1 : Fin 3), true) ≠ (0, true); decide) hx0V0 t
  · exact hx0V0
  · change Path.trans _ _ t ∈ V0
    rw [Path.trans_apply]
    split_ifs
    · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
        (by change ((1 : Fin 3), false) ≠ (0, true); decide) hx0V0 _
    · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
        (by change ((1 : Fin 3), false) ≠ (0, true); decide)
        (by change ((2 : Fin 3), true) ≠ (0, true); decide) _

private theorem canonPath_mem_V1 {p : X} (hp : p ∈ V1) (t : unitInterval) :
    canonPath p t ∈ V1 := by
  have hx0V1 : x0 ∈ V1 := by change ((2 : Fin 3), false) ≠ (0, false); decide
  rcases p with ⟨i, b⟩
  fin_cases i <;> cases b
  · exact absurd rfl hp
  · exact pathOfLe_mem (Or.inr (by decide : (0 : Fin 3) < 2))
      (by change ((0 : Fin 3), true) ≠ (0, false); decide) hx0V1 t
  · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
      (by change ((1 : Fin 3), false) ≠ (0, false); decide) hx0V1 t
  · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
      (by change ((1 : Fin 3), true) ≠ (0, false); decide) hx0V1 t
  · exact hx0V1
  · change Path.trans _ _ t ∈ V1
    rw [Path.trans_apply]
    split_ifs
    · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
        (by change ((1 : Fin 3), false) ≠ (0, false); decide) hx0V1 _
    · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
        (by change ((1 : Fin 3), false) ≠ (0, false); decide)
        (by change ((2 : Fin 3), true) ≠ (0, false); decide) _

/-- Any loop in `X` whose image lies in a contractible subspace `U` is nullhomotopic. -/
private theorem loop_homotopic_refl_of_subset {U : Set X} [ContractibleSpace U]
    (γ : Path x0 x0) (hγ : ∀ t, γ t ∈ U) : Path.Homotopic γ (Path.refl x0) := by
  have _ : SimplyConnectedSpace U := inferInstance
  let xU : U := ⟨x0, γ.source ▸ hγ 0⟩
  let γU : Path xU xU :=
    ⟨⟨fun t ↦ ⟨γ t, hγ t⟩, γ.continuous.subtype_mk hγ⟩,
      Subtype.ext γ.source, Subtype.ext γ.target⟩
  have hsub : Subsingleton (Path.Homotopic.Quotient xU xU) :=
    (simply_connected_iff_paths_homotopic.1 inferInstance).2 xU xU
  have hU : Path.Homotopic γU (Path.refl xU) :=
    Quotient.exact (hsub.elim (Path.Homotopic.Quotient.mk γU)
      (Path.Homotopic.Quotient.mk (Path.refl xU)))
  exact hU.map ⟨Subtype.val, continuous_subtypeVal⟩

/-- Restriction of a path `γ : Path a b` to the subinterval `[s₀, s₁]`. -/
private def subPath {a b : X} (γ : Path a b) (s₀ s₁ : unitInterval) :
    Path (γ s₀) (γ s₁) where
  toFun t := γ ⟨(1 - (t : ℝ)) * s₀ + (t : ℝ) * s₁, by
    have ht0 : 0 ≤ (t : ℝ) := t.property.1
    have ht1 : (t : ℝ) ≤ 1 := t.property.2
    have h00 : 0 ≤ (s₀ : ℝ) := s₀.property.1
    have h01 : (s₀ : ℝ) ≤ 1 := s₀.property.2
    have h10 : 0 ≤ (s₁ : ℝ) := s₁.property.1
    have h11 : (s₁ : ℝ) ≤ 1 := s₁.property.2
    constructor <;> nlinarith⟩
  continuous_toFun := by
    refine γ.continuous.comp (Continuous.subtype_mk ?_ _)
    fun_prop
  source' := by simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero, Subtype.coe_eta]
  target' := by simp only [Icc.coe_one, sub_self, zero_mul, one_mul, zero_add, Subtype.coe_eta]

private theorem subPath_trans_homotopic {a b : X} (γ : Path a b) (s₀ s₁ s₂ : unitInterval) :
    Path.Homotopic ((subPath γ s₀ s₁).trans (subPath γ s₁ s₂)) (subPath γ s₀ s₂) := by
  let reparam : unitInterval × unitInterval → unitInterval := fun ⟨r, t⟩ ↦
    let p0 : ℝ := if (t : ℝ) ≤ 1 / 2
      then (1 - 2 * (t : ℝ)) * s₀ + (2 * (t : ℝ)) * s₁
      else (1 - (2 * (t : ℝ) - 1)) * s₁ + (2 * (t : ℝ) - 1) * s₂
    let p1 : ℝ := (1 - (t : ℝ)) * s₀ + (t : ℝ) * s₂
    ⟨(1 - (r : ℝ)) * p0 + (r : ℝ) * p1, by
      have hr0 : 0 ≤ (r : ℝ) := r.property.1
      have hr1 : (r : ℝ) ≤ 1 := r.property.2
      have ht0 : 0 ≤ (t : ℝ) := t.property.1
      have ht1 : (t : ℝ) ≤ 1 := t.property.2
      have h00 : 0 ≤ (s₀ : ℝ) := s₀.property.1
      have h01 : (s₀ : ℝ) ≤ 1 := s₀.property.2
      have h10 : 0 ≤ (s₁ : ℝ) := s₁.property.1
      have h11 : (s₁ : ℝ) ≤ 1 := s₁.property.2
      have h20 : 0 ≤ (s₂ : ℝ) := s₂.property.1
      have h21 : (s₂ : ℝ) ≤ 1 := s₂.property.2
      have hp0_0 : 0 ≤ p0 := by dsimp [p0]; split_ifs <;> nlinarith
      have hp0_1 : p0 ≤ 1 := by dsimp [p0]; split_ifs <;> nlinarith
      have hp1_0 : 0 ≤ p1 := by dsimp only [p1]; nlinarith
      have hp1_1 : p1 ≤ 1 := by dsimp only [p1]; nlinarith
      constructor <;> nlinarith⟩
  have hcont : Continuous reparam := by
    refine Continuous.subtype_mk ?_ _
    have hp0_cont : Continuous fun t : unitInterval ↦
        if (t : ℝ) ≤ 1 / 2
        then (1 - 2 * (t : ℝ)) * (s₀ : ℝ) + (2 * (t : ℝ)) * (s₁ : ℝ)
        else (1 - (2 * (t : ℝ) - 1)) * (s₁ : ℝ) + (2 * (t : ℝ) - 1) * (s₂ : ℝ) := by
      refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_subtypeVal continuous_const ?_
      intro t ht
      rw [ht]; ring
    have hp1_cont : Continuous fun t : unitInterval ↦
        (1 - (t : ℝ)) * (s₀ : ℝ) + (t : ℝ) * (s₂ : ℝ) := by fun_prop
    exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
      (hp0_cont.comp continuous_snd)).add
      ((continuous_subtypeVal.comp continuous_fst).mul (hp1_cont.comp continuous_snd))
  refine ⟨⟨⟨⟨fun rt ↦ γ (reparam rt), γ.continuous.comp hcont⟩, ?_, ?_⟩, ?_⟩⟩
  · intro t
    change γ (reparam (0, t)) = ((subPath γ s₀ s₁).trans (subPath γ s₁ s₂)) t
    rw [Path.trans_apply]
    dsimp only [one_div, Icc.coe_zero, subPath, Path.coe_mk', ContinuousMap.coe_mk, reparam]
    split_ifs with h
    · exact congrArg γ (Subtype.ext (by ring))
    · exact congrArg γ (Subtype.ext (by ring))
  · intro t
    change γ (reparam (1, t)) = subPath γ s₀ s₂ t
    dsimp only [one_div, Icc.coe_one, subPath, Path.coe_mk', ContinuousMap.coe_mk, reparam]
    exact congrArg γ (Subtype.ext (by ring))
  · intro r t ht
    rcases ht with rfl | rfl
    · change γ (reparam (r, 0)) = ((subPath γ s₀ s₁).trans (subPath γ s₁ s₂)) 0
      rw [Path.source]
      dsimp only [one_div, Icc.coe_zero, inv_nonneg, Nat.ofNat_nonneg, reparam]
      exact congrArg γ (Subtype.ext (by simp; ring))
    · change γ (reparam (r, 1)) = ((subPath γ s₀ s₁).trans (subPath γ s₁ s₂)) 1
      rw [Path.target]
      dsimp only [one_div, Icc.coe_one, reparam]
      exact congrArg γ (Subtype.ext (by
        change (1 - (r : ℝ)) * (if (1 : ℝ) ≤ 1 / 2 then _ else _) + _ = _
        split_ifs
        · linarith
        · ring))

private theorem cast_trans_homotopic {a a' b c : X} (p : Path a b) (q : Path b c)
    (h : a' = a) : Path.Homotopic ((p.cast h rfl).trans q) ((p.trans q).cast h rfl) := by
  subst h; exact Path.Homotopic.refl _

private theorem cast_homotopic {a a' b : X} {p q : Path a b} (h : Path.Homotopic p q)
    (ha : a' = a) : Path.Homotopic (p.cast ha rfl) (q.cast ha rfl) := by
  subst ha; exact h

private theorem simplyConnected_X : SimplyConnectedSpace X := by
  have hPC : PathConnectedSpace X :=
    ⟨⟨x0⟩, fun y z ↦ Joined.trans (Joined.symm ⟨canonPath y⟩) ⟨canonPath z⟩⟩
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨hPC, fun a b ↦ ?_⟩
  have hloop : ∀ γ : Path x0 x0, Path.Homotopic γ (Path.refl x0) := by
    intro γ
    have hcov : (univ : Set unitInterval) ⊆ ⋃ i : Bool,
        if i then γ ⁻¹' V1 else γ ⁻¹' V0 := by
      intro t _
      refine mem_iUnion.2 ?_
      by_cases h : γ t = (0, false)
      · exact ⟨false, by simp [V0, h]⟩
      · exact ⟨true, by simp [V1, h]⟩
    have hopen : ∀ i : Bool, IsOpen (if i then γ ⁻¹' V1 else γ ⁻¹' V0) := fun i ↦ by
      cases i
      · exact isOpen_V0.preimage γ.continuous
      · exact isOpen_V1.preimage γ.continuous
    obtain ⟨δ, hδpos, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hopen hcov
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / δ)
    have hNpos : 0 < N := by
      by_contra h0
      have hN0 : N = 0 := Nat.eq_zero_of_not_pos h0
      subst hN0
      have : (0 : ℝ) < 1 / δ := by positivity
      linarith
    have hstep_lt : (1 : ℝ) / N < δ := by
      rw [div_lt_iff₀ (Nat.cast_pos.2 hNpos)]
      rw [div_lt_iff₀ hδpos] at hN
      linarith
    let pt : ∀ k ≤ N, unitInterval := fun k hk ↦
      ⟨(k : ℝ) / N, div_nonneg (Nat.cast_nonneg k) (Nat.cast_nonneg N),
        div_le_one_of_le₀ (Nat.cast_le.2 hk) (Nat.cast_nonneg N)⟩
    have hind : ∀ k (hk : k ≤ N),
        Path.Homotopic
          (((subPath γ 0 (pt k hk)).cast γ.source.symm rfl).trans (canonPath (γ (pt k hk))).symm)
          (Path.refl x0) := by
      intro k
      induction k with
      | zero =>
        intro hk
        have hpt0 : pt 0 hk = 0 := Subtype.ext (by simp [pt])
        have hγ0 : γ (pt 0 hk) = x0 := by rw [hpt0, γ.source]
        have hEq : (((subPath γ 0 (pt 0 hk)).cast γ.source.symm rfl).trans
            (canonPath (γ (pt 0 hk))).symm) = (Path.refl x0).trans (Path.refl x0).symm := by
          apply Path.ext; funext t
          rw [Path.trans_apply, Path.trans_apply]
          split_ifs
          · change γ ⟨(1 - _) * (0 : unitInterval) + _ * pt 0 hk, _⟩ = x0
            have h0 : (pt 0 hk : ℝ) = 0 := by simp only [CharP.cast_eq_zero, zero_div, pt]
            exact (congrArg γ (Subtype.ext (by simp [h0]))).trans γ.source
          · change canonPath (γ (pt 0 hk)) _ = Path.refl x0 _
            rw [hγ0]; rfl
        rw [hEq]
        exact (Path.Homotopic.refl_trans _).trans (Path.Homotopic.refl _)
      | succ k ih =>
        intro hk
        have hk' : k ≤ N := Nat.le_of_succ_le hk
        have hstep_in : ∃ i : Bool,
            ∀ t : unitInterval, subPath γ (pt k hk') (pt (k + 1) hk) t ∈
              (if i then V1 else V0) := by
          obtain ⟨i, hi⟩ := hleb (pt k hk') trivial
          refine ⟨i, fun t ↦ ?_⟩
          have hmem : (⟨(1 - (t : ℝ)) * pt k hk' + (t : ℝ) * pt (k + 1) hk, by
                have ht0 := t.property.1; have ht1 := t.property.2
                have h00 := (pt k hk').property.1; have h01 := (pt k hk').property.2
                have h10 := (pt (k + 1) hk).property.1; have h11 := (pt (k + 1) hk).property.2
                constructor <;> nlinarith⟩ : unitInterval) ∈ Metric.ball (pt k hk') δ := by
            rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
            dsimp only [pt]
            have hNposR : (0 : ℝ) < N := Nat.cast_pos.2 hNpos
            have hdiff : ((1 - (t : ℝ)) * ((k : ℝ) / N) + (t : ℝ) * (((k + 1 : ℕ) : ℝ) / N)) -
                (k : ℝ) / N = (t : ℝ) / N := by
              push_cast; field_simp; ring
            rw [hdiff, abs_of_nonneg (div_nonneg t.property.1 hNposR.le)]
            calc (t : ℝ) / N ≤ 1 / N := div_le_div_of_nonneg_right t.property.2 hNposR.le
              _ < δ := hstep_lt
          have hhi := hi hmem
          cases i <;> exact hhi
        let seg := subPath γ (pt k hk') (pt (k + 1) hk)
        let loopSeg : Path x0 x0 :=
          (canonPath (γ (pt k hk'))).trans (seg.trans (canonPath (γ (pt (k + 1) hk))).symm)
        have hloopSeg : Path.Homotopic loopSeg (Path.refl x0) := by
          obtain ⟨i, hi⟩ := hstep_in
          cases i with
          | false =>
            have _ : ContractibleSpace V0 := contractible_V0
            refine loop_homotopic_refl_of_subset (U := V0) loopSeg fun t ↦ ?_
            have h0 : γ (pt k hk') ∈ V0 := by simpa [seg, subPath] using hi 0
            have h1 : γ (pt (k + 1) hk) ∈ V0 := by simpa [seg, subPath] using hi 1
            dsimp only [loopSeg]
            rw [Path.trans_apply]
            split_ifs
            · exact canonPath_mem_V0 h0 _
            · rw [Path.trans_apply]
              split_ifs
              · exact hi _
              · exact canonPath_mem_V0 h1 _
          | true =>
            have _ : ContractibleSpace V1 := contractible_V1
            refine loop_homotopic_refl_of_subset (U := V1) loopSeg fun t ↦ ?_
            have h0 : γ (pt k hk') ∈ V1 := by simpa [seg, subPath] using hi 0
            have h1 : γ (pt (k + 1) hk) ∈ V1 := by simpa [seg, subPath] using hi 1
            dsimp only [loopSeg]
            rw [Path.trans_apply]
            split_ifs
            · exact canonPath_mem_V1 h0 _
            · rw [Path.trans_apply]
              split_ifs
              · exact hi _
              · exact canonPath_mem_V1 h1 _
        have hsplit : Path.Homotopic
            (((subPath γ 0 (pt k hk')).cast γ.source.symm rfl).trans seg)
            ((subPath γ 0 (pt (k + 1) hk)).cast γ.source.symm rfl) :=
          (cast_trans_homotopic _ _ _).trans
            (cast_homotopic (subPath_trans_homotopic γ 0 (pt k hk') (pt (k + 1) hk)) γ.source.symm)
        have hstep_hom : Path.Homotopic
            (((subPath γ 0 (pt (k + 1) hk)).cast γ.source.symm rfl).trans
              (canonPath (γ (pt (k + 1) hk))).symm)
            (Path.refl x0) := by
          refine (Path.Homotopic.hcomp hsplit.symm (Path.Homotopic.refl _)).trans ?_
          refine (Path.Homotopic.trans_assoc _ _ _).trans ?_
          have hmid : Path.Homotopic (seg.trans (canonPath (γ (pt (k + 1) hk))).symm)
              ((canonPath (γ (pt k hk'))).symm.trans loopSeg) :=
            (Path.Homotopic.refl_trans _).symm.trans
              ((Path.Homotopic.hcomp (Path.Homotopic.symm_trans _).symm
                (Path.Homotopic.refl _)).trans (Path.Homotopic.trans_assoc _ _ _))
          refine (Path.Homotopic.hcomp (Path.Homotopic.refl _) hmid).trans ?_
          refine (Path.Homotopic.trans_assoc _ _ _).symm.trans ?_
          exact (Path.Homotopic.hcomp (ih hk') hloopSeg).trans (Path.Homotopic.refl_trans _)
        exact hstep_hom
    have hNind := hind N le_rfl
    have hptN : pt N le_rfl = 1 := Subtype.ext (by simp [pt, Nat.cast_ne_zero.2 hNpos.ne'])
    have hγN : γ (pt N le_rfl) = x0 := by rw [hptN, γ.target]
    have hEq : (((subPath γ 0 (pt N le_rfl)).cast γ.source.symm rfl).trans
        (canonPath (γ (pt N le_rfl))).symm) = γ.trans (Path.refl x0).symm := by
      apply Path.ext; funext t
      rw [Path.trans_apply, Path.trans_apply]
      split_ifs
      · dsimp only [subPath, Icc.coe_zero, Path.cast, Path.coe_mk', ContinuousMap.coe_mk]
        have h1 : (pt N le_rfl : ℝ) = 1 := by simp only [ne_eq, Nat.cast_ne_zero.2 hNpos.ne',
            not_false_eq_true, div_self, pt]
        exact congrArg γ (Subtype.ext (by simp only [mul_zero, h1, mul_one, zero_add]))
      · change canonPath (γ (pt N le_rfl)) _ = Path.refl x0 _
        rw [hγN]; rfl
    rw [hEq] at hNind
    exact (Path.Homotopic.trans_refl γ).symm.trans hNind
  refine ⟨fun p q ↦ ?_⟩
  induction p, q using Quotient.ind₂ with
  | _ γ₁ γ₂ =>
    apply Quotient.sound
    let α := canonPath a
    have hL : Path.Homotopic (α.trans ((γ₁.trans γ₂.symm).trans α.symm)) (Path.refl x0) :=
      hloop _
    have hconj : Path.Homotopic (γ₁.trans γ₂.symm) (Path.refl a) := by
      have hstep1 : Path.Homotopic (γ₁.trans γ₂.symm)
          ((α.symm.trans α).trans ((γ₁.trans γ₂.symm).trans (α.symm.trans α))) :=
        (Path.Homotopic.refl_trans _).symm.trans
          (Path.Homotopic.hcomp (Path.Homotopic.symm_trans α).symm
            ((Path.Homotopic.trans_refl _).symm.trans
              (Path.Homotopic.hcomp (Path.Homotopic.refl _) (Path.Homotopic.symm_trans α).symm)))
      have hstep2 : Path.Homotopic
          ((α.symm.trans α).trans ((γ₁.trans γ₂.symm).trans (α.symm.trans α)))
          (α.symm.trans ((α.trans ((γ₁.trans γ₂.symm).trans α.symm)).trans α)) :=
        (Path.Homotopic.trans_assoc _ _ _).trans
          (Path.Homotopic.hcomp (Path.Homotopic.refl _)
            ((Path.Homotopic.hcomp (Path.Homotopic.refl _)
              (Path.Homotopic.trans_assoc _ _ _).symm).trans
              (Path.Homotopic.trans_assoc _ _ _).symm))
      have hstep3 : Path.Homotopic
          (α.symm.trans ((α.trans ((γ₁.trans γ₂.symm).trans α.symm)).trans α))
          (Path.refl a) :=
        (Path.Homotopic.hcomp (Path.Homotopic.refl _)
          ((Path.Homotopic.hcomp hL (Path.Homotopic.refl _)).trans
            (Path.Homotopic.refl_trans _))).trans (Path.Homotopic.symm_trans α)
      exact hstep1.trans (hstep2.trans hstep3)
    exact (Path.Homotopic.trans_refl γ₁).symm.trans
      ((Path.Homotopic.hcomp (Path.Homotopic.refl _) (Path.Homotopic.symm_trans γ₂).symm).trans
        ((Path.Homotopic.trans_assoc _ _ _).symm.trans
          ((Path.Homotopic.hcomp hconj (Path.Homotopic.refl _)).trans
            (Path.Homotopic.refl_trans γ₂))))

/-- Resolution of `TBE-OP-11040`: McCord's 6-point Alexandrov space `Fin 3 × Bool` is Noetherian,
simply connected, and not contractible. -/
theorem curated100Frontier11040 : Curated100Frontier11040 :=
  ⟨X, instTopX, inferInstance, simplyConnected_X, not_contractible_X⟩

/-- Resolution of `TBE-OP-11140`: McCord's 6-point Alexandrov space `Fin 3 × Bool` is scattered,
simply connected, and not contractible. -/
theorem curated100Frontier11140 : Curated100Frontier11140 :=
  ⟨X, instTopX, scattered_X, simplyConnected_X, not_contractible_X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11040And11140

end
end _Consolidated_012

-- Source: TbeOp11044.lean
section _Consolidated_013

/-!
# A Lindelöf submetrizable space without the countable chain condition (TBE-OP-11044)

The real line with the points of a Bernstein set made isolated
(`TopologyByExample.BernsteinMichaelLine.Pt`) is Lindelöf and submetrizable, and its uncountably
many isolated points violate the countable chain condition.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11044

/-- TBE-OP-11044: there is a Lindelöf submetrizable space that does not satisfy the countable
chain condition. -/
theorem curated100Frontier11044 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11044 :=
  ⟨BernsteinMichaelLine.Pt, inferInstance, BernsteinMichaelLine.lindelofSpace,
    BernsteinMichaelLine.submetrizableSpace, BernsteinMichaelLine.not_ccc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11044

end
end _Consolidated_013

-- Source: TbeOp11047.lean
section _Consolidated_014

/-!
# A submetrizable space that is neither CDH nor countably tight (TBE-OP-11047)

The real line with the rationals isolated and the countable sets of irrationals closed
(`TopologyByExample.IsolatedRationalsLine`) is submetrizable, not countable dense homogeneous
and not countably tight.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.IsolatedRationalsLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11047

/-- `TBE-OP-11047` has a positive answer. -/
theorem curated100Frontier11047 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11047 :=
  ⟨IsolatedRationalsLine, inferInstance, submetrizableSpace, not_countableDenseHomogeneousSpace,
    not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11047

end
end _Consolidated_014

-- Source: TbeOp11067.lean
section _Consolidated_015

/-!
# Noetherian quasi-sober spaces are locally path-connected (TBE-OP-11067)

In any space a point is joined by a path to each of its specialisations. Let `U` be open in a
Noetherian quasi-sober space and `x ∈ U`. The subspace `U` is again Noetherian and quasi-sober, so
each of its points lies in an irreducible component of `U`, which is the closure of a generic
point; hence two points of one component are joined in `U` through that generic point. The
complement of the path component of `x` in `U` is therefore the union of the finitely many
components of `U` that it meets, which is closed in `U`, so the path component is open. Hence
no Noetherian sober space fails to be locally path-connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11067

variable {X : Type*} [TopologicalSpace X]

/-- In a Noetherian quasi-sober space, path components of open sets are open. -/
theorem isOpen_pathComponentIn [NoetherianSpace X] [QuasiSober X] (x : X) {U : Set X}
    (hU : IsOpen U) : IsOpen (pathComponentIn U x) := by
  have : QuasiSober U := hU.isOpenEmbedding_subtypeVal.quasiSober
  set S : Set U := {y | (y : X) ∈ pathComponentIn U x}
  -- membership in `S` is invariant under specialisation in `U`
  have hspec : ∀ a b : U, a ⤳ b → ((a ∈ S) ↔ (b ∈ S)) := by
    intro a b hab
    have hj : JoinedIn U (a : X) b := (hab.map continuous_subtypeVal).joinedIn a.property b.property
    exact ⟨fun ha ↦ JoinedIn.trans ha hj, fun hb ↦ JoinedIn.trans hb hj.symm⟩
  have hcompl : Sᶜ = ⋃ C ∈ irreducibleComponents U, ⋃ (_ : C ⊆ Sᶜ), C := by
    refine Subset.antisymm (fun y hy ↦ ?_) (iUnion₂_subset fun C _ ↦ iUnion_subset id)
    refine mem_biUnion (irreducibleComponent_mem_irreducibleComponents y) ?_
    refine mem_iUnion.mpr ⟨fun z hz hzS ↦ hy ?_, mem_irreducibleComponent⟩
    have hirr : IsIrreducible (irreducibleComponent y) := isIrreducible_irreducibleComponent
    have hcl := hirr.closure_genericPoint
      (isClosed_of_mem_irreducibleComponents _ (irreducibleComponent_mem_irreducibleComponents y))
    have hgz : hirr.genericPoint ⤳ z := specializes_iff_mem_closure.mpr (hcl.symm ▸ hz)
    have hgy : hirr.genericPoint ⤳ y :=
      specializes_iff_mem_closure.mpr (hcl.symm ▸ (mem_irreducibleComponent : y ∈ _))
    exact (hspec _ _ hgy).mp ((hspec _ _ hgz).mpr hzS)
  have hSopen : IsOpen S := by
    rw [← isClosed_compl_iff, hcompl]
    refine NoetherianSpace.finite_irreducibleComponents.isClosed_biUnion fun C hC ↦ ?_
    by_cases h : C ⊆ Sᶜ
    · simpa only [h, iUnion_true] using isClosed_of_mem_irreducibleComponents C hC
    · simp only [h, iUnion_of_empty, isClosed_empty]
  have himage : (Subtype.val '' S : Set X) = pathComponentIn U x := by
    refine Subset.antisymm (by rintro _ ⟨y, hy, rfl⟩; exact hy) fun y hy ↦ ?_
    exact ⟨⟨y, pathComponentIn_subset hy⟩, hy, rfl⟩
  rw [← himage]
  exact hU.isOpenEmbedding_subtypeVal.isOpenMap _ hSopen

/-- Every Noetherian quasi-sober space is locally path-connected. -/
theorem locallyPathConnectedSpace [NoetherianSpace X] [QuasiSober X] :
    LocallyPathConnectedSpace X :=
  locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun x _ hU ↦
    isOpen_pathComponentIn x hU

/-- `TBE-OP-11067` has a negative answer: every Noetherian sober space is locally
path-connected. -/
theorem not_curated100Frontier11067 :
    ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11067 := by
  rintro ⟨X, _, hN, hS, hL⟩
  exact hL locallyPathConnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp11067

end
end _Consolidated_015

-- Source: TbeOp11068.lean
section _Consolidated_016

/-!
# Every Noetherian well-filtered space is locally path connected (TBE-OP-11068)

Noetherian well-filtered spaces are locally path connected
(`TopologyByExample.locallyPathConnectedSpace_of_noetherian_wellFiltered`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11068

/-- TBE-OP-11068 is false: every Noetherian well-filtered space is locally path connected. -/
theorem not_curated100Frontier11068 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11068 := by
  rintro ⟨X, _, _, _, h⟩
  exact h locallyPathConnectedSpace_of_noetherian_wellFiltered

end TopologyByExample.OpenProblems.Solutions.TbeOp11068

end
end _Consolidated_016

-- Source: TbeOp11070.lean
section _Consolidated_017

/-!
# TBE-OP-11070

TBE-OP-11070: there is an anticompact countably compact space of cardinality `𝔠`. The proof uses
`TopologyByExample.Spaces.BetaNatClusterClosure`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11070

open TopologyByExample.BetaNatClusterClosure

/-- TBE-OP-11070: there is an anticompact countably compact space of cardinality `𝔠`. -/
theorem curated100Frontier11070 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11070 :=
  ⟨Space, inferInstance, anticompactSpace, mk_space, countablyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11070

end
end _Consolidated_017

-- Source: TbeOp11073.lean
section _Consolidated_018

/-!
# A hedgehog with continuum many spines and a countable-exception hub (TBE-OP-11073)

The witness and its properties are in `TopologyByExample.Spaces.CountableExceptionHedgehog`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function Cardinal
open TopologyByExample.CountableExceptionHedgehog

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11073

/-- TBE-OP-11073 holds: there is a locally arc connected space of cardinality `𝔠` that is not
countably tight. -/
theorem curated100Frontier11073 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11073 :=
  ⟨Space, inferInstance, mk_space, locallyArcConnectedSpace, not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11073

end
end _Consolidated_018

-- Source: TbeOp11075.lean
section _Consolidated_019

/-!
# Resolution of `TBE-OP-11075`

Every non-scattered completely metrizable space has cardinality at least `𝔠`, refuting
`TBE-OP-11075` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11075

/-- Refutation of `TBE-OP-11075`: every non-scattered completely metrizable space has cardinality
at least `𝔠`. -/
theorem not_curated100Frontier11075 : ¬ Curated100Frontier11075 := by
  rintro ⟨X, _, hlt, _, hNS⟩
  exact not_le_of_gt hlt (continuum_le_cardinal_of_completelyMetrizable_not_scattered hNS)

end TopologyByExample.OpenProblems.Solutions.TbeOp11075

end
end _Consolidated_019

-- Source: TbeOp11076.lean
section _Consolidated_020

/-!
# Coherent totally disconnected spaces have unique sequential limits (TBE-OP-11076)

Every coherent totally disconnected space has unique sequential limits
(`TopologyByExample.CoherentTotallyDisconnected.uniqueSequentialLimitsSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11076

/-- TBE-OP-11076 has a negative answer. -/
theorem not_curated100Frontier11076 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11076 := by
  rintro ⟨X, _, hc, ht, hu⟩
  exact hu CoherentTotallyDisconnected.uniqueSequentialLimitsSpace


end TopologyByExample.OpenProblems.Solutions.TbeOp11076

end
end _Consolidated_020

-- Source: TbeOp11078.lean
section _Consolidated_021

/-!
# Every sequentially compact extremally disconnected space is locally connected (TBE-OP-11078)

Sequentially compact extremally disconnected spaces are locally connected
(`TopologyByExample.locallyConnectedSpace_of_extremallyDisconnected_seqCompact`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11078

/-- TBE-OP-11078 is false: every sequentially compact extremally disconnected space is locally
connected. -/
theorem not_curated100Frontier11078 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11078 := by
  rintro ⟨X, _, _, _, h⟩
  exact h locallyConnectedSpace_of_extremallyDisconnected_seqCompact

end TopologyByExample.OpenProblems.Solutions.TbeOp11078

end
end _Consolidated_021

-- Source: TbeOp11079.lean
section _Consolidated_022

/-!
# Resolution of `TBE-OP-11079`

Every hyperconnected (`PreirreducibleSpace`) space with a countable dispersion set is separable,
refuting `TBE-OP-11079` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11079

/-- Refutation of `TBE-OP-11079`: every hyperconnected space with a countable dispersion set is
separable. -/
theorem not_curated100Frontier11079 : ¬ Curated100Frontier11079 := by
  rintro ⟨X, _, hDisp, _, hNotSep⟩
  exact hNotSep (separable_of_preirreducible_hasCountableDispersionSet hDisp)

end TopologyByExample.OpenProblems.Solutions.TbeOp11079

end
end _Consolidated_022

-- Source: TbeOp11083.lean
section _Consolidated_023

/-!
# TBE-OP-11083

TBE-OP-11083 has a negative answer: no extremally disconnected sequentially compact space fails the
countable chain condition. The proof uses
`TopologyByExample.Theorems.ExtremallyDisconnectedChainCondition`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11083

open TopologyByExample.ExtremallyDisconnectedChainCondition

/-- TBE-OP-11083 has a negative answer: no extremally disconnected sequentially compact space
fails the countable chain condition. -/
theorem not_curated100Frontier11083 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11083 := by
  rintro ⟨X, _, hED, hSC, hccc⟩
  exact hccc fun S hS hd ↦ countable_of_pairwiseDisjoint S hS hd

end TopologyByExample.OpenProblems.Solutions.TbeOp11083

end
end _Consolidated_023

-- Source: TbeOp11087.lean
section _Consolidated_024

/-!
# Resolution of `TBE-OP-11087`

The lexicographic plane `ℝ ×ₗ ℝ` (`TopologyByExample.LexicographicPlane.X`) is a linearly orderable
topological group without a countable dispersion set, which resolves `TBE-OP-11087` affirmatively
in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OpenProblems.FrontierMined TopologyByExample.LexicographicPlane

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11087

/-- Resolution of `TBE-OP-11087`: the lexicographic plane `ℝ ×ₗ ℝ` is a linearly orderable
topological group without a countable dispersion set. -/
theorem curated100Frontier11087 : Curated100Frontier11087 :=
  ⟨X, productTopology, admitsTopologicalGroupStructure_X, linearlyOrderable_X,
    not_hasCountableDispersionSet_X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11087

end
end _Consolidated_024

-- Source: TbeOp11088.lean
section _Consolidated_025

/-!
# Resolution of `TBE-OP-11088` (Homogeneous non-normal Alexandrov space)

We construct an explicit homogeneous Alexandrov-discrete space that is not normal, resolving
`TBE-OP-11088` affirmatively in ZFC.

On the carrier `X = ℤ × ℚ`, define the preorder
`(m₁, d₁) ≼ (m₂, d₂) ↔ m₁ ≤ m₂ ∧ ∃ k : ℤ, (d₂ - d₁) * (2 : ℚ) ^ m₂ = k`
and equip `X` with the upper-set (Alexandrov) topology: a set `U ⊆ X` is open iff it is upward
closed under `≼`.

* **Alexandrov-discrete:** arbitrary intersections of upper sets are upper sets.
* **Homogeneous:** the affine bijection
  `(m, d) ↦ (m + (m₂ - m₁), (2 : ℚ) ^ (m₁ - m₂) * (d - d₁) + d₂)`
  is an order-automorphism (hence an autohomeomorphism) mapping `(m₁, d₁)` to `(m₂, d₂)`.
* **Not normal:** the principal downsets `↓(0, 0)` and `↓(0, 1/2)` are disjoint closed sets
  (any common element `(m, d)` would satisfy `-d ∈ ℤ` and `1/2 - d ∈ ℤ`, forcing `1/2 ∈ ℤ`),
  yet `(1, 0)` lies above both `(0, 0)` and `(0, 1/2)`, so every open neighborhood of `↓(0, 0)`
  and every open neighborhood of `↓(0, 1/2)` both contain `(1, 0)`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11088

/-- The carrier `ℤ × ℚ` of the dyadic affine Alexandrov space. -/
private abbrev X : Type := ℤ × ℚ

/-- The dyadic affine preorder on `ℤ × ℚ`:
`(m₁, d₁) ≼ (m₂, d₂) ↔ m₁ ≤ m₂ ∧ ∃ k : ℤ, (d₂ - d₁) * (2 : ℚ) ^ m₂ = k`. -/
private def rel (p q : X) : Prop :=
  p.1 ≤ q.1 ∧ ∃ k : ℤ, (q.2 - p.2) * (2 : ℚ) ^ q.1 = (k : ℚ)

private theorem rel_refl (p : X) : rel p p :=
  ⟨le_rfl, 0, by simp only [sub_self, zero_mul, Int.cast_zero]⟩

private theorem rel_trans {p q r : X} (hpq : rel p q) (hqr : rel q r) : rel p r := by
  refine ⟨hpq.1.trans hqr.1, ?_⟩
  obtain ⟨k₁, hk₁⟩ := hpq.2
  obtain ⟨k₂, hk₂⟩ := hqr.2
  have hsub : 0 ≤ r.1 - q.1 := sub_nonneg.2 hqr.1
  let n : ℕ := (r.1 - q.1).toNat
  have hn : (n : ℤ) = r.1 - q.1 := Int.toNat_of_nonneg hsub
  refine ⟨k₂ + k₁ * (2 : ℤ) ^ n, ?_⟩
  have hpow : (2 : ℚ) ^ r.1 = (2 : ℚ) ^ q.1 * (2 : ℚ) ^ (n : ℤ) := by
    rw [← zpow_add₀ (by norm_num : (2 : ℚ) ≠ 0), hn, add_sub_cancel]
  have hcalc : (r.2 - p.2) * (2 : ℚ) ^ r.1 =
      (r.2 - q.2) * (2 : ℚ) ^ r.1 + (q.2 - p.2) * (2 : ℚ) ^ q.1 * (2 : ℚ) ^ (n : ℤ) := by
    rw [hpow]; ring
  rw [hcalc, hk₁, hk₂, zpow_natCast]
  push_cast
  ring

/-- The Alexandrov upper-set topology on `X` induced by `rel`. -/
private abbrev instTopX : TopologicalSpace X where
  IsOpen U := ∀ ⦃p q : X⦄, p ∈ U → rel p q → q ∈ U
  isOpen_univ := fun _ _ _ _ ↦ trivial
  isOpen_inter := fun _ _ hs ht _ _ ⟨hp1, hp2⟩ h ↦ ⟨hs hp1 h, ht hp2 h⟩
  isOpen_sUnion := fun _ hS _ _ ⟨U, hUS, hpU⟩ h ↦ ⟨U, hUS, hS U hUS hpU h⟩

private theorem alexandrovDiscrete_X : @AlexandrovDiscrete X instTopX := by
  let _ : TopologicalSpace X := instTopX
  refine ⟨fun S hS p q hp hrel ↦ ?_⟩
  rintro U hUS
  exact hS U hUS (hp U hUS) hrel

private theorem homogeneousSpace_X : @HomogeneousSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  refine ⟨fun p₀ q₀ ↦ ?_⟩
  let a : ℤ := q₀.1 - p₀.1
  let f : X → X := fun p ↦ (p.1 + a, (2 : ℚ) ^ (-a) * (p.2 - p₀.2) + q₀.2)
  let g : X → X := fun p ↦ (p.1 - a, (2 : ℚ) ^ a * (p.2 - q₀.2) + p₀.2)
  have hf_rel : ∀ {p q : X}, rel p q → rel (f p) (f q) := by
    rintro p q ⟨hm, k, hk⟩
    refine ⟨Int.add_le_add_right hm a, k, ?_⟩
    have hpow : (2 : ℚ) ^ (-a) * (2 : ℚ) ^ (q.1 + a) = (2 : ℚ) ^ q.1 := by
      rw [← zpow_add₀ (by norm_num : (2 : ℚ) ≠ 0)]
      congr 1; ring
    change ((2 : ℚ) ^ (-a) * (q.2 - p₀.2) + q₀.2 - ((2 : ℚ) ^ (-a) * (p.2 - p₀.2) + q₀.2)) *
        (2 : ℚ) ^ (q.1 + a) = (k : ℚ)
    calc ((2 : ℚ) ^ (-a) * (q.2 - p₀.2) + q₀.2 - ((2 : ℚ) ^ (-a) * (p.2 - p₀.2) + q₀.2)) *
          (2 : ℚ) ^ (q.1 + a)
        = (q.2 - p.2) * ((2 : ℚ) ^ (-a) * (2 : ℚ) ^ (q.1 + a)) := by ring
      _ = (q.2 - p.2) * (2 : ℚ) ^ q.1 := by rw [hpow]
      _ = (k : ℚ) := hk
  have hg_rel : ∀ {p q : X}, rel p q → rel (g p) (g q) := by
    rintro p q ⟨hm, k, hk⟩
    refine ⟨sub_le_sub_right hm a, k, ?_⟩
    have hpow : (2 : ℚ) ^ a * (2 : ℚ) ^ (q.1 - a) = (2 : ℚ) ^ q.1 := by
      rw [← zpow_add₀ (by norm_num : (2 : ℚ) ≠ 0)]
      congr 1; ring
    change ((2 : ℚ) ^ a * (q.2 - q₀.2) + p₀.2 - ((2 : ℚ) ^ a * (p.2 - q₀.2) + p₀.2)) *
        (2 : ℚ) ^ (q.1 - a) = (k : ℚ)
    calc ((2 : ℚ) ^ a * (q.2 - q₀.2) + p₀.2 - ((2 : ℚ) ^ a * (p.2 - q₀.2) + p₀.2)) *
          (2 : ℚ) ^ (q.1 - a)
        = (q.2 - p.2) * ((2 : ℚ) ^ a * (2 : ℚ) ^ (q.1 - a)) := by ring
      _ = (q.2 - p.2) * (2 : ℚ) ^ q.1 := by rw [hpow]
      _ = (k : ℚ) := hk
  have hfg : ∀ p : X, f (g p) = p := fun p ↦ by
    apply Prod.ext
    · change p.1 - a + a = p.1; ring
    · change (2 : ℚ) ^ (-a) * ((2 : ℚ) ^ a * (p.2 - q₀.2) + p₀.2 - p₀.2) + q₀.2 = p.2
      have hpow : (2 : ℚ) ^ (-a) * (2 : ℚ) ^ a = 1 := by
        rw [← zpow_add₀ (by norm_num : (2 : ℚ) ≠ 0), neg_add_cancel, zpow_zero]
      calc (2 : ℚ) ^ (-a) * ((2 : ℚ) ^ a * (p.2 - q₀.2) + p₀.2 - p₀.2) + q₀.2
          = ((2 : ℚ) ^ (-a) * (2 : ℚ) ^ a) * (p.2 - q₀.2) + q₀.2 := by ring
        _ = p.2 := by rw [hpow]; ring
  have hgf : ∀ p : X, g (f p) = p := fun p ↦ by
    apply Prod.ext
    · change p.1 + a - a = p.1; ring
    · change (2 : ℚ) ^ a * ((2 : ℚ) ^ (-a) * (p.2 - p₀.2) + q₀.2 - q₀.2) + p₀.2 = p.2
      have hpow : (2 : ℚ) ^ a * (2 : ℚ) ^ (-a) = 1 := by
        rw [← zpow_add₀ (by norm_num : (2 : ℚ) ≠ 0), add_neg_cancel, zpow_zero]
      calc (2 : ℚ) ^ a * ((2 : ℚ) ^ (-a) * (p.2 - p₀.2) + q₀.2 - q₀.2) + p₀.2
          = ((2 : ℚ) ^ a * (2 : ℚ) ^ (-a)) * (p.2 - p₀.2) + p₀.2 := by ring
        _ = p.2 := by rw [hpow]; ring
  refine ⟨
    { toFun := f
      invFun := g
      left_inv := hgf
      right_inv := hfg
      continuous_toFun := continuous_def.2 fun U hU p q hp hrel ↦ hU hp (hf_rel hrel)
      continuous_invFun := continuous_def.2 fun U hU p q hp hrel ↦ hU hp (hg_rel hrel) }, ?_⟩
  apply Prod.ext
  · change p₀.1 + (q₀.1 - p₀.1) = q₀.1; ring
  · change (2 : ℚ) ^ (-a) * (p₀.2 - p₀.2) + q₀.2 = q₀.2; ring

private theorem not_normalSpace_X : ¬ @NormalSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  intro hN
  let p : X := (0, 0)
  let q : X := (0, (1 : ℚ) / 2)
  let s : Set X := {x | rel x p}
  let t : Set X := {x | rel x q}
  have hs_closed : IsClosed s := by
    rw [← isOpen_compl_iff]
    intro x y hx hxy hy
    exact hx (rel_trans hxy hy)
  have ht_closed : IsClosed t := by
    rw [← isOpen_compl_iff]
    intro x y hx hxy hy
    exact hx (rel_trans hxy hy)
  have hdisj : Disjoint s t := Set.disjoint_left.2 fun x ⟨_, k₁, hk₁⟩ ⟨_, k₂, hk₂⟩ ↦ by
    simp only [p, q, zpow_zero, mul_one] at hk₁ hk₂
    have hhalf : ((1 : ℚ) / 2) = ((k₂ - k₁ : ℤ) : ℚ) := by push_cast; linarith
    have h2 : (1 : ℚ) = (2 : ℚ) * ((k₂ - k₁ : ℤ) : ℚ) := by linarith
    have h2z : (1 : ℤ) = 2 * (k₂ - k₁) := by exact_mod_cast h2
    omega
  obtain ⟨u, v, hu, hv, hsu, htv, huv⟩ := normal_separation hs_closed ht_closed hdisj
  let r : X := (1, 0)
  have hpr : rel p r := ⟨by change (0 : ℤ) ≤ 1; omega, 0, by simp [p, r]⟩
  have hqr : rel q r := ⟨by change (0 : ℤ) ≤ 1; omega, -1, by norm_num [q, r]⟩
  have hru : r ∈ u := hu (hsu (rel_refl p)) hpr
  have hrv : r ∈ v := hv (htv (rel_refl q)) hqr
  exact Set.disjoint_left.1 huv hru hrv

/-- Resolution of `TBE-OP-11088`: the dyadic affine Alexandrov space on `ℤ × ℚ` is
Alexandrov-discrete, homogeneous, and not normal. -/
theorem curated100Frontier11088 : Curated100Frontier11088 :=
  ⟨X, instTopX, alexandrovDiscrete_X, homogeneousSpace_X, not_normalSpace_X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11088

end
end _Consolidated_025

-- Source: TbeOp11091.lean
section _Consolidated_026

/-!
# The product of the rigid dendrite with the Sierpiński space (TBE-OP-11091)

The rigid dendrite is a nontrivial arc connected rigid T₁ space, so its product with the
Sierpiński space `Prop` is arc connected and rigid, and not semiregular
(`TopologyByExample.SierpinskiProduct`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11091

/-- `TBE-OP-11091` holds: the product of the rigid dendrite with the Sierpiński space is arc
connected and rigid but not semiregular. -/
theorem curated100Frontier11091 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11091 := by
  have _ : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  have _ : PathConnectedSpace RigidDendrite := RigidDendrite.pathConnectedSpace
  have _ : InjectivelyPathConnectedSpace RigidDendrite
      := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  have _ : RigidSpace RigidDendrite := RigidDendrite.rigidSpace
  exact ⟨RigidDendrite × Prop, inferInstance, SierpinskiProduct.injectivelyPathConnectedSpace,
    SierpinskiProduct.rigidSpace, SierpinskiProduct.not_semiregularSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11091

end
end _Consolidated_026

-- Source: TbeOp11092.lean
section _Consolidated_027

/-!
# An arc connected space with a countable dispersion set that is not Baire (TBE-OP-11092)

The rational comb `(ℝ × ℚ) ∪ ({0} × ℝ)` in the plane (`TopologyByExample.RationalComb`) is arc
connected, its rational points form a countable dispersion set, and it is not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11092

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-11092: the rational comb is arc connected, has a countable dispersion set and is not
Baire. -/
theorem curated100Frontier11092 : Curated100Frontier11092 :=
  ⟨RationalComb, inferInstance, (haveI := RationalComb.injectivelyPathConnectedSpace
    .of_injectivelyPathConnectedSpace),
    RationalComb.hasCountableDispersionSet, RationalComb.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11092

end
end _Consolidated_027

-- Source: TbeOp11094.lean
section _Consolidated_028

/-!
# `TBE-OP-11094`: an arc-connected space of second category that is not Baire

Let `S ⊆ ℝ²` be the closed lower half-plane together with the rays `{(q t, t) : t ≥ 0}` of
rational slope `q`. It is star-convex about the origin, hence arc connected. Its open lower
half-plane is an open subspace that is Polish, hence a Baire space, so `S` is not meagre. But the
open set of points of `S` with positive second coordinate is covered by the countably many closed
pieces `{(q t, t) : t ≥ 1/(n+1)}`, each nowhere dense in `S` since nearby rays approach it, so `S`
has a nonempty open meagre subset and is not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11094

/-- The lower half-plane with the rays of rational slope through the origin. -/
def S : Set (ℝ × ℝ) := {p | p.2 ≤ 0 ∨ ∃ q : ℚ, p.1 = q * p.2}

/-- The set `S` is star-convex about the origin. -/
theorem starConvex_S : StarConvex ℝ 0 S := by
  intro p hp a b _ hb _
  simp only [smul_zero, zero_add]
  rcases hp with h | ⟨q, hq⟩
  · exact Or.inl (by simpa using mul_nonpos_of_nonneg_of_nonpos hb h)
  · exact Or.inr ⟨q, by simp only [Prod.smul_fst, hq, smul_eq_mul, Prod.smul_snd]; ring⟩

/-- `S` is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace S
    := injectivelyPathConnectedSpace_of_starConvex starConvex_S

/-- The pieces of the rays above height `1/(n+1)`. -/
def piece (q : ℚ) (n : ℕ) : Set S := {x | x.val.1 = q * x.val.2 ∧ 1 / ((n : ℝ) + 1) ≤ x.val.2}

/-- The pieces are closed. -/
theorem isClosed_piece (q : ℚ) (n : ℕ) : IsClosed (piece q n) := by
  have h1 : Continuous fun x : S => x.val.1 := continuous_fst.comp continuous_subtypeVal
  have h2 : Continuous fun x : S => x.val.2 := continuous_snd.comp continuous_subtypeVal
  exact (isClosed_eq h1 (continuous_const.mul h2)).inter (isClosed_le continuous_const h2)

/-- The pieces are nowhere dense. -/
theorem isNowhereDense_piece (q : ℚ) (n : ℕ) : IsNowhereDense (piece q n) := by
  rw [(isClosed_piece q n).isNowhereDense_iff, interior_eq_empty_iff_dense_compl]
  refine fun w => ?_
  by_cases hw : w ∈ piece q n
  · have hpos : 0 < w.val.2 := lt_of_lt_of_le (by positivity) hw.2
    let u : ℕ → S := fun k => ⟨(((q + 1 / ((k : ℚ) + 1) : ℚ) : ℝ) * w.val.2, w.val.2),
      Or.inr ⟨q + 1 / ((k : ℚ) + 1), rfl⟩⟩
    have hu : Tendsto u atTop (𝓝 w) := by
      refine tendsto_subtype_rng.2 (Prod.tendsto_iff _ _ |>.2 ⟨?_, tendsto_const_nhds⟩)
      have h0 : Tendsto (fun k : ℕ => (q : ℝ) + 1 / ((k : ℝ) + 1)) atTop (𝓝 ((q : ℝ) + 0)) :=
        tendsto_const_nhds.add tendsto_one_div_add_atTop_nhds_zero_nat
      rw [add_zero] at h0
      have h1 := h0.mul_const w.val.2
      rw [← hw.1] at h1
      refine h1.congr fun k => ?_
      simp only [one_div, Rat.cast_add, Rat.cast_inv, Rat.cast_natCast, Rat.cast_one, u]
    refine mem_closure_of_tendsto hu (Eventually.of_forall fun k hk => ?_)
    have h := hk.1
    simp only [u] at h
    push_cast at h
    have : 1 / ((k : ℝ) + 1) * w.val.2 = 0 := by linarith
    have hk0 : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
    exact (mul_pos hk0 hpos).ne' this
  · exact subset_closure hw

/-- The open set of points above the horizontal axis. -/
def upper : Set S := {x | 0 < x.val.2}

/-- The upper part is meagre. -/
theorem isMeagre_upper : IsMeagre upper := by
  refine (isMeagre_iUnion fun q : ℚ => isMeagre_iUnion fun n : ℕ =>
    (isNowhereDense_piece q n).isMeagre).mono fun x hx => ?_
  have hx' : 0 < x.val.2 := hx
  obtain ⟨q, hq⟩ := x.property.resolve_left (not_le.2 hx')
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hx'
  exact mem_iUnion₂.2 ⟨q, n, hq, hn.le⟩

/-- `S` is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace S := by
  intro _
  refine not_isMeagre_of_isOpen ?_ ?_ isMeagre_upper
  · exact isOpen_lt continuous_const (continuous_snd.comp continuous_subtypeVal)
  · exact ⟨⟨(0, 1), Or.inr ⟨0, by simp⟩⟩, by simp [upper]⟩

/-- The open lower half-plane. -/
def H : Set (ℝ × ℝ) := {p | p.2 < 0}

/-- The inclusion of the open lower half-plane into `S`. -/
def incl (p : H) : S := ⟨p.val, Or.inl (le_of_lt p.property)⟩

/-- The inclusion is continuous. -/
theorem continuous_incl : Continuous incl :=
  continuous_subtypeVal.subtype_mk _

/-- The inclusion is an open map. -/
theorem isOpenMap_incl : IsOpenMap incl := by
  intro U hU
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  have hH : IsOpen H := isOpen_lt continuous_snd continuous_const
  have : incl '' (Subtype.val ⁻¹' W) = Subtype.val ⁻¹' (W ∩ H) := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact ⟨hp, p.property⟩
    · rintro ⟨hxW, hxH⟩
      exact ⟨⟨x.val, hxH⟩, hxW, rfl⟩
  rw [this]
  exact continuous_subtypeVal.isOpen_preimage _ (hW.inter hH)

/-- `S` is not meagre. -/
theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set S) := by
  intro h
  have hH : IsOpen H := isOpen_lt continuous_snd continuous_const
  have : PolishSpace H := hH.polishSpace
  have hm := h.preimage_of_isOpenMap continuous_incl isOpenMap_incl
  rw [preimage_univ] at hm
  exact not_isMeagre_of_isOpen isOpen_univ ⟨⟨(0, -1), by simp [H]⟩, mem_univ _⟩ hm

/-- `TBE-OP-11094` has a positive answer. -/
theorem curated100Frontier11094 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11094 :=
  ⟨S, inferInstance, (haveI := injectivelyPathConnectedSpace
    .of_injectivelyPathConnectedSpace), not_isMeagre_univ, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11094

end
end _Consolidated_028

-- Source: TbeOp11095.lean
section _Consolidated_029

/-!
# An arc-connected space with the fixed-point property that is not a $d$-space (TBE-OP-11095)

The witness and its properties are in `TopologyByExample.Spaces.UnitIntervalUpperENat`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open TopologyByExample.UnitIntervalUpperENat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11095

/-- `TBE-OP-11095` has a positive answer. -/
theorem curated100Frontier11095 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11095 :=
  ⟨X, inferInstance, injectivelyPathConnectedSpace, fixedPointProperty, not_dSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11095

end
end _Consolidated_029

-- Source: TbeOp11098.lean
section _Consolidated_030

/-!
# A P-space of cardinality `𝔠` whose weight exceeds `𝔠` (TBE-OP-11098)

The space `TopologyByExample.TraceCodeSpace` is a P-space of cardinality `𝔠` without a base of
cardinality at most `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11098

/-- `TBE-OP-11098` has a positive answer. -/
theorem curated100Frontier11098 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11098 :=
  ⟨TraceCodeSpace, inferInstance, TraceCodeSpace.mk_space, TraceCodeSpace.pSpace,
    TraceCodeSpace.not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11098

end
end _Consolidated_030

-- Source: TbeOp11100.lean
section _Consolidated_031

/-!
# Resolution of `TBE-OP-11100`

We construct a subspace `X = ℕ ∪ range branchUltrafilter ⊆ βℕ` (`Ultrafilter ℕ`) using the
continuum-sized family of nonprincipal branch ultrafilters from `StoneCechNaturals`:
* **`#X = 𝔠`:** union of a countable set (`ℕ`) and `range branchUltrafilter` of cardinality `𝔠`.
* **Sequentially discrete:** subspace of `Ultrafilter ℕ`, which is extremally disconnected
  (`StoneCechNaturals.extremallyDisconnected`) and hence sequentially discrete
  (`SequentiallyDiscreteSpace.of_extremallyDisconnected`).
* **Not countable dense homogeneous:** `D₁ = ℕ` and `D₂ = ℕ ∪ {p}` (for any branch ultrafilter `p`)
  are both countable dense subsets of `X`, yet every point of `D₁` is isolated in `X` whereas `p`
  is not, so no autohomeomorphism of `X` can map `D₁` onto `D₂`.

This resolves `TBE-OP-11100` affirmatively in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample
open TopologyByExample.StoneCechNaturals
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11100

/-- The subspace `ℕ ∪ range branchUltrafilter ⊆ Ultrafilter ℕ`. -/
private noncomputable def Xset : Set (Ultrafilter ℕ) :=
  range (pure : ℕ → Ultrafilter ℕ) ∪ range branchUltrafilter

private abbrev X : Type := ↥Xset

private theorem card_X : #X = 𝔠 := by
  apply le_antisymm
  · have h1 : #Xset ≤ #(range (pure : ℕ → Ultrafilter ℕ)) + #(range branchUltrafilter) :=
      Cardinal.mk_union_le _ _
    have h2 : #(range (pure : ℕ → Ultrafilter ℕ)) ≤ ℵ₀ := by
      simpa only [le_aleph0_iff_subtype_countable, mem_range,
          mk_eq_aleph0] using Cardinal.mk_range_le (f := (pure : ℕ → Ultrafilter ℕ))
    have h3 : #(range branchUltrafilter) ≤ 𝔠 := mk_range_branchUltrafilter.le
    calc #X ≤ ℵ₀ + 𝔠 := h1.trans (add_le_add h2 h3)
      _ = 𝔠 := Cardinal.add_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
  · rw [← mk_range_branchUltrafilter]
    exact Cardinal.mk_le_mk_of_subset subset_union_right

private theorem sequentiallyDiscrete_X : SequentiallyDiscreteSpace X := by
  have _ : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  have hβ : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  refine ⟨fun u x ht ↦ ?_⟩
  have ht' : Tendsto (fun n ↦ (u n).val) atTop (𝓝 x.val) :=
    continuous_subtypeVal.continuousAt.tendsto.comp ht
  filter_upwards [hβ.eventually_eq_of_tendsto _ x.val ht'] with n hn
  exact Subtype.ext hn

private theorem not_countableDenseHomogeneous_X : ¬ CountableDenseHomogeneousSpace X := by
  intro hCDH
  let D₁ : Set X := {z | z.val ∈ range (pure : ℕ → Ultrafilter ℕ)}
  let f₀ : ℕ → Bool := fun _ ↦ false
  let p : X := ⟨branchUltrafilter f₀, Or.inr ⟨f₀, rfl⟩⟩
  let D₂ : Set X := insert p D₁
  have hD₁_cnt : D₁.Countable := by
    have : D₁ = (fun n : ℕ ↦ (⟨pure n, Or.inl ⟨n, rfl⟩⟩ : X)) '' univ := by
      ext ⟨z, hz⟩
      simp only [D₁, mem_ofPred_eq, mem_image, mem_univ, true_and, mem_range]
      constructor
      · rintro ⟨n, rfl⟩; exact ⟨n, rfl⟩
      · rintro ⟨n, hn⟩; exact ⟨n, congrArg Subtype.val hn⟩
    rw [this]
    exact countable_univ.image _
  have hD₁_dense : Dense D₁ := by
    intro z
    rw [mem_closure_iff]
    intro U hU hzU
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    have hne : (V ∩ range (pure : ℕ → Ultrafilter ℕ)).Nonempty :=
      denseRange_pure.inter_open_nonempty V hV ⟨z.val, hzU⟩
    obtain ⟨_, hwV, n, rfl⟩ := hne
    exact ⟨⟨pure n, Or.inl ⟨n, rfl⟩⟩, hwV, n, rfl⟩
  have hD₂_cnt : D₂.Countable := hD₁_cnt.insert p
  have hD₂_dense : Dense D₂ := hD₁_dense.mono (subset_insert p D₁)
  obtain ⟨h, hh⟩ := hCDH.out D₁ D₂ hD₁_cnt hD₁_dense hD₂_cnt hD₂_dense
  have hp_mem : p ∈ h '' D₁ := hh.symm ▸ mem_insert p D₁
  obtain ⟨q, hqD₁, hqp⟩ := hp_mem
  obtain ⟨n, hqn⟩ := hqD₁
  have hq_iso : IsOpen ({q} : Set X) := by
    have hopenβ : IsOpen ({u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u}) :=
      ultrafilter_isOpen_basic {n}
    have hpre : (Subtype.val : X → Ultrafilter ℕ) ⁻¹' {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} =
        {q} := by
      ext z
      simp only [mem_preimage, mem_ofPred_eq, mem_singleton_iff]
      constructor
      · intro hz
        obtain ⟨m, hm, hzm⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hz
        rw [mem_singleton_iff] at hm
        subst hm
        exact Subtype.ext (hzm.trans hqn)
      · rintro rfl
        rw [← hqn]
        simp only [Ultrafilter.mem_pure, mem_singleton_iff]
    rw [← hpre]
    exact hopenβ.preimage continuous_subtypeVal
  have hp_iso : IsOpen ({p} : Set X) := by
    have himg : h '' {q} = {p} := by rw [image_singleton, hqp]
    rw [← himg]
    exact h.isOpenMap {q} hq_iso
  obtain ⟨z, hz_eq, hzD₁⟩ := (mem_closure_iff.1 (hD₁_dense p)) {p} hp_iso rfl
  rw [mem_singleton_iff] at hz_eq
  subst hz_eq
  obtain ⟨m, hm⟩ := hzD₁
  have hmem : ({m} : Set ℕ) ∈ branchUltrafilter f₀ := by
    change ({m} : Set ℕ) ∈ p.val
    rw [← hm]
    simp only [Ultrafilter.mem_pure, mem_singleton_iff]
  exact notMem_branchUltrafilter_of_finite f₀ (finite_singleton m) hmem

/-- Resolution of `TBE-OP-11100`: `ℕ ∪ range branchUltrafilter ⊆ βℕ` has cardinality `𝔠`, is
sequentially discrete, and is not countable dense homogeneous. -/
theorem curated100Frontier11100 : Curated100Frontier11100 :=
  ⟨X, inferInstance, card_X, sequentiallyDiscrete_X, not_countableDenseHomogeneous_X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11100

end
end _Consolidated_031

-- Source: TbeOp11117.lean
section _Consolidated_032

/-!
# The Michael line: hereditarily paracompact, submetrizable, not perfectly normal (TBE-OP-11117)

The Michael line (the real line in which every set of irrational numbers is also open) is
hereditarily paracompact (every subspace is paracompact), and it is submetrizable: the Euclidean
topology is a coarser metrizable topology. Its closed set of rationals is not a `Gδ`, so it is
not perfectly normal.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11117

/-- The Michael line is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace MichaelLine :=
  ⟨MichaelLine.paracompactSpace_subtype⟩

/-- The Michael line is submetrizable: the Euclidean topology is coarser and metrizable. -/
theorem submetrizableSpace : SubmetrizableSpace MichaelLine := by
  refine ⟨⟨induced MichaelLine.toReal inferInstance,
    MichaelLine.continuous_toReal.le_induced, ?_⟩⟩
  let _ : TopologicalSpace MichaelLine := induced MichaelLine.toReal inferInstance
  exact IsEmbedding.metrizableSpace (f := MichaelLine.toReal) ⟨⟨rfl⟩, MichaelLine.toReal.injective⟩

/-- `TBE-OP-11117`: there is a hereditarily paracompact submetrizable space that is not perfectly
normal. -/
theorem curated100Frontier11117 : OpenProblems.FrontierMined.Curated100Frontier11117 :=
  ⟨MichaelLine, inferInstance, hereditarilyParacompactSpace, submetrizableSpace,
    MichaelLine.not_perfectlyNormalSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11117

end
end _Consolidated_032

-- Source: TbeOp11118And11119.lean
section _Consolidated_033

/-!
# Resolution of `TBE-OP-11118` and `TBE-OP-11119`

We construct a homogeneous, hyperconnected, ultraconnected space whose weight exceeds the
continuum `𝔠`, resolving both `TBE-OP-11118` and `TBE-OP-11119` affirmatively in ZFC.

Let `I := Set (Set ℝ)` (so `#I = 2^(2^ℵ₀)`) and `X := I → ℤ` equipped with the upper-set
(Alexandrov) topology of the pointwise partial order `f ≤ g ↔ ∀ i, f i ≤ g i`:
* **Homogeneous:** pointwise translation `f ↦ f + c` is an order-automorphism for every `c : X`.
* **Hyperconnected (`PreirreducibleSpace`):** any two nonempty upper sets `U, V` meet at
  `max f g` for `f ∈ U, g ∈ V`.
* **Ultraconnected:** for any `f, g : X`, `min f g` lies in `closure {f} ∩ closure {g}` since
  every upper set containing `min f g` contains both `f` and `g`.
* **Weight `> 𝔠`:** since `≤` is antisymmetric, `X` is `T₀`, so any topological basis `B`
  injectively separates points via `x ↦ {U ∈ B | x ∈ U}`, forcing `#X ≤ 2^(#B)`. Since
  `#X ≥ #I = 2^(2^ℵ₀) > 2^𝔠`, no basis can have `#B ≤ 𝔠`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11118And11119

private abbrev Idx : Type := Set ℝ

private abbrev X : Type := Idx → ℤ

/-- The upper-set (Alexandrov) topology on `X = (Set (Set ℝ) → ℤ)` for the pointwise order. -/
private abbrev instTopX : TopologicalSpace X where
  IsOpen U := ∀ ⦃f g : X⦄, f ∈ U → f ≤ g → g ∈ U
  isOpen_univ := fun _ _ _ _ ↦ trivial
  isOpen_inter := fun _ _ hs ht _ _ ⟨h1, h2⟩ hle ↦ ⟨hs h1 hle, ht h2 hle⟩
  isOpen_sUnion := fun _ hS _ _ ⟨U, hUS, hfU⟩ hle ↦ ⟨U, hUS, hS U hUS hfU hle⟩

private theorem homogeneousSpace_X : @HomogeneousSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  refine ⟨fun f₀ g₀ ↦ ?_⟩
  let c : X := g₀ - f₀
  refine ⟨
    { toFun := fun f ↦ f + c
      invFun := fun f ↦ f - c
      left_inv := fun f ↦ by ext i; dsimp only [Pi.sub_apply, Pi.add_apply]; ring
      right_inv := fun f ↦ by ext i; dsimp only [Pi.add_apply, Pi.sub_apply]; ring
      continuous_toFun := continuous_def.2 fun U hU f g hf hle ↦
        hU hf (fun i ↦ Int.add_le_add_right (hle i) (c i))
      continuous_invFun := continuous_def.2 fun U hU f g hf hle ↦
        hU hf (fun i ↦ sub_le_sub_right (hle i) (c i)) }, ?_⟩
  ext i
  change f₀ i + (g₀ i - f₀ i) = g₀ i
  ring

private theorem preirreducibleSpace_X : @PreirreducibleSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  refine ⟨fun U V hU hV ⟨f, _, hf⟩ ⟨g, _, hg⟩ ↦ ?_⟩
  exact ⟨fun i ↦ max (f i) (g i), trivial,
    hU hf (fun i ↦ le_max_left _ _), hV hg (fun i ↦ le_max_right _ _)⟩

private theorem ultraconnectedSpace_X : @UltraconnectedSpace X instTopX := by
  let _ : TopologicalSpace X := instTopX
  refine ⟨fun f g ↦ ⟨fun i ↦ min (f i) (g i), ?_, ?_⟩⟩
  · rw [mem_closure_iff]
    intro U hU hmin
    exact ⟨f, hU hmin (fun i ↦ min_le_left _ _), rfl⟩
  · rw [mem_closure_iff]
    intro U hU hmin
    exact ⟨g, hU hmin (fun i ↦ min_le_right _ _), rfl⟩

private theorem not_weightAtMostContinuum_X : ¬ @WeightAtMostContinuum X instTopX := by
  let _ : TopologicalSpace X := instTopX
  rintro ⟨B, hB, hBcard⟩
  -- `x ↦ {U ∈ B | x ∈ U}` is injective on `X` because `≤` is antisymmetric.
  have hinj : Function.Injective (fun f : X ↦ ({U : B | f ∈ U.val} : Set B)) := by
    intro f g hfg
    have hle : ∀ x y : X, ({U : B | x ∈ U.val} : Set B) = {U : B | y ∈ U.val} → x ≤ y := by
      intro x y hxy
      let U : Set X := {z | x ≤ z}
      have hU_open : IsOpen U := fun _ _ h1 h2 ↦ le_trans h1 h2
      have hxU : x ∈ U := show x ≤ x from le_rfl
      obtain ⟨V, hVB, hxV, hVU⟩ := hB.isOpen_iff.1 hU_open x hxU
      have hyV : y ∈ V := by
        have hmem : (⟨V, hVB⟩ : B) ∈ ({W : B | x ∈ W.val} : Set B) := hxV
        rw [hxy] at hmem
        exact hmem
      exact hVU hyV
    exact le_antisymm (hle f g hfg) (hle g f hfg.symm)
  have hX_le : #X ≤ 2 ^ #B := by
    have h1 : #X ≤ #(Set B) := Cardinal.mk_le_of_injective hinj
    rwa [Cardinal.mk_set] at h1
  have hB_pow : (2 : Cardinal) ^ #B ≤ 2 ^ 𝔠 :=
    Cardinal.power_le_power_left (by norm_num) hBcard
  have hIdx_eq : #Idx = 2 ^ 𝔠 := by
    rw [Cardinal.mk_set, Cardinal.mk_real]
  have hX_ge : (2 : Cardinal) ^ #Idx ≤ #X := by
    classical
    have hinj2 : Function.Injective
        (fun S : Set Idx ↦ (fun i : Idx ↦ if i ∈ S then (1 : ℤ) else 0)) := by
      intro S T hST
      ext i
      have hi := congrFun hST i
      by_cases hS : i ∈ S <;> by_cases hT : i ∈ T <;> simp [hS, hT] at hi ⊢
    have h := Cardinal.mk_le_of_injective hinj2
    rwa [Cardinal.mk_set] at h
  have hlt : (2 : Cardinal) ^ 𝔠 < 2 ^ #Idx := by
    rw [hIdx_eq]
    exact Cardinal.cantor (2 ^ 𝔠)
  exact not_lt_of_ge (hX_ge.trans (hX_le.trans hB_pow)) hlt

/-- Resolution of `TBE-OP-11118`: the upper-set Alexandrov space on `Set (Set ℝ) → ℤ` is
homogeneous, hyperconnected, and has weight exceeding `𝔠`. -/
theorem curated100Frontier11118 : Curated100Frontier11118 :=
  ⟨X, instTopX, homogeneousSpace_X, preirreducibleSpace_X, not_weightAtMostContinuum_X⟩

/-- Resolution of `TBE-OP-11119`: the same space is homogeneous, ultraconnected, and has weight
exceeding `𝔠`. -/
theorem curated100Frontier11119 : Curated100Frontier11119 :=
  ⟨X, instTopX, homogeneousSpace_X, ultraconnectedSpace_X, not_weightAtMostContinuum_X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11118And11119

end
end _Consolidated_033

-- Source: TbeOp11127.lean
section _Consolidated_034

/-!
# A regular strongly connected space of weight greater than `𝔠` (TBE-OP-11127)

The witness is the power `H ^ (Set ℝ)` of Hewitt's condensed Bernstein–Niemytzki corkscrew `H`,
a regular Hausdorff space on which every continuous real function is constant. Products of
regular spaces are regular, powers of strongly connected spaces are strongly connected
(`TopologyByExample.stronglyConnectedSpace_pi`), and a power of a Hausdorff space with two
points has weight at least the size of the index set
(`TopologyByExample.PowerWeight.mk_le_of_isTopologicalBasis`), here `2 ^ 𝔠 > 𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11127

/-- TBE-OP-11127: a power of Hewitt's condensed Bernstein–Niemytzki corkscrew indexed by the sets
of reals is regular and strongly connected, but has weight greater than `𝔠`. -/
theorem curated100Frontier11127 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11127 := by
  have := HewittCondensedBernsteinNiemytzki.stronglyConnectedSpace
  obtain ⟨a, b, hab⟩ := exists_pair_ne HewittCondensedBernsteinNiemytzki.Space
  refine ⟨Set ℝ → HewittCondensedBernsteinNiemytzki.Space, inferInstance, inferInstance,
    inferInstance, fun ⟨B, hB, hc⟩ => ?_⟩
  have h1 := PowerWeight.mk_le_of_isTopologicalBasis hab hB
  have h2 : 𝔠 < #(Set ℝ) := by
    rw [Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _
  exact absurd (h2.trans_le (h1.trans hc)) (lt_irrefl _)

end TopologyByExample.OpenProblems.Solutions.TbeOp11127

end
end _Consolidated_034

-- Source: TbeOp11128And11130.lean
section _Consolidated_035

/-!
# Resolutions of `TBE-OP-11128` and `TBE-OP-11130`

For any nonempty path-connected space `Y` with basepoint `y₀`, we attach a 2-point Sierpiński
tail `Fin 2` to `Y` at `y₀`: a subset `U ⊆ Tail Y y₀` is open iff `Tail.inl ⁻¹' U` is open in `Y`,
`Tail.inl y₀ ∈ U → Tail.inr 0 ∈ U`, and `Tail.inr 1 ∈ U → Tail.inr 0 ∈ U`.
* **Path-connected:** `Tail.inl y₀` and `Tail.inr 1` both join to `Tail.inr 0` by two-valued paths.
* **Not arc-connected:** `{Tail.inr 0, Tail.inr 1}` is a 2-element open neighborhood of
  `Tail.inr 1`, so any path starting at `Tail.inr 1` maps an entire open neighborhood `[0, ε)` of
  `0` into a 2-element set and cannot be injective.
* **Retraction onto `Y`:** `r (Tail.inl y) = y`, `r (Tail.inr _) = y₀` is continuous and satisfies
  `r ∘ Tail.inl = id`, so `π₁(Y, x)` embeds as a subgroup of `π₁(Tail Y y₀, Tail.inl x)`.

Instantiating `Y = KleinBottle` (non-abelian `π₁`) resolves `TBE-OP-11128`, and instantiating
`Y = RealProjectiveThreeSpace` (non-torsion-free `π₁`) resolves `TBE-OP-11130`, both
affirmatively in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11128And11130

/-- The space `Y` with a 2-point Sierpiński tail attached at `y₀`. -/
private inductive Tail (Y : Type*) (_ : Y) : Type _
  | inl : Y → Tail Y _
  | inr : Fin 2 → Tail Y _

private local instance instTailTop {Y : Type*} [TopologicalSpace Y] {y₀ : Y} :
    TopologicalSpace (Tail Y y₀) where
  IsOpen U :=
    IsOpen ((Tail.inl : Y → Tail Y y₀) ⁻¹' U) ∧
    (Tail.inl y₀ ∈ U → Tail.inr 0 ∈ U) ∧
    (Tail.inr 1 ∈ U → Tail.inr 0 ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ trivial, fun _ ↦ trivial⟩
  isOpen_inter _ _ hU hV :=
    ⟨hU.1.inter hV.1,
      fun h ↦ ⟨hU.2.1 h.1, hV.2.1 h.2⟩,
      fun h ↦ ⟨hU.2.2 h.1, hV.2.2 h.2⟩⟩
  isOpen_sUnion S hS :=
    ⟨by
        rw [preimage_sUnion]
        exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1,
      fun h ↦ by
        obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
        exact mem_sUnion.2 ⟨U, hUS, (hS U hUS).2.1 hU⟩,
      fun h ↦ by
        obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
        exact mem_sUnion.2 ⟨U, hUS, (hS U hUS).2.2 hU⟩⟩

private def retract {Y : Type*} {y₀ : Y} : Tail Y y₀ → Y
  | Tail.inl y => y
  | Tail.inr _ => y₀

private theorem continuous_retract {Y : Type*} [TopologicalSpace Y] {y₀ : Y} :
    Continuous (retract (y₀ := y₀)) := by
  rw [continuous_def]
  intro W hW
  exact ⟨hW, fun h ↦ h, fun h ↦ h⟩

private theorem continuous_inl {Y : Type*} [TopologicalSpace Y] {y₀ : Y} :
    Continuous (Tail.inl : Y → Tail Y y₀) := by
  rw [continuous_def]
  intro U hU
  exact hU.1

private theorem pathPreconnected_tail {Y : Type*} [TopologicalSpace Y] [PathConnectedSpace Y]
    (y₀ : Y) : PathPreconnectedSpace (Tail Y y₀) := by
  have hjoin_two : ∀ (a : Tail Y y₀),
      (∀ U : Set (Tail Y y₀), IsOpen U → a ∈ U → Tail.inr 0 ∈ U) → Joined a (Tail.inr 0) := by
    intro a ha
    refine ⟨⟨⟨fun t ↦ if t = 0 then a else Tail.inr 0, ?_⟩, by simp, by simp⟩⟩
    rw [continuous_def]
    intro U hU
    by_cases haU : a ∈ U
    · have h0U : Tail.inr 0 ∈ U := ha U hU haU
      have hEq : (fun t : unitInterval ↦ if t = 0 then a else Tail.inr 0) ⁻¹' U = univ := by
        apply eq_univ_of_forall; intro t; simp only [mem_preimage]
        split_ifs <;> assumption
      rw [hEq]; exact isOpen_univ
    · by_cases h0U : Tail.inr 0 ∈ U
      · have hEq : (fun t : unitInterval ↦ if t = 0 then a else Tail.inr 0) ⁻¹' U =
            {t : unitInterval | t ≠ 0} := by
          ext t; simp only [mem_preimage, mem_ofPred_eq]
          split_ifs with ht
          · exact ⟨fun h ↦ absurd h haU, fun h ↦ absurd ht h⟩
          · exact ⟨fun _ ↦ ht, fun _ ↦ h0U⟩
        rw [hEq]; exact isClosed_singleton.isOpen_compl
      · have hEq : (fun t : unitInterval ↦ if t = 0 then a else Tail.inr 0) ⁻¹' U = ∅ := by
          ext t; simp only [mem_preimage, mem_empty_iff_false, iff_false]
          split_ifs <;> assumption
        rw [hEq]; exact isOpen_empty
  have hjoin_y0 : Joined (Tail.inl y₀ : Tail Y y₀) (Tail.inr 0) :=
    hjoin_two (Tail.inl y₀) fun _ hU h ↦ hU.2.1 h
  have hjoin_1 : Joined (Tail.inr 1 : Tail Y y₀) (Tail.inr 0) :=
    hjoin_two (Tail.inr 1) fun _ hU h ↦ hU.2.2 h
  have hjoin_base : ∀ x : Tail Y y₀, Joined x (Tail.inr 0) := fun x ↦ by
    cases x with
    | inl y =>
      obtain ⟨γ⟩ := PathConnectedSpace.joined y y₀
      exact Joined.trans ⟨γ.map (continuous_inl (y₀ := y₀))⟩ hjoin_y0
    | inr i =>
      fin_cases i
      · exact Joined.refl (Tail.inr 0)
      · exact hjoin_1
  exact ⟨fun x y ↦ (hjoin_base x).trans (hjoin_base y).symm⟩

private theorem not_injectivelyPathConnected_tail {Y : Type*} [TopologicalSpace Y] (y₀ : Y) :
    ¬ InjectivelyPathConnectedSpace (Tail Y y₀) := by
  intro hArc
  obtain ⟨p, hp_inj⟩ := hArc.exists_injective_path (Tail.inr 1) (Tail.inl y₀) (by simp)
  let V : Set (Tail Y y₀) := {Tail.inr 0, Tail.inr 1}
  have hVopen : IsOpen V := by
    refine ⟨?_, ?_, ?_⟩
    · have : (Tail.inl : Y → Tail Y y₀) ⁻¹' V = ∅ := by ext y; simp only [Fin.isValue,
        mem_preimage, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self,
        mem_empty_iff_false, V]
      rw [this]; exact isOpen_empty
    · simp only [Fin.isValue, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self,
        Tail.inr.injEq, zero_ne_one, or_false, implies_true, V]
    · intro _; exact Or.inl rfl
  have hpre_open : IsOpen (p ⁻¹' V) := hVopen.preimage p.continuous
  have h0_mem : (0 : unitInterval) ∈ p ⁻¹' V := by
    change p 0 ∈ V
    rw [p.source]
    exact Or.inr rfl
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hpre_open 0 h0_mem
  let δ : ℝ := min (ε / 2) (1 / 2)
  have hδpos : 0 < δ := lt_min (by linarith) (by norm_num)
  have hδle1 : δ ≤ 1 / 2 := min_le_right _ _
  have hδltε : δ < ε := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  let t0 : unitInterval := 0
  let t1 : unitInterval := ⟨δ / 2, by linarith, by linarith⟩
  let t2 : unitInterval := ⟨δ, by linarith, by linarith⟩
  have ht0 : p t0 ∈ V := h0_mem
  have ht1 : p t1 ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    dsimp only [Icc.coe_zero, t1]; rw [sub_zero, abs_of_pos (by linarith)]; linarith)
  have ht2 : p t2 ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    dsimp only [Icc.coe_zero, t2]; rw [sub_zero, abs_of_pos hδpos]; exact hδltε)
  have h01 : t0 ≠ t1 := fun h ↦ by
    have := congrArg Subtype.val h; dsimp only [Icc.coe_zero, t0, t1] at this; linarith
  have h02 : t0 ≠ t2 := fun h ↦ by
    have := congrArg Subtype.val h; dsimp only [Icc.coe_zero, t0, t2] at this; linarith
  have h12 : t1 ≠ t2 := fun h ↦ by
    have := congrArg Subtype.val h; dsimp only [t1, t2] at this; linarith
  rcases ht0 with h0 | h0 <;> rcases ht1 with h1 | h1 <;> rcases ht2 with h2 | h2
  · exact h01 (hp_inj (h0.trans h1.symm))
  · exact h01 (hp_inj (h0.trans h1.symm))
  · exact h02 (hp_inj (h0.trans h2.symm))
  · exact h12 (hp_inj (h1.trans h2.symm))
  · exact h12 (hp_inj (h1.trans h2.symm))
  · exact h02 (hp_inj (h0.trans h2.symm))
  · exact h01 (hp_inj (h0.trans h1.symm))
  · exact h01 (hp_inj (h0.trans h1.symm))

private noncomputable def mapPi1 {Y : Type*} [TopologicalSpace Y] (y₀ x : Y) :
    FundamentalGroup Y x →* FundamentalGroup (Tail Y y₀) (Tail.inl x) :=
  FundamentalGroup.mapOfEq ⟨(Tail.inl : Y → Tail Y y₀), continuous_inl⟩ rfl

private theorem mapPi1_injective {Y : Type*} [TopologicalSpace Y] (y₀ x : Y) :
    Function.Injective (mapPi1 y₀ x) := by
  let fi : C(Y, Tail Y y₀) := ⟨(Tail.inl : Y → Tail Y y₀), continuous_inl⟩
  let fr : C(Tail Y y₀, Y) := ⟨retract (y₀ := y₀), continuous_retract⟩
  intro a b hab
  have h1 : FundamentalGroup.mapOfEq fr (show fr (Tail.inl x) = x from rfl) (mapPi1 y₀ x a) =
      FundamentalGroup.mapOfEq fr (show fr (Tail.inl x) = x from rfl) (mapPi1 y₀ x b) :=
    congrArg _ hab
  have hcomp : ∀ g : FundamentalGroup Y x,
      FundamentalGroup.mapOfEq fr (show fr (Tail.inl x) = x from rfl) (mapPi1 y₀ x g) = g := by
    intro g
    cases g with
    | of q =>
      dsimp only [mapPi1]
      rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
      congr 1
      induction q using Quotient.ind with
      | _ γ =>
        apply Quotient.sound
        change Path.Homotopic _ γ
        convert Path.Homotopic.refl γ using 1
        ext t; rfl
  rwa [hcomp a, hcomp b] at h1

/-- Resolution of `TBE-OP-11128`: attaching a 2-point Sierpiński tail to the Klein bottle yields a
path-connected, non-arc-connected space with non-abelian fundamental group. -/
theorem curated100Frontier11128 : Curated100Frontier11128 := by
  obtain ⟨y₀⟩ : Nonempty KleinBottle := inferInstance
  refine ⟨Tail KleinBottle y₀, instTailTop, pathPreconnected_tail y₀, ?_,
    (fun _ ↦ not_injectivelyPathConnected_tail y₀ inferInstance)⟩
  intro hAb
  apply KleinBottle.not_abelianFundamentalGroupSpace
  refine ⟨fun x a b ↦ ?_⟩
  apply mapPi1_injective y₀ x
  rw [map_mul, map_mul]
  exact hAb.out (Tail.inl x) _ _

/-- Resolution of `TBE-OP-11130`: attaching a 2-point Sierpiński tail to `ℝP³` yields a
path-connected, non-arc-connected space whose fundamental group is not torsion-free. -/
theorem curated100Frontier11130 : Curated100Frontier11130 := by
  have _ : PathConnectedSpace RealProjectiveThreeSpace :=
    CWManifolds.realProjectiveThreeSpace_pathConnectedSpace
  obtain ⟨y₀⟩ : Nonempty RealProjectiveThreeSpace := inferInstance
  refine ⟨Tail RealProjectiveThreeSpace y₀, instTailTop, pathPreconnected_tail y₀,
    (fun _ ↦ not_injectivelyPathConnected_tail y₀ inferInstance), ?_⟩
  intro hTF
  apply CWManifolds.realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
  refine ⟨fun x g n hn hgn ↦ ?_⟩
  apply mapPi1_injective y₀ x
  rw [map_one]
  exact hTF.out (Tail.inl x) _ n hn (by rw [← map_pow, hgn, map_one])

end TopologyByExample.OpenProblems.Solutions.TbeOp11128And11130

end
end _Consolidated_035

-- Source: TbeOp11133.lean
section _Consolidated_036

/-!
# A hereditarily separable CW complex that is not Baire (TBE-OP-11133)

The countable direct sum `RealDirectSum = ℝ^∞` with its inductive-limit topology is a CW complex.
It is hereditarily separable, and it is not a Baire space, since it is the union of the countably
many closed subspaces `ℝ^n`, each with empty interior.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11133

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-11133: the CW complex `RealDirectSum` is hereditarily separable and not Baire. -/
theorem curated100Frontier11133 : Curated100Frontier11133 :=
  ⟨RealDirectSum, inferInstance, RealDirectSum.cwComplexSpace,
    RealDirectSum.hereditarilySeparableSpace, RealDirectSum.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11133

end
end _Consolidated_036

-- Source: TbeOp11138.lean
section _Consolidated_037

/-!
# A hereditarily paracompact meagre space that is not coherent (TBE-OP-11138)

The witness and its properties are in `TopologyByExample.Spaces.TwoBottomChains`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.TwoBottomChains

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11138

/-- TBE-OP-11138 holds: there is a hereditarily paracompact space that is not coherent and is
meagre in itself. -/
theorem curated100Frontier11138 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11138 :=
  ⟨Pt, inferInstance, hereditarilyParacompactSpace, not_coherentSpace,
    fun h ↦ h isMeagre_univ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11138

end
end _Consolidated_037

-- Source: TbeOp11139.lean
section _Consolidated_038

/-!
# A rigid simply connected space that is not contractible (TBE-OP-11139)

There is a rigid, simply connected space that is not contractible.

The witness is a nine-point finite T₀ space: the six-point model of the 2-sphere (two minimal
points, two points above both, two points above those) with three beat points attached, one below
the first minimal point, one below the first middle point only and one above the first maximal
point. These decorations make the poset rigid, which a search certificate checks.

* Its fundamental group is computed from the edge-path presentation of the poset and a Tietze
  certificate reducing it to the trivial group (the certificate was produced by
  `tools/finite_t0_pi1_certificates.py`, here without passing to the core).
* It is not contractible: a contractible finite T₀ space is rationally acyclic and hence has the
  fixed-point property, but retracting onto the sphere model and applying its antipodal symmetry
  gives a continuous self-map without fixed points.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.FinitePoset TopologyByExample.FinitePoset.Pi1Cert
open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples
open TopologyByExample.FinitePoset.MapSearch

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11139

/-- The trivial group, with no generators. -/
def trivialPres : Pres := ⟨0, []⟩

/-- The space: a decorated sphere. -/
def decoCode : Code :=
  ⟨[
    1, 3, 4, 8, 31, 39, 127, 191, 383], by decide +kernel⟩

/-- A BFS spanning tree of the comparability graph of `decoCode`. -/
def decoTree : TreeData :=
  ⟨0,
  [
    0, 0, 4, 4, 0, 0, 0, 0, 0],
  [
    0, 1, 2, 2, 1, 1, 1, 1, 1]⟩

theorem decoTree_check : decoTree.check decoCode = true := by decide +kernel

/-- The strictly comparable pairs of `decoCode`. -/
def decoPairs : List (ℕ × ℕ) :=
  [
    (0, 1), (0, 4), (1, 4), (2, 4), (3, 4), (0, 5), (1, 5), (2, 5), (0, 6), (1, 6), (2, 6), (3, 6),
    (4, 6), (5, 6), (0, 7), (1, 7), (2, 7), (3, 7), (4, 7), (5, 7), (0, 8), (1, 8), (2, 8), (3, 8),
    (4, 8), (5, 8), (6, 8)]

theorem decoPairs_eq : edgeList decoCode = decoPairs := by decide +kernel

/-- The generator indices of `decoPairs`, packed. -/
def decoIndex : IdxTable :=
  ⟨5, ofChunks [
      22480027648000, 736549645352651140, 3313241388220506, 9223372043451367424,
        468374361246544694]⟩

theorem decoIndex_check : decoIndex.checkFrom decoCode.n 0 decoPairs = true := by
  decide +kernel

/-- The edge-path presentation of `decoCode`. -/
def decoEdge : Pres :=
  ⟨27, [
    [0, 4, 3], [0, 12, 11], [0, 18, 17], [0, 30, 29], [0, 42, 41], [2, 24, 17], [2, 36, 29],
    [2, 48, 41], [4, 24, 19], [4, 36, 31], [4, 48, 43], [6, 24, 21], [6, 36, 33], [6, 48, 45],
    [8, 24, 23], [8, 36, 35], [8, 48, 47], [10, 26, 17], [10, 38, 29], [10, 50, 41], [12, 26, 19],
    [12, 38, 31], [12, 50, 43], [14, 26, 21], [14, 38, 33], [14, 50, 45], [16, 52, 41],
    [18, 52, 43], [20, 52, 45], [22, 52, 47], [24, 52, 49], [26, 52, 51], [0], [6], [8], [2], [10],
    [16], [28], [40]]⟩

theorem decoEdge_eq : edgePres decoCode decoTree = decoEdge := by
  rw [edgePres_eq_edgePresT decoPairs_eq decoIndex_check decoTree_check]
  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)

/-- A derivation over `decoEdge`. -/
def decoDeriv : Derivation :=
  ⟨[
    [
      [0, 4, 3], [0, 12, 11], [0, 18, 17], [0, 30, 29], [0, 42, 41], [2, 24, 17], [2, 36, 29],
      [2, 48, 41], [4, 24, 19], [4, 36, 31], [4, 48, 43], [6, 24, 21], [6, 36, 33], [6, 48, 45],
      [8, 24, 23], [8, 36, 35]],
    [
      [8, 48, 47], [10, 26, 17], [10, 38, 29], [10, 50, 41], [12, 26, 19], [12, 38, 31],
      [12, 50, 43], [14, 26, 21], [14, 38, 33], [14, 50, 45], [16, 52, 41], [18, 52, 43],
      [20, 52, 45], [22, 52, 47], [24, 52, 49], [26, 52, 51]],
    [
      [0], [6], [8], [2], [10], [16], [28], [40], [4, 3], [12, 11], [18, 17], [30, 29], [42, 41],
      [24, 21], [36, 33], [48, 45]],
    [
      [24, 23], [36, 35], [48, 47], [4], [24, 17], [36, 29], [48, 41], [12], [26, 17], [38, 29],
      [50, 41], [18], [24], [26], [52, 41], [21]],
    [
      [23], [20], [14, 26], [22], [14], [30], [36], [38], [33], [35], [32], [34], [42], [48], [50],
      [52]],
    [
      [45], [47], [44], [46]]],
  [
    [⟨[], 32, true⟩, ⟨[], 0, false⟩], [⟨[], 32, true⟩, ⟨[], 1, false⟩],
    [⟨[], 32, true⟩, ⟨[], 2, false⟩], [⟨[], 32, true⟩, ⟨[], 3, false⟩],
    [⟨[], 32, true⟩, ⟨[], 4, false⟩], [⟨[], 33, true⟩, ⟨[], 11, false⟩],
    [⟨[], 33, true⟩, ⟨[], 12, false⟩], [⟨[], 33, true⟩, ⟨[], 13, false⟩],
    [⟨[], 34, true⟩, ⟨[], 14, false⟩], [⟨[], 34, true⟩, ⟨[], 15, false⟩],
    [⟨[], 34, true⟩, ⟨[], 16, false⟩], [⟨[4, 3], 35, false⟩, ⟨[], 40, false⟩],
    [⟨[], 35, true⟩, ⟨[], 5, false⟩], [⟨[], 35, true⟩, ⟨[], 6, false⟩],
    [⟨[], 35, true⟩, ⟨[], 7, false⟩], [⟨[12, 11], 36, false⟩, ⟨[], 41, false⟩],
    [⟨[], 36, true⟩, ⟨[], 17, false⟩], [⟨[], 36, true⟩, ⟨[], 18, false⟩],
    [⟨[], 36, true⟩, ⟨[], 19, false⟩], [⟨[18, 17], 37, false⟩, ⟨[], 42, false⟩],
    [⟨[24, 17], 37, false⟩, ⟨[], 52, false⟩], [⟨[26, 17], 37, false⟩, ⟨[], 56, false⟩],
    [⟨[], 37, true⟩, ⟨[], 26, false⟩], [⟨[], 60, true⟩, ⟨[], 45, false⟩],
    [⟨[], 60, true⟩, ⟨[], 48, false⟩], [⟨[], 63, true⟩],
    [⟨[14, 26, 21], 65, false⟩, ⟨[], 23, false⟩], [⟨[], 64, true⟩],
    [⟨[14], 61, true⟩, ⟨[], 66, false⟩], [⟨[30, 29], 38, false⟩, ⟨[], 43, false⟩],
    [⟨[36, 29], 38, false⟩, ⟨[], 53, false⟩], [⟨[38, 29], 38, false⟩, ⟨[], 57, false⟩],
    [⟨[], 70, true⟩, ⟨[], 46, false⟩], [⟨[], 70, true⟩, ⟨[], 49, false⟩], [⟨[], 72, true⟩],
    [⟨[], 73, true⟩], [⟨[42, 41], 39, false⟩, ⟨[], 44, false⟩],
    [⟨[48, 41], 39, false⟩, ⟨[], 54, false⟩], [⟨[50, 41], 39, false⟩, ⟨[], 58, false⟩],
    [⟨[52, 41], 39, false⟩, ⟨[], 62, false⟩], [⟨[], 77, true⟩, ⟨[], 47, false⟩],
    [⟨[], 77, true⟩, ⟨[], 50, false⟩], [⟨[], 80, true⟩], [⟨[], 81, true⟩]]⟩

theorem decoDeriv_check : decoDeriv.check decoEdge = true := by decide +kernel

theorem decoTargetDeriv_check : (Derivation.ofRels trivialPres).check trivialPres = true := by
  decide +kernel

/-- A Tietze isomorphism from `decoEdge` to `trivialPres`. -/
def decoTietze : Tietze :=
  ⟨[
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], []],
  [],
  [
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [],
  [
    [⟨[], 32, true⟩], [⟨[], 35, true⟩], [⟨[], 51, true⟩], [⟨[], 33, true⟩], [⟨[], 34, true⟩],
    [⟨[], 36, true⟩], [⟨[], 55, true⟩], [⟨[], 68, true⟩], [⟨[], 37, true⟩], [⟨[], 59, true⟩],
    [⟨[], 65, true⟩], [⟨[], 67, true⟩], [⟨[], 60, true⟩], [⟨[], 61, true⟩], [⟨[], 38, true⟩],
    [⟨[], 69, true⟩], [⟨[], 74, true⟩], [⟨[], 75, true⟩], [⟨[], 70, true⟩], [⟨[], 71, true⟩],
    [⟨[], 39, true⟩], [⟨[], 76, true⟩], [⟨[], 82, true⟩], [⟨[], 83, true⟩], [⟨[], 77, true⟩],
    [⟨[], 78, true⟩], [⟨[], 79, true⟩]],
  []⟩

theorem decoTietze_check :
    decoTietze.check decoEdge trivialPres decoDeriv (Derivation.ofRels trivialPres) = true := by
  decide +kernel

/-- The space of `decoCode` is path-connected. -/
theorem deco_pathConnectedSpace : PathConnectedSpace decoCode.Space :=
  pathConnectedSpace decoTree decoTree_check

/-- The fundamental group of `decoCode` is presented by `trivialPres`. -/
noncomputable def decoPi1 :
    FundamentalGroup decoCode.Space (decoTree.rootPoint decoTree_check) ≃* trivialPres.Group :=
  (fundamentalGroupMulEquiv decoTree decoTree_check).trans <|
    (Pres.congrMulEquiv decoEdge_eq).trans <|
      Tietze.mulEquiv decoDeriv_check decoTargetDeriv_check decoTietze_check

/-- The four fundamental-group coordinates of `decoCode`. -/
theorem deco_pi1Values : (⟨true, true, true, true⟩ : Pi1Values).Agrees decoCode.Space :=
  haveI := deco_pathConnectedSpace
  Pi1Values.agrees_of_mulEquiv decoPi1 _
    (iff_of_true (subsingleton_of_trivialCheck decoTargetDeriv_check (cl := []) (by
      decide +kernel)) rfl)
    (iff_of_true (comm_of_subsingleton (subsingleton_of_trivialCheck decoTargetDeriv_check (cl :=
      []) (by decide +kernel))) rfl)
    (iff_of_true (finite_of_subsingleton (subsingleton_of_trivialCheck decoTargetDeriv_check (cl :=
      []) (by decide +kernel))) rfl)
    (iff_of_true (torsionFree_of_subsingleton (subsingleton_of_trivialCheck decoTargetDeriv_check
      (cl := []) (by decide +kernel))) rfl)

/-- The automorphism search problem of `decoCode`. -/
def decoAut : Problem where
  n := 9
  downs := 1810430316201045973272065
  ups := 1210112192763317542184435
  edges := [(0, 1), (1, 4), (2, 4), (3, 4), (1, 5), (2, 5), (4, 6), (5, 6), (4, 7), (5, 7), (6, 8)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8]]
  fuel := 64

theorem decoAut_matches : decoAut.Matches decoCode = true := by decide +kernel

theorem decoAut_run : decoAut.run decoAut.degreeState [1, 0] = true := by decide +kernel

theorem rigidSpace : RigidSpace decoCode.Space :=
  Code.rigidSpace_of_orderRigid
    (Code.orderRigid_of_run decoAut_matches decoAut_run rfl (by decide +kernel))

/-- The fixed-point search problem of `decoCode`. -/
def decoFix : Problem where
  n := 9
  downs := 1810430316201045973272065
  ups := 1210112192763317542184435
  edges := [(0, 1), (1, 4), (2, 4), (3, 4), (1, 5), (2, 5), (4, 6), (5, 6), (4, 7), (5, 7), (6, 8)]
  strict := false
  accepted := []
  fuel := 64

theorem decoFix_matches : decoFix.Matches decoCode = true := by decide +kernel

theorem not_orderFixedPointProperty : ¬OrderFixedPointProperty decoCode.Space :=
  Code.not_orderFixedPointProperty_of_isFreeMap decoFix_matches (g := [2, 2, 0, 0, 5, 4, 7, 6, 7])
    (by decide +kernel)

theorem not_contractibleSpace : ¬ContractibleSpace decoCode.Space := fun _ ↦
  have : RationallyAcyclicSpace decoCode.Space := CWComplexes.contractible_rationallyAcyclic
  not_orderFixedPointProperty
    (fixedPointProperty_iff.1 (FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace _))

/-- TBE-OP-11139: a rigid, simply connected space that is not contractible. -/
theorem curated100Frontier11139 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11139 :=
  ⟨decoCode.Space, inferInstance, rigidSpace, deco_pi1Values.simplyConnected.2 rfl,
    not_contractibleSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11139

end
end _Consolidated_038

-- Source: TbeOp11142.lean
section _Consolidated_039

/-!
# A meagre CW-complex that is not countable dense homogeneous (TBE-OP-11142)

The wedge of two copies of `ℝ^∞` at a cut point (`TopologyByExample.RealDirectSumWedge.W`) is a
CW-complex that is meagre in itself and not countable dense homogeneous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11142

/-- TBE-OP-11142: the wedge of two copies of `ℝ^∞` is a CW-complex that is meagre in itself and
not countable dense homogeneous. -/
theorem curated100Frontier11142 : Curated100Frontier11142 :=
  ⟨RealDirectSumWedge.W, inferInstance, RealDirectSumWedge.cwComplexSpace,
    RealDirectSumWedge.notCountableDenseHomogeneousSpace,
    not_not.2 RealDirectSumWedge.isMeagreUniv⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11142

end
end _Consolidated_039

-- Source: TbeOp11144.lean
section _Consolidated_040

/-!
# Resolution of `TBE-OP-11144`

Every radial, sequentially discrete topological space is countable dense homogeneous
(`TopologyByExample.radial_sequentiallyDiscrete_countableDenseHomogeneous`), since every
countable dense subset must equal `Set.univ`. This refutes `TBE-OP-11144` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11144

/-- Resolution of `TBE-OP-11144`: no radial sequentially discrete space fails to be countable
dense homogeneous. -/
theorem not_curated100Frontier11144 : ¬ Curated100Frontier11144 := by
  rintro ⟨X, inst, hRad, hSD, hNotCDH⟩
  exact hNotCDH (@radial_sequentiallyDiscrete_countableDenseHomogeneous X inst hRad hSD)

end TopologyByExample.OpenProblems.Solutions.TbeOp11144

end
end _Consolidated_040

-- Source: TbeOp11145.lean
section _Consolidated_041

/-!
# Resolution of `TBE-OP-11145`

We construct a topological space on `X = ℕ ⊕ ℝ` from a fixed nonprincipal ultrafilter `p` on `ℕ`:
a set `U ⊆ ℕ ⊕ ℝ` is open iff either `U` misses `Sum.inr '' ℝ` (so every subset of `ℕ` is open)
or `Sum.inr ⁻¹' U` has countable complement in `ℝ` and `Sum.inl ⁻¹' U ∈ p`.
* **Sequentially discrete:** points of `ℕ` are isolated; any sequence converging to `Sum.inr r`
  can visit `Sum.inr '' (ℝ \ {r})` only finitely often (by the cocountable condition on `ℝ`) and
  can visit `Sum.inl '' ℕ` only finitely often (by nonprincipality and ultrafilter splitting).
* **Not countable dense homogeneous:** `D₁ = range Sum.inl` and `D₂ = insert (Sum.inr 0) D₁` are
  both countable dense subsets of `X`, yet every point of `D₁` is isolated while `Sum.inr 0` is not.
* **No countable dispersion set:** for any countable `D ⊆ X`, `Dᶜ ∩ range Sum.inr` is uncountable
  and hyperconnected (any two open sets meeting `range Sum.inr` meet `Dᶜ ∩ range Sum.inr`), hence
  a nontrivial connected subset of `Dᶜ`.

This resolves `TBE-OP-11145` affirmatively in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11145

private abbrev X : Type := ℕ ⊕ ℝ

/-- A fixed nonprincipal ultrafilter on `ℕ`. -/
private noncomputable def p : Ultrafilter ℕ := Ultrafilter.of cofinite

private theorem p_le_cofinite : (p : Filter ℕ) ≤ cofinite := Ultrafilter.of_le cofinite

private local instance instTopX : TopologicalSpace X where
  IsOpen U := Sum.inr ⁻¹' U = ∅ ∨ ((Sum.inr ⁻¹' U)ᶜ.Countable ∧ Sum.inl ⁻¹' U ∈ p)
  isOpen_univ := Or.inr ⟨by simp only [preimage_univ, compl_univ, countable_empty], univ_mem⟩
  isOpen_inter U V hU hV := by
    rcases hU with hU | ⟨hUc, hUp⟩
    · left; rw [preimage_inter, hU, empty_inter]
    · rcases hV with hV | ⟨hVc, hVp⟩
      · left; rw [preimage_inter, hV, inter_empty]
      · right
        refine ⟨?_, inter_mem hUp hVp⟩
        rw [preimage_inter, compl_inter]
        exact hUc.union hVc
  isOpen_sUnion S hS := by
    by_cases h : ∀ U ∈ S, Sum.inr ⁻¹' U = ∅
    · left
      ext r
      simp only [mem_preimage, mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro U hUS hr
      have : r ∈ Sum.inr ⁻¹' U := hr
      rw [h U hUS] at this
      exact this
    · push Not at h
      obtain ⟨U, hUS, hUne⟩ := h
      rcases hS U hUS with hU | ⟨hUc, hUp⟩
      · exact absurd hU hUne.ne_empty
      · right
        have hsub : U ⊆ ⋃₀ S := subset_sUnion_of_mem hUS
        refine ⟨hUc.mono (compl_subset_compl.2 (preimage_mono hsub)),
          mem_of_superset hUp (preimage_mono hsub)⟩

private theorem isOpen_singleton_inl (n : ℕ) : IsOpen ({Sum.inl n} : Set X) := by
  left
  ext r
  simp only [mem_preimage, mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]

private theorem isOpen_compl_inl_of_mem (A : Set ℕ) (hA : Aᶜ ∈ p) :
    IsOpen ((Sum.inl '' A)ᶜ : Set X) := by
  right
  refine ⟨?_, ?_⟩
  · have : (Sum.inr : ℝ → X) ⁻¹' ((Sum.inl : ℕ → X) '' A)ᶜ = univ := by ext r; simp only [
      preimage_compl, preimage_inr_image_inl, compl_empty, mem_univ]
    rw [this, compl_univ]
    exact countable_empty
  · have : (Sum.inl : ℕ → X) ⁻¹' ((Sum.inl : ℕ → X) '' A)ᶜ = Aᶜ := by ext n; simp only [
      preimage_compl, mem_compl_iff, mem_preimage, mem_image, Sum.inl.injEq, exists_eq_right]
    rw [this]
    exact hA

private theorem isOpen_compl_inr_of_countable (S : Set ℝ) (hS : S.Countable) :
    IsOpen ((Sum.inr '' S)ᶜ : Set X) := by
  right
  refine ⟨?_, ?_⟩
  · have : (Sum.inr : ℝ → X) ⁻¹' ((Sum.inr : ℝ → X) '' S)ᶜ = Sᶜ := by ext r; simp only [
      preimage_compl, mem_compl_iff, mem_preimage, mem_image, Sum.inr.injEq, exists_eq_right]
    rw [this, compl_compl]
    exact hS
  · have : (Sum.inl : ℕ → X) ⁻¹' ((Sum.inr : ℝ → X) '' S)ᶜ = univ := by ext n; simp only [
      preimage_compl, preimage_inl_image_inr, compl_empty, mem_univ]
    rw [this]
    exact univ_mem

private theorem sequentiallyDiscrete_X : SequentiallyDiscreteSpace X := by
  refine ⟨fun u x hu ↦ ?_⟩
  cases x with
  | inl n =>
    exact hu.eventually ((isOpen_singleton_inl n).mem_nhds rfl)
  | inr r =>
    -- First rule out visiting `Sum.inr '' (ℝ \ {r})` infinitely often.
    let S : Set ℝ := (Sum.inr ⁻¹' range u) \ {r}
    have hS_cnt : S.Countable :=
      ((countable_range u).preimage Sum.inr_injective).mono sdiff_subset
    have hU₁ : IsOpen ((Sum.inr '' S)ᶜ : Set X) := isOpen_compl_inr_of_countable S hS_cnt
    have hrU₁ : Sum.inr r ∈ ((Sum.inr '' S)ᶜ : Set X) := by
      simp only [mem_compl_iff, mem_image, Set.mem_sdiff, mem_preimage, mem_range,
          mem_singleton_iff, Sum.inr.injEq, exists_eq_right, not_true_eq_false, and_false,
          not_false_eq_true, S]
    have hev₁ : ∀ᶠ k in atTop, u k ∈ ((Sum.inr '' S)ᶜ : Set X) :=
      hu.eventually (hU₁.mem_nhds hrU₁)
    -- Next rule out visiting `Sum.inl '' ℕ` infinitely often.
    have hev₂ : ∀ᶠ k in atTop, u k ∉ range (Sum.inl : ℕ → X) := by
      by_contra hnot
      rw [Filter.not_eventually] at hnot
      -- First check whether some single `m : ℕ` is visited frequently.
      by_cases hsingle : ∃ m : ℕ, ∃ᶠ k in atTop, u k = Sum.inl m
      · obtain ⟨m, hm⟩ := hsingle
        have hopen : IsOpen ((Sum.inl '' {m})ᶜ : Set X) :=
          isOpen_compl_inl_of_mem {m} (p_le_cofinite (finite_singleton m).compl_mem_cofinite)
        have hevm : ∀ᶠ k in atTop, u k ∈ ((Sum.inl '' {m})ᶜ : Set X) :=
          hu.eventually (hopen.mem_nhds (by simp))
        obtain ⟨k, hk1, hk2⟩ := (hm.and_eventually hevm).exists
        exact hk2 ⟨m, rfl, hk1.symm⟩
      · push Not at hsingle
        have havoid : ∀ F : Finset ℕ, ∀ᶠ k in atTop, ∀ m ∈ F, u k ≠ Sum.inl m := fun F ↦
          (Filter.eventually_all_finset F).2 (fun m _ ↦ hsingle m)
        have hstep : ∀ (N : ℕ) (F : Finset ℕ),
            ∃ k ≥ N, ∃ m ∉ F, u k = Sum.inl m := fun N F ↦ by
          have hfreq : ∃ᶠ k in atTop,
              ¬u k ∉ range (Sum.inl : ℕ → X) ∧ (∀ m ∈ F, u k ≠ Sum.inl m) :=
            hnot.and_eventually (havoid F)
          obtain ⟨k, hkN, hmem, hne⟩ := (Filter.frequently_atTop.1 hfreq) N
          obtain ⟨m, hm⟩ := not_not.1 hmem
          refine ⟨k, hkN, m, fun hmF ↦ hne m hmF hm.symm, hm.symm⟩
        let build : ℕ → ℕ × ℕ × Finset ℕ :=
          Nat.rec
            (let h0 := hstep 0 ∅
             let k0 := Classical.choose h0
             let m0 := Classical.choose (Classical.choose_spec h0).2
             (k0, m0, {m0}))
            (fun _ prev ↦
              let hi := hstep (prev.1 + 1) prev.2.2
              let ki := Classical.choose hi
              let mi := Classical.choose (Classical.choose_spec hi).2
              (ki, mi, insert mi prev.2.2))
        have hbuild_u : ∀ i, u (build i).1 = Sum.inl (build i).2.1 := fun i ↦ by
          cases i with
          | zero => exact (Classical.choose_spec (Classical.choose_spec (hstep 0 ∅)).2).2
          | succ j =>
            exact (Classical.choose_spec
              (Classical.choose_spec (hstep ((build j).1 + 1) (build j).2.2)).2).2
        have hbuild_k_mono : ∀ i, (build i).1 < (build (i + 1)).1 := fun i ↦
          Nat.lt_of_succ_le (Classical.choose_spec (hstep ((build i).1 + 1) (build i).2.2)).1
        have hbuild_k_ge : ∀ i, i ≤ (build i).1 := fun i ↦ by
          induction i with
          | zero => exact Nat.zero_le _
          | succ j ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (hbuild_k_mono j))
        have hbuild_mem : ∀ i j, i ≤ j → (build i).2.1 ∈ (build j).2.2 := fun i j hij ↦ by
          induction j, hij using Nat.le_induction with
          | base =>
            cases i with
            | zero => exact Finset.mem_singleton_self _
            | succ k => exact Finset.mem_insert_self _ _
          | succ j _ ih => exact Finset.mem_insert_of_mem ih
        have hbuild_notMem : ∀ i, (build (i + 1)).2.1 ∉ (build i).2.2 := fun i ↦
          (Classical.choose_spec
            (Classical.choose_spec (hstep ((build i).1 + 1) (build i).2.2)).2).1
        have hbuild_m_inj : Function.Injective (fun i ↦ (build i).2.1) := by
          intro i j hij
          dsimp only at hij
          by_contra hne
          rcases lt_or_gt_of_ne hne with hlt | hgt
          · have h1 := hbuild_mem i (j - 1) (Nat.le_sub_one_of_lt hlt)
            have h2 := hbuild_notMem (j - 1)
            rw [Nat.sub_add_cancel (Nat.pos_of_ne_zero (by omega)), ← hij] at h2
            exact h2 h1
          · have h1 := hbuild_mem j (i - 1) (Nat.le_sub_one_of_lt hgt)
            have h2 := hbuild_notMem (i - 1)
            rw [Nat.sub_add_cancel (Nat.pos_of_ne_zero (by omega)), hij] at h2
            exact h2 h1
        let E : Set ℕ := range (fun i ↦ (build (2 * i)).2.1)
        let O : Set ℕ := range (fun i ↦ (build (2 * i + 1)).2.1)
        have hEO : Disjoint E O := by
          refine disjoint_left.2 ?_
          rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
          dsimp only at hj
          have := hbuild_m_inj (a₁ := 2 * j + 1) (a₂ := 2 * i) hj
          omega
        by_cases hE : E ∈ p
        · have hOc : Oᶜ ∈ p := mem_of_superset hE hEO.subset_compl_right
          have hevO : ∀ᶠ k in atTop, u k ∈ ((Sum.inl '' O)ᶜ : Set X) :=
            hu.eventually ((isOpen_compl_inl_of_mem O hOc).mem_nhds (by simp))
          obtain ⟨N, hN⟩ := eventually_atTop.1 hevO
          have hge : N ≤ (build (2 * N + 1)).1 := le_trans (by omega) (hbuild_k_ge (2 * N + 1))
          exact hN _ hge ⟨(build (2 * N + 1)).2.1, ⟨N, rfl⟩, (hbuild_u (2 * N + 1)).symm⟩
        · have hEc : Eᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.2 hE
          have hevE : ∀ᶠ k in atTop, u k ∈ ((Sum.inl '' E)ᶜ : Set X) :=
            hu.eventually ((isOpen_compl_inl_of_mem E hEc).mem_nhds (by simp))
          obtain ⟨N, hN⟩ := eventually_atTop.1 hevE
          have hge : N ≤ (build (2 * N)).1 := le_trans (by omega) (hbuild_k_ge (2 * N))
          exact hN _ hge ⟨(build (2 * N)).2.1, ⟨N, rfl⟩, (hbuild_u (2 * N)).symm⟩
    filter_upwards [hev₁, hev₂] with k hk1 hk2
    cases h : u k with
    | inl n => exact absurd ⟨n, h.symm⟩ hk2
    | inr y =>
      by_contra hne
      have hyr : y ≠ r := fun hy ↦ hne (congrArg Sum.inr hy)
      exact hk1 ⟨y, ⟨⟨k, h⟩, hyr⟩, h.symm⟩

private theorem not_countableDenseHomogeneous_X : ¬ CountableDenseHomogeneousSpace X := by
  intro hCDH
  let D₁ : Set X := range Sum.inl
  let D₂ : Set X := insert (Sum.inr 0) D₁
  have hD₁_cnt : D₁.Countable := countable_range _
  have hD₁_dense : Dense D₁ := by
    intro x
    rw [mem_closure_iff]
    intro U hU hxU
    rcases hU with hU | ⟨_, hUp⟩
    · cases x with
      | inl n => exact ⟨Sum.inl n, hxU, n, rfl⟩
      | inr r =>
        have : r ∈ Sum.inr ⁻¹' U := hxU
        rw [hU] at this
        exact False.elim this
    · obtain ⟨n, hn⟩ := p.nonempty_of_mem hUp
      exact ⟨Sum.inl n, hn, n, rfl⟩
  have hD₂_cnt : D₂.Countable := hD₁_cnt.insert _
  have hD₂_dense : Dense D₂ := hD₁_dense.mono (subset_insert _ _)
  obtain ⟨h, hh⟩ := hCDH.out D₁ D₂ hD₁_cnt hD₁_dense hD₂_cnt hD₂_dense
  have hp_mem : Sum.inr 0 ∈ h '' D₁ := hh.symm ▸ mem_insert _ _
  obtain ⟨q, ⟨n, rfl⟩, hqp⟩ := hp_mem
  have hp_iso : IsOpen ({Sum.inr 0} : Set X) := by
    have himg : h '' {Sum.inl n} = {Sum.inr 0} := by rw [image_singleton, hqp]
    rw [← himg]
    exact h.isOpenMap {Sum.inl n} (isOpen_singleton_inl n)
  obtain ⟨z, hz_eq, m, hm⟩ := (mem_closure_iff.1 (hD₁_dense (Sum.inr 0))) {Sum.inr 0} hp_iso rfl
  rw [mem_singleton_iff] at hz_eq
  exact Sum.inl_ne_inr (hm.trans hz_eq)

private theorem not_hasCountableDispersionSet_X : ¬ HasCountableDispersionSet X := by
  rintro ⟨D, hDcnt, hDtd⟩
  let A : Set ℝ := (Sum.inr ⁻¹' D)ᶜ
  have hAc_cnt : Aᶜ.Countable := by
    rw [compl_compl]
    exact hDcnt.preimage Sum.inr_injective
  let S : Set X := Sum.inr '' A
  have hS_sub : S ⊆ Dᶜ := by
    rintro _ ⟨r, hr, rfl⟩ hrD
    exact hr hrD
  have hS_preconn : IsPreconnected S := by
    intro U V hU hV hSUV ⟨_, ⟨r₁, hr₁, rfl⟩, hU₁⟩ ⟨_, ⟨r₂, hr₂, rfl⟩, hV₂⟩
    have hUc : (Sum.inr ⁻¹' U)ᶜ.Countable := by
      rcases hU with hU | ⟨hUc, _⟩
      · have : r₁ ∈ Sum.inr ⁻¹' U := hU₁; rw [hU] at this; exact False.elim this
      · exact hUc
    have hVc : (Sum.inr ⁻¹' V)ᶜ.Countable := by
      rcases hV with hV | ⟨hVc, _⟩
      · have : r₂ ∈ Sum.inr ⁻¹' V := hV₂; rw [hV] at this; exact False.elim this
      · exact hVc
    have hbad_cnt : (Aᶜ ∪ (Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ).Countable :=
      (hAc_cnt.union hUc).union hVc
    have hnot_univ : (Aᶜ ∪ (Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ) ≠ univ := fun h ↦
      Cardinal.not_countable_real (h ▸ hbad_cnt)
    obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ Aᶜ ∪ (Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ := by
      by_contra h
      push Not at h
      exact hnot_univ (eq_univ_of_forall h)
    simp only [mem_union, mem_compl_iff, not_or, not_not] at hr
    exact ⟨Sum.inr r, ⟨r, hr.1.1, rfl⟩, hr.1.2, hr.2⟩
  have hsub := hDtd S hS_sub hS_preconn
  have hA_not_sub : ¬ A.Subsingleton := by
    intro hAs
    have hR : (univ : Set ℝ).Countable := by
      rw [show (univ : Set ℝ) = A ∪ Aᶜ from (union_compl_self A).symm]
      exact hAs.countable.union hAc_cnt
    exact Cardinal.not_countable_real hR
  rw [Set.not_subsingleton_iff] at hA_not_sub
  obtain ⟨r₁, hr₁, r₂, hr₂, hne⟩ := hA_not_sub
  exact hne (Sum.inr_injective (hsub ⟨r₁, hr₁, rfl⟩ ⟨r₂, hr₂, rfl⟩))

/-- Resolution of `TBE-OP-11145`: `ℕ ⊕ ℝ` with the ultrafilter–cocountable topology is
sequentially discrete, not countable dense homogeneous, and has no countable dispersion set. -/
theorem curated100Frontier11145 : Curated100Frontier11145 :=
  ⟨X, instTopX, sequentiallyDiscrete_X, not_countableDenseHomogeneous_X,
    not_hasCountableDispersionSet_X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11145

end
end _Consolidated_041

-- Source: TbeOp11148.lean
section _Consolidated_042

/-!
# A locally arc connected space with the fixed-point property that is not a `d`-space (TBE-OP-11148)

The unit interval with the topology generated by the open rays `(a, 1]` and the set `[1/2, 1]`
(`TopologyByExample.UpperUnitIntervalHalf`) is locally arc connected and has the fixed-point
property, but is not a `d`-space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11148

/-- `TBE-OP-11148`: there is a locally arc connected space with the fixed-point property that is
not a `d`-space. -/
theorem curated100Frontier11148 : OpenProblems.FrontierMined.Curated100Frontier11148 :=
  ⟨UpperUnitIntervalHalf, inferInstance, UpperUnitIntervalHalf.fixedPointProperty,
    UpperUnitIntervalHalf.locallyInjectivelyPathConnectedSpace, UpperUnitIntervalHalf.not_dSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11148

end
end _Consolidated_042

-- Source: TbeOp11149.lean
section _Consolidated_043

/-!
# Resolution of `TBE-OP-11149`

Every homogeneous Noetherian topological space is extremally disconnected
(`TopologyByExample.homogeneous_noetherian_extremallyDisconnected`), refuting `TBE-OP-11149` in
ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11149

/-- Resolution of `TBE-OP-11149`: no homogeneous Noetherian space fails to be extremally
disconnected. -/
theorem not_curated100Frontier11149 : ¬ Curated100Frontier11149 := by
  rintro ⟨X, inst, hHom, hNoeth, hNotED⟩
  exact hNotED (@homogeneous_noetherian_extremallyDisconnected X inst hHom hNoeth)

end TopologyByExample.OpenProblems.Solutions.TbeOp11149

end
end _Consolidated_043

-- Source: TbeOp11150.lean
section _Consolidated_044

/-!
# TBE-OP-11150

TBE-OP-11150: there is a homogeneous Urysohn space that is not functionally Hausdorff. The proof
uses `TopologyByExample.Spaces.FiniteModificationPower`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Function Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11150

open TopologyByExample.FiniteModificationPower

/-- TBE-OP-11150: there is a homogeneous Urysohn space that is not functionally Hausdorff. -/
theorem curated100Frontier11150 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11150 :=
  ⟨FinMod TychonoffCorkscrew.Space, inferInstance, homogeneousSpace, inferInstance,
    not_functionallyHausdorffSpace (a := .neg) (b := .pos) (fun h ↦ by cases h)
      fun _ hf ↦ TychonoffCorkscrew.ideal_values_eq hf⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11150

end
end _Consolidated_044

-- Source: TbeOp11151.lean
section _Consolidated_045

/-!
# TBE-OP-11151

A hereditarily paracompact scattered space with no countable
dispersion set.

The witness and lemmas are in `TopologyByExample.SierpinskiSum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.SierpinskiSum

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11151

/-- Resolution of `TBE-OP-11151`: a hereditarily paracompact scattered space with no countable
dispersion set. -/
theorem curated100Frontier11151 : Curated100Frontier11151 :=
  ⟨SP, inferInstance, inferInstance, inferInstance, not_hasCountableDispersionSet⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11151

end
end _Consolidated_045

-- Source: TbeOpBatch51.lean
section _Consolidated_046

/-!
# Batch 51: Sequential compactness of P/radial spaces, UltrafilterSpace, and CWStar × I

This module resolves 9 frontier-mined open problems in ZFC:

1. **4 disproofs via `CountablyCompactSeqCompact.lean`** (zero separation axioms):
   - `TBE-OP-10735` (compact, P-space, not sequentially compact)
   - `TBE-OP-10736` (compact, radial, not sequentially compact)
   - `TBE-OP-10978` (countably compact, P-space, not sequentially compact)
   - `TBE-OP-10980` (countably compact, radial, not sequentially compact)

2. **3 proofs via `UltrafilterSpace`** (non-principal ultrafilter topology):
   - `TBE-OP-10940` (biconnected, not cardinality ≤ 2^𝔠, not sober)
   - `TBE-OP-10942` (biconnected, not sober, not weight ≤ 𝔠)
   - `TBE-OP-11096` (biconnected, cardinality = 𝔠, not sober)

3. **2 proofs via `CWStar ℕ × CWStar (Fin 1)`** (countable CW-star × closed interval):
   - `TBE-OP-10823` (Baire, CW-complex, not Fréchet–Urysohn)
   - `TBE-OP-10841` (CW-complex, hereditarily separable, not Fréchet–Urysohn)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval Cardinal
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.Batch51

/-! ### Part 1: Disproofs via `CountablyCompactSeqCompact` -/

/-- Disproof of TBE-OP-10735: every compact P-space is sequentially compact. -/
theorem tbe_op_10735 : ¬Curated100Frontier10735 := by
  rintro ⟨X, _, _, _, hnot⟩
  exact hnot seqCompactSpace_of_countablyCompactSpace_of_pSpace

/-- Disproof of TBE-OP-10736: every compact radial space is sequentially compact. -/
theorem tbe_op_10736 : ¬Curated100Frontier10736 := by
  rintro ⟨X, _, _, _, hnot⟩
  exact hnot seqCompactSpace_of_countablyCompactSpace_of_radialSpace

/-- Disproof of TBE-OP-10978: every countably compact P-space is sequentially compact. -/
theorem tbe_op_10978 : ¬Curated100Frontier10978 := by
  rintro ⟨X, _, _, _, hnot⟩
  exact hnot seqCompactSpace_of_countablyCompactSpace_of_pSpace

/-- Disproof of TBE-OP-10980: every countably compact radial space is sequentially compact. -/
theorem tbe_op_10980 : ¬Curated100Frontier10980 := by
  rintro ⟨X, _, _, _, hnot⟩
  exact hnot seqCompactSpace_of_countablyCompactSpace_of_radialSpace

/-! ### Part 2: Proofs via `UltrafilterSpace` -/

private abbrev BigSet : Type := Set (Set ℝ)

private lemma not_card_bigSet_le : ¬(#BigSet ≤ 2 ^ Cardinal.continuum) := by
  have h1 : #BigSet = (2 : Cardinal) ^ ((2 : Cardinal) ^ Cardinal.continuum) := by
    simp only [BigSet, Cardinal.mk_set, Cardinal.mk_real]
  rw [h1, not_le]
  exact Cardinal.cantor (2 ^ Cardinal.continuum)

private instance : Infinite BigSet := by
  rw [Cardinal.infinite_iff]
  have h1 : Cardinal.aleph0 ≤ 2 ^ Cardinal.continuum :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor Cardinal.continuum).le
  have h2 : 2 ^ Cardinal.continuum < #BigSet := not_le.mp not_card_bigSet_le
  exact h1.trans h2.le

/-- Resolution of TBE-OP-10940: `UltrafilterSpace BigSet 𝒰` is biconnected, has cardinality
strictly exceeding `2 ^ 𝔠`, and is not sober. -/
theorem tbe_op_10940 : Curated100Frontier10940 := by
  obtain ⟨𝒰, hfree⟩ := UltrafilterSpace.exists_free_ultrafilter BigSet
  refine ⟨UltrafilterSpace BigSet 𝒰, inferInstance,
    UltrafilterSpace.biconnectedSpace, ?_,
    UltrafilterSpace.not_soberSpace hfree⟩
  rw [Cardinal.mk_congr UltrafilterSpace.equiv]
  exact not_card_bigSet_le

/-- Resolution of TBE-OP-10942: `UltrafilterSpace BigSet 𝒰` is biconnected, not sober, and does
not have weight at most `𝔠`. -/
theorem tbe_op_10942 : Curated100Frontier10942 := by
  obtain ⟨𝒰, hfree⟩ := UltrafilterSpace.exists_free_ultrafilter BigSet
  exact ⟨UltrafilterSpace BigSet 𝒰, inferInstance,
    UltrafilterSpace.biconnectedSpace,
    UltrafilterSpace.not_soberSpace hfree,
    UltrafilterSpace.not_weightAtMostContinuum hfree not_card_bigSet_le⟩

/-- Resolution of TBE-OP-11096: `UltrafilterSpace ℝ 𝒰` is biconnected, has cardinality `𝔠`,
and is not sober. -/
theorem tbe_op_11096 : Curated100Frontier11096 := by
  obtain ⟨𝒰, hfree⟩ := UltrafilterSpace.exists_free_ultrafilter ℝ
  refine ⟨UltrafilterSpace ℝ 𝒰, inferInstance,
    UltrafilterSpace.biconnectedSpace, ?_,
    UltrafilterSpace.not_soberSpace hfree⟩
  rw [Cardinal.mk_congr UltrafilterSpace.equiv, Cardinal.mk_real]

/-! ### Part 3: Proofs via `CWStar ℕ × CWStar (Fin 1)` -/

private abbrev CWStarProdI : Type := CWStar ℕ × CWStar (Fin 1)

private lemma compactSpace_cwStar_fin1 : CompactSpace (CWStar (Fin 1)) := by
  have hsurj : Function.Surjective (CWStar.spoke (0 : Fin 1)) := by
    intro x
    cases x with
    | center => exact ⟨0, CWStar.spoke_zero 0⟩
    | pt i r =>
      have hi : i = 0 := Subsingleton.elim i 0
      subst hi
      refine ⟨⟨r.val, r.property.1.le, r.property.2⟩, ?_⟩
      exact CWStar.spoke_of_pos 0 r.property.1
  rw [← isCompact_univ_iff, ← hsurj.range_eq, ← Set.image_univ]
  exact isCompact_univ.image (CWStar.continuous_spoke 0)

private lemma cwComplexSpace_cwStarProdI : CWComplexSpace CWStarProdI := by
  have : CompactSpace (CWStar (Fin 1)) := compactSpace_cwStar_fin1
  have : LocallyCompactSpace (CWStar (Fin 1)) := inferInstance
  have : CWComplexSpace (CWStar ℕ) := CWStar.cwComplexSpace
  have : CWComplexSpace (CWStar (Fin 1)) := CWStar.cwComplexSpace
  exact CWComplexes.prod_cwComplex_of_locallyCompact_right

private lemma hereditarilySeparableSpace_cwStarProdI : HereditarilySeparableSpace CWStarProdI := by
  refine ⟨fun S ↦ ?_⟩
  let piece (n : ℕ) : Set CWStarProdI :=
    Set.range (CWStar.spoke n) ×ˢ Set.univ
  have hpiece_eq : ⋃ n : ℕ, piece n = Set.univ := by
    ext ⟨x, y⟩
    simp only [mem_iUnion, mem_univ, iff_true, piece, mem_prod, and_true]
    cases x with
    | center => exact ⟨0, 0, CWStar.spoke_zero 0⟩
    | pt n r =>
      exact ⟨n, ⟨r.val, r.property.1.le, r.property.2⟩, CWStar.spoke_of_pos n r.property.1⟩
  have hpiece_sec : ∀ n : ℕ, SecondCountableTopology (piece n) := fun n ↦ by
    have : CompactSpace (CWStar (Fin 1)) := compactSpace_cwStar_fin1
    let g : I × I → piece n := fun p ↦
      ⟨(CWStar.spoke n p.1, CWStar.spoke 0 p.2), ⟨⟨p.1, rfl⟩, trivial⟩⟩
    have hg_cont : Continuous g :=
      Continuous.subtype_mk
        ((CWStar.continuous_spoke n).comp continuous_fst |>.prodMk
          ((CWStar.continuous_spoke 0).comp continuous_snd)) _
    have hg_bij : Function.Bijective g := by
      constructor
      · rintro ⟨a₁, b₁⟩ ⟨a₂, b₂⟩ h
        have hval : (CWStar.spoke n a₁, CWStar.spoke (0 : Fin 1) b₁) =
            (CWStar.spoke n a₂, CWStar.spoke (0 : Fin 1) b₂) := by
          simpa [g] using congrArg Subtype.val h
        exact Prod.ext (CWStar.spoke_injective n (Prod.mk.inj hval).1)
          (CWStar.spoke_injective (0 : Fin 1) (Prod.mk.inj hval).2)
      · rintro ⟨⟨x, y⟩, hx, -⟩
        obtain ⟨a, ha⟩ := hx
        have hy : ∃ b : I, CWStar.spoke 0 b = y := by
          cases y with
          | center => exact ⟨0, CWStar.spoke_zero 0⟩
          | pt i r =>
            have hi : i = 0 := Subsingleton.elim i 0
            subst hi
            exact ⟨⟨r.val, r.property.1.le, r.property.2⟩, CWStar.spoke_of_pos 0 r.property.1⟩
        obtain ⟨b, hb⟩ := hy
        exact ⟨(a, b), Subtype.ext (Prod.ext ha hb)⟩
    have he : I × I ≃ₜ piece n :=
      Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g hg_bij) hg_cont
    exact he.symm.isEmbedding.secondCountableTopology
  have hpick : ∀ n : ℕ, ∃ D : Set S,
      D.Countable ∧ (Subtype.val ⁻¹' piece n : Set S) ⊆ closure D := fun n ↦ by
    have := hpiece_sec n
    let emb : (Subtype.val ⁻¹' piece n : Set S) → piece n := fun x ↦ ⟨x.val.val, x.property⟩
    have hemb : IsEmbedding emb :=
      (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal).codRestrict (piece n) fun x ↦ x.property
    have : SecondCountableTopology (Subtype.val ⁻¹' piece n : Set S) := hemb.secondCountableTopology
    obtain ⟨D₀, hD₀c, hD₀d⟩ := exists_countable_dense (Subtype.val ⁻¹' piece n : Set S)
    refine ⟨Subtype.val '' D₀, hD₀c.image _, fun x hx ↦ ?_⟩
    exact image_closure_subset_closure_image continuous_subtypeVal ⟨⟨x, hx⟩, hD₀d ⟨x, hx⟩, rfl⟩
  choose D hDc hDcov using hpick
  refine ⟨⟨⋃ n, D n, countable_iUnion hDc, fun x ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hpiece_eq.symm ▸ mem_univ x.val)
  exact closure_mono (subset_iUnion D n) (hDcov n hn)

private lemma isOpen_openSpoke_homeo {ι : Type*} (i : ι) :
    IsOpenEmbedding (fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt i r) := by
  have hcont : Continuous (fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt i r) := by
    have heq : (fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt i r) =
        CWStar.spoke i ∘ fun r : Set.Ioc (0 : ℝ) 1 ↦ ⟨r.val, r.property.1.le, r.property.2⟩ := by
      ext r
      exact (CWStar.spoke_of_pos i (t := ⟨r.val, r.property.1.le, r.property.2⟩) r.property.1).symm
    rw [heq]
    exact (CWStar.continuous_spoke i).comp (Continuous.subtype_mk continuous_subtypeVal _)
  have hinj : Function.Injective (fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt i r) := by
    intro r₁ r₂ h; cases h; rfl
  refine .of_continuous_injective_isOpenMap hcont hinj fun U hUo ↦ ?_
  rw [CWStar.isOpen_iff]
  intro j
  by_cases hji : j = i
  · subst hji
    have hpre : CWStar.spoke j ⁻¹' ((fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt j r) '' U) =
        {t : I | ∃ h : 0 < t.val, (⟨t.val, h, t.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ U} := by
      ext t
      simp only [mem_preimage, mem_image, mem_ofPred_eq]
      constructor
      · rintro ⟨r, hrU, hreq⟩
        by_cases ht : 0 < t.val
        · rw [CWStar.spoke_of_pos j ht] at hreq
          have : r = ⟨t.val, ht, t.property.2⟩ := by cases hreq; rfl
          exact ⟨ht, this ▸ hrU⟩
        · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
          rw [ht0, CWStar.spoke_zero] at hreq
          cases hreq
      · rintro ⟨ht, htU⟩
        exact ⟨⟨t.val, ht, t.property.2⟩, htU, (CWStar.spoke_of_pos j ht).symm⟩
    rw [hpre]
    obtain ⟨W, hWo, hW⟩ := isOpen_induced_iff.mp hUo
    have heq : {t : I | ∃ h : 0 < t.val, (⟨t.val, h, t.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ U} =
        Subtype.val ⁻¹' (W ∩ Set.Ioi (0 : ℝ)) := by
      ext t
      simp only [mem_ofPred_eq, mem_preimage, mem_inter_iff, mem_Ioi]
      constructor
      · rintro ⟨ht, htU⟩
        have : (⟨t.val, ht, t.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ Subtype.val ⁻¹' W := by
          rw [hW]; exact htU
        exact ⟨this, ht⟩
      · rintro ⟨htW, ht⟩
        refine ⟨ht, ?_⟩
        have : (⟨t.val, ht, t.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ Subtype.val ⁻¹' W := htW
        rwa [hW] at this
    rw [heq]
    exact (hWo.inter isOpen_Ioi).preimage continuous_subtypeVal
  · have hpre : CWStar.spoke j ⁻¹' ((fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt i r) '' U) = ∅ := by
      ext t
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro r _ hreq
      by_cases ht : 0 < t.val
      · rw [CWStar.spoke_of_pos j ht] at hreq
        cases hreq
        exact hji rfl
      · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
        rw [ht0, CWStar.spoke_zero] at hreq
        cases hreq
    rw [hpre]
    exact isOpen_empty

private lemma baireSpace_cwStarProdI : BaireSpace CWStarProdI := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro G hGo ⟨⟨x₀, y₀⟩, hGmem⟩
  -- Find a nonempty open subset of `G` contained in some open 2-cell `openSpoke n ×ˢ openSpoke 0`.
  have hdense_cell : ∃ (n : ℕ) (r s : Set.Ioc (0 : ℝ) 1), (CWStar.pt n r, CWStar.pt 0 s) ∈ G := by
    obtain ⟨V₁, V₂, hV₁o, hV₂o, hxV₁, hyV₂, hVsub⟩ := isOpen_prod_iff.mp hGo x₀ y₀ hGmem
    have hx_pt : ∃ (n : ℕ) (r : Set.Ioc (0 : ℝ) 1), CWStar.pt n r ∈ V₁ := by
      cases x₀ with
      | pt n r => exact ⟨n, r, hxV₁⟩
      | center =>
        obtain ⟨δ, hδ, hsub⟩ := CWStar.exists_starNbhd_subset hV₁o hxV₁
        let r : Set.Ioc (0 : ℝ) 1 := ⟨min (1 / 2) (δ 0 / 2), lt_min (by norm_num) (half_pos (hδ 0)),
          (min_le_left _ _).trans (by norm_num)⟩
        refine ⟨0, r, hsub ?_⟩
        change (r : ℝ) < δ 0
        exact (min_le_right _ _).trans_lt (half_lt_self (hδ 0))
    have hy_pt : ∃ s : Set.Ioc (0 : ℝ) 1, CWStar.pt 0 s ∈ V₂ := by
      cases y₀ with
      | pt i s =>
        have hi : i = 0 := Subsingleton.elim i 0
        exact ⟨s, hi ▸ hyV₂⟩
      | center =>
        obtain ⟨δ, hδ, hsub⟩ := CWStar.exists_starNbhd_subset hV₂o hyV₂
        let s : Set.Ioc (0 : ℝ) 1 := ⟨min (1 / 2) (δ 0 / 2), lt_min (by norm_num) (half_pos (hδ 0)),
          (min_le_left _ _).trans (by norm_num)⟩
        refine ⟨s, hsub ?_⟩
        change (s : ℝ) < δ 0
        exact (min_le_right _ _).trans_lt (half_lt_self (hδ 0))
    obtain ⟨n, r, hr⟩ := hx_pt
    obtain ⟨s, hs⟩ := hy_pt
    exact ⟨n, r, s, hVsub (mk_mem_prod hr hs)⟩
  obtain ⟨n, r₀, s₀, hmem₀⟩ := hdense_cell
  let emb : Set.Ioc (0 : ℝ) 1 × Set.Ioc (0 : ℝ) 1 → CWStarProdI :=
    fun p ↦ (CWStar.pt n p.1, CWStar.pt 0 p.2)
  have hemb : IsOpenEmbedding emb :=
    (isOpen_openSpoke_homeo n).prodMap (isOpen_openSpoke_homeo (0 : Fin 1))
  have hloc : IsLocallyClosed (Set.Ioc (0 : ℝ) 1) := by
    rw [← Set.Ioi_inter_Iic]
    exact isOpen_Ioi.isLocallyClosed.inter isClosed_Iic.isLocallyClosed
  have : LocallyCompactSpace (Set.Ioc (0 : ℝ) 1) := hloc.locallyCompactSpace
  have : BaireSpace (Set.Ioc (0 : ℝ) 1 × Set.Ioc (0 : ℝ) 1) := inferInstance
  have hpre_dense : ∀ k : ℕ, Dense (emb ⁻¹' U k) := fun k ↦ by
    rw [dense_iff_inter_open]
    intro V hVo ⟨p, hp⟩
    obtain ⟨_, ⟨q, hqV, rfl⟩, hqU⟩ := dense_iff_inter_open.mp (hUd k) (emb '' V)
      (hemb.isOpenMap V hVo) ⟨emb p, p, hp, rfl⟩
    exact ⟨q, hqV, hqU⟩
  have hinter_dense : Dense (⋂ k : ℕ, emb ⁻¹' U k) :=
    dense_iInter_of_isOpen (fun k ↦ (hUo k).preimage hemb.continuous) hpre_dense
  obtain ⟨p, hpG, hpU⟩ := dense_iff_inter_open.mp hinter_dense (emb ⁻¹' G)
    (hGo.preimage hemb.continuous) ⟨(r₀, s₀), hmem₀⟩
  refine ⟨emb p, hpG, mem_iInter.mpr fun k ↦ ?_⟩
  exact mem_iInter.mp hpU k

private lemma not_frechetUrysohnSpace_cwStarProdI : ¬FrechetUrysohnSpace CWStarProdI := by
  intro hfu
  let ptA (n k : ℕ) : CWStarProdI :=
    (CWStar.pt n ⟨1 / (k + 1 : ℝ), by positivity, by
      rw [div_le_one (by positivity)]; linarith⟩,
     CWStar.pt 0 ⟨1 / (n + 1 : ℝ), by positivity, by
      rw [div_le_one (by positivity)]; linarith⟩)
  let A : Set CWStarProdI := {z | ∃ n k : ℕ, z = ptA n k}
  have hcl : (CWStar.center, CWStar.center) ∈ closure A := by
    rw [mem_closure_iff]
    intro W hWo h0W
    obtain ⟨V₁, V₂, hV₁o, hV₂o, h0V₁, h0V₂, hVsub⟩ :=
      isOpen_prod_iff.mp hWo CWStar.center CWStar.center h0W
    obtain ⟨δ₁, hδ₁, hsub₁⟩ := CWStar.exists_starNbhd_subset hV₁o h0V₁
    obtain ⟨δ₂, hδ₂, hsub₂⟩ := CWStar.exists_starNbhd_subset hV₂o h0V₂
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hδ₂ 0)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (hδ₁ n)
    refine ⟨ptA n k, hVsub (mk_mem_prod (hsub₁ ?_) (hsub₂ ?_)), n, k, rfl⟩
    · exact hk
    · exact hn
  obtain ⟨u, huA, hutend⟩ := hfu.closure_subset_seqClosure A hcl
  choose n k hunk using huA
  -- For each `m`, `(u m).2 = pt 0 (1 / (n m + 1))` converges to `center`, so `n m → ∞`.
  have hn_tend : Tendsto n atTop atTop := by
    rw [tendsto_atTop_atTop]
    intro N
    let V : Set (CWStar (Fin 1)) := CWStar.starNbhd (fun _ ↦ 1 / (N + 1 : ℝ))
    have hVo : IsOpen V := CWStar.isOpen_starNbhd fun _ ↦ by positivity
    have h0V : CWStar.center ∈ V := trivial
    have hev : ∀ᶠ m in atTop, (u m).2 ∈ V :=
      (continuous_snd.tendsto _).comp hutend (hVo.mem_nhds h0V)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp hev
    refine ⟨M, fun m hm ↦ ?_⟩
    have hmem : (u m).2 ∈ V := hM m hm
    rw [hunk m] at hmem
    have hlt : (1 : ℝ) / ((n m : ℝ) + 1) < 1 / ((N : ℝ) + 1) := hmem
    have hlt' : (N : ℝ) + 1 < (n m : ℝ) + 1 := by
      have hpos1 : (0 : ℝ) < (n m : ℝ) + 1 := by positivity
      have hpos2 : (0 : ℝ) < (N : ℝ) + 1 := by positivity
      rwa [one_div_lt_one_div hpos1 hpos2] at hlt
    exact Nat.le_of_lt (Nat.cast_lt (α := ℝ).mp (by linarith))
  -- Therefore each spoke index `j : ℕ` is hit only finitely often, so we can avoid all `u m`.
  have hfin : ∀ j : ℕ, {m : ℕ | n m = j}.Finite := fun j ↦ by
    obtain ⟨M, hM⟩ := (tendsto_atTop_atTop.mp hn_tend) (j + 1)
    refine (Set.finite_lt_nat M).subset fun m hm ↦ ?_
    by_contra hge
    have h1 : j + 1 ≤ n m := hM m (not_lt.mp hge)
    have h2 : n m = j := hm
    omega
  let δ : ℕ → ℝ := fun j ↦
    1 / ((((hfin j).toFinset.sup (fun m ↦ k m) : ℕ) : ℝ) + 2)
  have hδpos : ∀ j : ℕ, 0 < δ j := fun j ↦ by positivity
  let U : Set CWStarProdI := CWStar.starNbhd δ ×ˢ Set.univ
  have hUo : IsOpen U := (CWStar.isOpen_starNbhd hδpos).prod isOpen_univ
  have h0U : (CWStar.center, CWStar.center) ∈ U := ⟨trivial, trivial⟩
  obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp (hutend (hUo.mem_nhds h0U))
  have hmem := (hM M le_rfl).1
  rw [hunk M] at hmem
  have hlt : (1 : ℝ) / ((k M : ℝ) + 1) < δ (n M) := hmem
  have hle_sup : k M ≤ (hfin (n M)).toFinset.sup (fun m ↦ k m) :=
    Finset.le_sup (f := fun m ↦ k m) ((hfin (n M)).mem_toFinset.mpr rfl)
  have hge_denom : (k M : ℝ) + 1 < ((((hfin (n M)).toFinset.sup (fun m ↦ k m) : ℕ) : ℝ)) + 2 := by
    have : (k M : ℝ) ≤ ((((hfin (n M)).toFinset.sup (fun m ↦ k m) : ℕ) : ℝ)) :=
      Nat.cast_le.mpr hle_sup
    linarith
  have hle_inv : δ (n M) ≤ 1 / ((k M : ℝ) + 1) := by
    dsimp only [δ]
    exact one_div_le_one_div_of_le (by positivity) hge_denom.le
  linarith

/-- Resolution of TBE-OP-10823: `CWStar ℕ × CWStar (Fin 1)` is a Baire CW-complex that is not
Fréchet–Urysohn. -/
theorem tbe_op_10823 : Curated100Frontier10823 :=
  ⟨CWStarProdI, inferInstance,
    baireSpace_cwStarProdI,
    cwComplexSpace_cwStarProdI,
    not_frechetUrysohnSpace_cwStarProdI⟩

/-- Resolution of TBE-OP-10841: `CWStar ℕ × CWStar (Fin 1)` is a hereditarily separable
CW-complex that is not Fréchet–Urysohn. -/
theorem tbe_op_10841 : Curated100Frontier10841 :=
  ⟨CWStarProdI, inferInstance,
    cwComplexSpace_cwStarProdI,
    hereditarilySeparableSpace_cwStarProdI,
    not_frechetUrysohnSpace_cwStarProdI⟩

end TopologyByExample.OpenProblems.Solutions.Batch51

end
end _Consolidated_046

-- Source: WeightedIntegerGroupExample.lean
section _Consolidated_047

/-!
# A totally disconnected group with a nonsingleton quasicomponent

In the group of integer vectors with real weights the coordinate maps
separate components, but a clopen set cannot separate the integer points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.WeightedIntegerGroupExample

open FrontierMined

/-- The weighted integer group is totally disconnected but not totally separated. -/
theorem op10912 : Curated100Frontier10912 :=
  (by
    exact ⟨WeightedIntegerGroup.Space, inferInstance, WeightedIntegerGroup.group,
      WeightedIntegerGroup.disconnected, fun _ ↦ WeightedIntegerGroup.not_connectedQuasicomponents
        ConnectedQuasicomponents.of_totallySeparated⟩)

end TopologyByExample.OpenProblems.Solutions.WeightedIntegerGroupExample

end
end _Consolidated_047

-- Source: TbeOp10886.lean
section _Consolidated_048

/-!
# A locally relatively compact, sequentially discrete, non-CDH space (TBE-OP-10886)

The Stone–Čech compactification `βℕ = Ultrafilter ℕ` is compact, hence locally relatively compact,
and extremally disconnected and Hausdorff, hence sequentially discrete. It is not countable dense
homogeneous: the principal ultrafilters form a countable dense set of isolated points, and adding
one free ultrafilter gives a countable dense set containing a non-isolated point, so no
autohomeomorphism carries the first set onto the second.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10886

/-- The ultrafilter extending the cofinite filter is not principal. -/
theorem of_cofinite_notMem_range_pure :
    Ultrafilter.of (cofinite : Filter ℕ) ∉ range (pure : ℕ → Ultrafilter ℕ) := by
  rintro ⟨n, hn⟩
  have h1 : ({n}ᶜ : Set ℕ) ∈ Ultrafilter.of (cofinite : Filter ℕ) :=
    Ultrafilter.of_le _ (mem_cofinite.mpr (by simp only [compl_compl, finite_singleton]))
  rw [← hn] at h1
  exact (Ultrafilter.mem_pure.mp h1) rfl

/-- `βℕ` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace (Ultrafilter ℕ) := by
  rintro ⟨h⟩
  set p := Ultrafilter.of (cofinite : Filter ℕ)
  have hd : Dense (range (pure : ℕ → Ultrafilter ℕ)) := denseRange_pure
  obtain ⟨f, hf⟩ := h (range pure) (insert p (range pure)) (countable_range _) hd
    ((countable_range _).insert p) (hd.mono (subset_insert _ _))
  have hpmem : p ∈ f '' range pure := hf ▸ mem_insert _ _
  obtain ⟨_, ⟨n, rfl⟩, hfn⟩ := hpmem
  have hopen : IsOpen ({p} : Set (Ultrafilter ℕ)) := by
    have := f.isOpenMap _ (KorovinOrbits.isOpen_singleton_pure n)
    rwa [image_singleton, hfn] at this
  obtain ⟨_, rfl, m, hm⟩ := hd.inter_open_nonempty _ hopen (singleton_nonempty p)
  exact of_cofinite_notMem_range_pure ⟨m, hm⟩

/-- `TBE-OP-10886` has a positive answer, witnessed by `βℕ`. -/
theorem curated100Frontier10886 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10886 := by
  have := StoneCechNaturals.extremallyDisconnected
  exact ⟨Ultrafilter ℕ, inferInstance, inferInstance,
    SequentiallyDiscreteSpace.of_extremallyDisconnected, not_countableDenseHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10886

end
end _Consolidated_048
