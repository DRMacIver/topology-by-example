/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Order.SuccPred.Nat
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Basic
public import Mathlib.SetTheory.Ordinal.Topology
public import Mathlib.Topology.Connected.PathConnected
import Mathlib.Topology.Instances.Discrete
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.General.Bundle16
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle04
import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle04
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle07`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CountableDeletionTransfer
section _Consolidated_001

/-!
# Rigidity and dispersion sets under countable deletion

Take a regular space `Y` in which every nonempty open set is uncountable, and refine its topology by
allowing countable sets to be deleted from open sets. In the refinement countable sets are closed,
so a convergent sequence is eventually constant. The closure of an open set of the refinement is
its closure in `Y`, and the interior in the refinement of a closed set of `Y` is its interior in
`Y`; hence the regular open sets of the two topologies coincide. A homeomorphism of the refinement
permutes those regular open sets, which form a base of the regular space `Y`, so it is a
homeomorphism of `Y`. A rigid `Y` therefore has a rigid refinement.

If moreover `Y` is completely regular and Hausdorff, every preconnected subset of `Y` with two
points has only uncountable nonempty relatively open sets, so it stays preconnected in the
refinement.
Hence the refinement has a countable dispersion set only if `Y` has one.

The refinement is `TopologyByExample.CountableDeletion`. The declarations are in the namespace
`TopologyByExample.CountableDeletionTransfer`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.CountableDeletionTransfer

open CountableDeletion

/-- In a completely regular `T₁` preconnected space with two distinct points, every nonempty open
set is uncountable. -/
theorem notCountableOfPreconnected {Z : Type*} [TopologicalSpace Z] [CompletelyRegularSpace Z]
    [T1Space Z] [PreconnectedSpace Z] {a b : Z} (hab : a ≠ b) {U : Set Z} (hU : IsOpen U)
    (hne : U.Nonempty) : ¬ U.Countable := by
  intro hc
  obtain ⟨z, hz⟩ := hne
  obtain ⟨w, hwz⟩ : ∃ w, w ≠ z := by
    by_cases h : a = z
    · exact ⟨b, fun h' ↦ hab (h.trans h'.symm)⟩
    · exact ⟨a, h⟩
  have hK : IsClosed (Uᶜ ∪ {w}) := hU.isClosed_compl.union isClosed_singleton
  have hzK : z ∉ Uᶜ ∪ {w} := fun h ↦ h.elim (fun h' ↦ h' hz) (fun h' ↦ hwz.symm h')
  obtain ⟨f, hf, hfz, hfK⟩ := CompletelyRegularSpace.completely_regular z _ hK hzK
  have hw1 : f w = 1 := hfK (Or.inr rfl)
  have hpre : IsPreconnected (range fun y ↦ (f y : ℝ)) :=
    isPreconnected_range (continuous_subtypeVal.comp hf)
  have hsub : Ioo (0 : ℝ) 1 ⊆ (fun y ↦ (f y : ℝ)) '' U := by
    intro t ht
    obtain ⟨y, hy⟩ := hpre.Icc_subset (a := 0) (b := 1) ⟨z, by simp [hfz]⟩ ⟨w, by simp [hw1]⟩
      (Ioo_subset_Icc_self ht)
    refine ⟨y, ?_, hy⟩
    by_contra hyU
    have hy1 : f y = 1 := hfK (Or.inl hyU)
    simp only [hy1, Set.Icc.coe_one] at hy
    exact ht.2.ne hy.symm
  have hle := Cardinal.le_aleph0_iff_set_countable.2 ((hc.image _).mono hsub)
  rw [Cardinal.mk_Ioo_real zero_lt_one] at hle
  exact absurd hle (not_le.2 Cardinal.aleph0_lt_continuum)

variable {Y : Type} [TopologicalSpace Y]

/-- A convergent sequence of the refinement is eventually equal to its limit. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace (CountableDeletion Y) := by
  refine ⟨fun u x hu ↦ ?_⟩
  have hS : IsClosed (range u \ {x}) := isClosedOfCountable ((countable_range u).mono sdiff_subset)
  have hev := hu.eventually (hS.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)
  filter_upwards [hev] with n hn
  by_contra hne
  exact hn ⟨mem_range_self n, hne⟩

/-- The closure in the refinement of a refined open set is its closure in `Y`. -/
theorem closureEq (hunc : ∀ U : Set Y, IsOpen U → U.Nonempty → ¬ U.Countable)
    {O : Set (CountableDeletion Y)} (hO : IsOpen O) :
    closure O = out ⁻¹' closure (mk ⁻¹' O) := by
  ext z
  constructor
  · intro hz
    exact closure_minimal (fun x hx ↦ show out x ∈ closure (mk ⁻¹' O) from subset_closure hx)
      (isClosed_closure.preimage continuousOut) hz
  · intro hz
    refine mem_closure_iff.2 fun o ho hzo ↦ ?_
    obtain ⟨V, hV, hzV, C, hC, hVo⟩ := isOpenIff.1 ho z hzo
    obtain ⟨y, hyV, hyO⟩ := mem_closure_iff.1 (show out z ∈ closure (mk ⁻¹' O) from hz) V hV hzV
    obtain ⟨W, hW, hyW, E, hE, hWO⟩ := isOpenIff.1 hO (mk y) hyO
    have hnc := hunc (V ∩ W) (hV.inter hW) ⟨y, hyV, hyW⟩
    obtain ⟨v, hvVW, hvCE⟩ : ∃ v ∈ V ∩ W, v ∉ C ∪ E := by
      by_contra h
      push Not at h
      exact hnc ((hC.union hE).mono h)
    exact ⟨mk v, hVo (mk v) hvVW.1 fun h ↦ hvCE (Or.inl h),
      hWO (mk v) hvVW.2 fun h ↦ hvCE (Or.inr h)⟩

/-- The interior in the refinement of a closed set of `Y` is its interior in `Y`. -/
theorem interiorEq (hunc : ∀ U : Set Y, IsOpen U → U.Nonempty → ¬ U.Countable)
    {F : Set Y} (hF : IsClosed F) :
    interior (out ⁻¹' F : Set (CountableDeletion Y)) = out ⁻¹' interior F := by
  ext z
  constructor
  · intro hz
    obtain ⟨t, htF, ht, hzt⟩ := mem_interior.1 hz
    obtain ⟨V, hV, hzV, C, hC, hVt⟩ := isOpenIff.1 ht z hzt
    have hVF : V ⊆ F := by
      intro v hv
      by_contra hvF
      have hnc := hunc (V ∩ Fᶜ) (hV.inter hF.isOpen_compl) ⟨v, hv, hvF⟩
      obtain ⟨w, hwVF, hwC⟩ : ∃ w ∈ V ∩ Fᶜ, w ∉ C := by
        by_contra h
        push Not at h
        exact hnc (hC.mono h)
      exact hwVF.2 (htF (hVt (mk w) hwVF.1 hwC))
    exact show out z ∈ interior F from mem_interior.2 ⟨V, hVF, hV, hzV⟩
  · intro hz
    exact interior_maximal (preimage_mono interior_subset) (isOpen_interior.preimage continuousOut)
      hz

/-- A refined regular open set is a regular open set of `Y`. -/
theorem regOpen (hunc : ∀ U : Set Y, IsOpen U → U.Nonempty → ¬ U.Countable)
    {O : Set (CountableDeletion Y)} (hO : IsOpen O) :
    interior (closure O) = out ⁻¹' interior (closure (mk ⁻¹' O)) := by
  rw [closureEq hunc hO, interiorEq hunc isClosed_closure]

/-- A homeomorphism of the refinement is continuous for the topology of `Y`. -/
theorem continuousOfHomeomorph [RegularSpace Y]
    (hunc : ∀ U : Set Y, IsOpen U → U.Nonempty → ¬ U.Countable)
    (h : CountableDeletion Y ≃ₜ CountableDeletion Y) : Continuous fun y : Y ↦ out (h (mk y)) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
  obtain ⟨F, ⟨hFn, hFc⟩, hFU⟩ := (closed_nhds_basis (out (h (mk x)))).mem_iff.1 (hU.mem_nhds hx)
  set R : Set Y := interior (closure (interior F))
  have hRU : R ⊆ U := interior_subset.trans ((closure_minimal interior_subset hFc).trans hFU)
  have hxR : out (h (mk x)) ∈ R :=
    interior_maximal subset_closure isOpen_interior (mem_interior_iff_mem_nhds.2 hFn)
  have hO : IsOpen (out ⁻¹' interior F : Set (CountableDeletion Y)) :=
    isOpen_interior.preimage continuousOut
  have key : h ⁻¹' interior (closure (out ⁻¹' interior F)) =
      interior (closure (h ⁻¹' (out ⁻¹' interior F))) := by
    rw [h.preimage_interior, h.preimage_closure]
  rw [regOpen hunc hO, regOpen hunc (hO.preimage h.continuous)] at key
  have e : (mk ⁻¹' (out ⁻¹' interior F) : Set Y) = interior F := rfl
  rw [e] at key
  set G : Set Y := interior (closure (mk ⁻¹' (h ⁻¹' (out ⁻¹' interior F))))
  refine ⟨G, fun y hy ↦ ?_, isOpen_interior, ?_⟩
  · have hy' : mk y ∈ out ⁻¹' G := hy
    rw [← key] at hy'
    exact hRU hy'
  · have hx' : mk x ∈ h ⁻¹' (out ⁻¹' R) := hxR
    rw [key] at hx'
    exact hx'

/-- The refinement of a rigid regular space whose nonempty open sets are uncountable is rigid. -/
theorem rigidSpace [RegularSpace Y] [RigidSpace Y]
    (hunc : ∀ U : Set Y, IsOpen U → U.Nonempty → ¬ U.Countable) :
    RigidSpace (CountableDeletion Y) := by
  refine ⟨fun h ↦ ?_⟩
  let g : Y ≃ₜ Y :=
    { toFun := fun y ↦ out (h (mk y))
      invFun := fun y ↦ out (h.symm (mk y))
      left_inv := fun y ↦ h.symm_apply_apply (mk y)
      right_inv := fun y ↦ h.apply_symm_apply (mk y)
      continuous_toFun := continuousOfHomeomorph hunc h
      continuous_invFun := continuousOfHomeomorph hunc h.symm }
  have hg := RigidSpace.out g
  ext x
  exact congrArg (fun f : Y ≃ₜ Y ↦ f x) hg

/-- A preconnected set of `Y` with two points stays preconnected in the refinement. -/
theorem isPreconnectedOut [CompletelyRegularSpace Y] [T1Space Y] {s : Set Y}
    (hs : IsPreconnected s) {a b : Y} (ha : a ∈ s) (hb : b ∈ s) (hab : a ≠ b) :
    IsPreconnected (range fun z : CountableDeletion s ↦ mk (out z).val) := by
  have : PreconnectedSpace s := isPreconnected_iff_preconnectedSpace.1 hs
  have hunc : ∀ U : Set s, IsOpen U → U.Nonempty → ¬ U.Countable := fun _ hU hne ↦
    notCountableOfPreconnected (a := ⟨a, ha⟩) (b := ⟨b, hb⟩) (fun h ↦ hab (congrArg Subtype.val h))
      hU hne
  have : PreconnectedSpace (CountableDeletion s) := CountableDeletion.preconnectedSpace hunc
  refine isPreconnected_range (continuous_def.2 fun O hO ↦ isOpenIff.2 fun z hz ↦ ?_)
  obtain ⟨V, hV, hzV, C, hC, hVO⟩ := isOpenIff.1 hO (mk (out z).val) hz
  exact ⟨Subtype.val ⁻¹' V, hV.preimage continuous_subtypeVal, hzV, Subtype.val ⁻¹' C,
    hC.preimage Subtype.val_injective, fun y hy hyC ↦ hVO (mk (out y).val) hy hyC⟩

/-- A countable dispersion set of the refinement is one of `Y`. -/
theorem hasCountableDispersionSetOfRefinement [CompletelyRegularSpace Y] [T1Space Y]
    (h : HasCountableDispersionSet (CountableDeletion Y)) : HasCountableDispersionSet Y := by
  obtain ⟨D, hDc, hDtd⟩ := h.exists_set
  refine ⟨mk ⁻¹' D, hDc.preimage fun _ _ h ↦ h, fun s hs hsc a ha b hb ↦ ?_⟩
  by_contra hab
  have hsub : (range fun z : CountableDeletion s ↦ mk (out z).val) ⊆ Dᶜ := by
    rintro _ ⟨z, rfl⟩
    exact hs (out z).property
  exact hab (hDtd _ hsub (isPreconnectedOut hsc ha hb hab) ⟨mk ⟨a, ha⟩, rfl⟩ ⟨mk ⟨b, hb⟩, rfl⟩)

end TopologyByExample.CountableDeletionTransfer

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DiamondScatteredConstruction
section _Consolidated_002

/-!
# Diamond construction of a scattered space mapping onto the unit interval

Under `Diamond`, we construct a locally compact, Hausdorff, zero-dimensional, first-countable,
scattered space `Point` together with a continuous surjection `proj : Point → unitInterval`.

Points are triples `(level, coordIdx, copy)` with `coordIdx ≤ level < ω₁` and `copy : ℕ`, with
`proj` sending `(level, coordIdx, copy)` to the `coordIdx`-th point of `[0, 1]` under a fixed
bijection `ω₁ ≃ [0, 1]` obtained from CH (a consequence of `Diamond`).

At each stage `α < ω₁`, the countable layer `layer α = {p | p.level = α}` is adjoined to
`below α = {p | p.level < α}` with pairwise disjoint compact clopen neighbourhood bases whose
tails simultaneously converge to every earlier diamond-guessed closure that is non-compact near
`proj p` in `below α`.

This file constructs the diamond data and specializes the scattered metric refinement to its
projection onto the unit interval.

This file was written by Gemini (Google's AI model) and adapted by Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace Function
open scoped Cardinal unitInterval

namespace TopologyByExample.Conj3ScatteredNormalZD

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

attribute [local instance] instOrderBotOmegaOne instSuccOrderOmegaOne

/-- Fixed combinatorial data derived from `Diamond`: an enumeration of `[0, 1]` by `ω₁` and a
stationary guessing sequence on `Point` indexed by levels. -/
structure DiamondData where
  /-- Bijection enumerating the unit interval by `ω₁`. -/
  coord : OmegaOne ≃ I
  /-- Guessed subset of `below α` at stage `α`. -/
  guess : OmegaOne → Set Point
  /-- Every guess lies strictly below its stage. -/
  guess_sub : ∀ α, guess α ⊆ below α
  /-- Every subset of `Point` is guessed on a stationary set of levels. -/
  stationary : ∀ S : Set Point, IsStationary {α | guess α = S ∩ below α}

/-- The projection `Point → [0, 1]` determined by `DiamondData`. -/
def DiamondData.proj (D : DiamondData) (p : Point) : I :=
  D.coord p.coordIdx

/-- `Diamond` supplies `DiamondData`. -/
theorem Diamond.exists_diamondData (h : Diamond) : Nonempty DiamondData := by
  obtain ⟨d⟩ := h
  have hmkO : Cardinal.mk OmegaOne = ℵ₁ := by
    simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
  have hmkI : Cardinal.mk I = ℵ₁ := by
    calc Cardinal.mk I = Cardinal.continuum.{0} := Cardinal.mk_Icc_real zero_lt_one
      _ = ℵ₁ := Diamond.continuum_hypothesis ⟨d⟩
  obtain ⟨coord⟩ := Cardinal.eq.1 (hmkO.trans hmkI.symm)
  obtain ⟨e⟩ := Cardinal.eq.1 (cardinal_point.trans hmkO.symm)
  have hcf : Order.cof OmegaOne ≠ ℵ₀ := cof_omegaOne_ne_aleph0
  have hf1 : ∀ b : OmegaOne, ∃ c : OmegaOne, e '' below b ⊆ Iio c := fun b ↦
    exists_bound_of_countable ((countable_below b).image e)
  have hf2 : ∀ b : OmegaOne, ∃ c : OmegaOne, e ⁻¹' Iio b ⊆ below c := fun b ↦
    exists_bound_below_of_countable ((Set.to_countable (Iio b)).preimage e.injective)
  choose f1 hf1 using hf1
  choose f2 hf2 using hf2
  let C1 : Set OmegaOne := {α | ∀ b < α, max (f1 b) (f2 b) < α}
  have hC1 : IsClub C1 := IsClub.diag hcf fun b ↦ isClub_Ioi (max (f1 b) (f2 b))
  let C : Set OmegaOne := C1 ∩ {α | IsSuccLimit α}
  have hC : IsClub C := hC1.inter hcf isClub_limitStages
  have hCeq : ∀ α ∈ C, e '' below α = Iio α := by
    intro α ⟨hα1, hαlim⟩
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩
      have hsucc : Order.succ p.level < α := hαlim.succ_lt hp
      have hp' : p ∈ below (Order.succ p.level) := Order.lt_succ p.level
      have hey : e p < f1 (Order.succ p.level) := hf1 _ (mem_image_of_mem e hp')
      exact hey.trans ((le_max_left _ _).trans_lt (hα1 _ hsucc))
    · intro hy
      have hsucc : Order.succ y < α := hαlim.succ_lt hy
      have hy' : y ∈ Iio (Order.succ y) := Order.lt_succ y
      have hep : (e.symm y).level < f2 (Order.succ y) :=
        hf2 _ (show e (e.symm y) ∈ Iio (Order.succ y) by simp)
      refine ⟨e.symm y, hep.trans ((le_max_right _ _).trans_lt (hα1 _ hsucc)), e.apply_symm_apply y⟩
  refine ⟨⟨coord, fun α ↦ e ⁻¹' d.guess α ∩ below α, fun _ ↦ inter_subset_right, fun S D hD ↦ ?_⟩⟩
  obtain ⟨α, hαg, hαD, hαC⟩ := d.stationary (e '' S) (hD.inter hcf hC)
  refine ⟨α, ?_, hαD⟩
  ext p
  simp only [mem_inter_iff, mem_preimage]
  constructor
  · rintro ⟨hp, hpα⟩
    rw [hαg] at hp
    exact ⟨e.injective.mem_set_image.1 hp.1, hpα⟩
  · rintro ⟨hpS, hpα⟩
    refine ⟨?_, hpα⟩
    rw [hαg]
    refine ⟨mem_image_of_mem e hpS, ?_⟩
    rw [← hCeq α hαC]
    exact mem_image_of_mem e hpα

/-- The diamond enumeration and guesses supply the two inputs to the metric refinement. -/
def DiamondData.stageData (D : DiamondData) : CHScattered.StageData I := ⟨D.proj, D.guess⟩

/-! ### Specialization of the neighbourhood recursion to the unit interval -/

/-- `F` is non-compact near `t` in `below α` (relative to `N`) if no finite union of basic
neighbourhoods `N w 0` (`w ∈ below α`) covers `F ∩ proj⁻¹(ball t (1 / (k + 1)))`. -/
abbrev NonCompactNear (D : DiamondData) := CHScattered.NonCompactNear D.stageData

/-- Validity of a neighbourhood family `N` on `below α`. -/
abbrev ValidBelow (D : DiamondData) := CHScattered.ValidBelow D.stageData

/-- Validity of a neighbourhood family `N` on `{p | p.level ≤ α}`. -/
abbrev ValidLe (D : DiamondData) := CHScattered.ValidLe D.stageData

theorem validBelow_of_forall_validLe {D : DiamondData} {N : Point → ℕ → Set Point} {α : OmegaOne}
    (h : ∀ β < α, ValidLe D N β) : ValidBelow D N α :=
  CHScattered.validBelow_of_forall_validLe (D := D.stageData) (N := N) (α := α) h

theorem validBelow_restrictBelow_iff {D : DiamondData} {N : Point → ℕ → Set Point}
    {α : OmegaOne} : ValidBelow D (restrictBelow α N) α ↔ ValidBelow D N α :=
  CHScattered.validBelow_restrictBelow_iff (D := D.stageData) (N := N) (α := α)

theorem exists_disjoint_exhaust_and_ball {D : DiamondData} {N : Point → ℕ → Set Point}
    {α : OmegaOne} (hα : α ≠ ⊥) (hv : ValidBelow D N α) (m j : ℕ) (t : I)
    {a : Point} (ha : a.level < α) (han : a ∉ exhaust N α hα m)
    (hdist : dist (D.proj a) t < 1 / (j + 1 : ℝ)) :
    ∃ k : ℕ, Disjoint (N a k) (exhaust N α hα m) ∧
      ∀ u ∈ N a k, dist (D.proj u) t < 1 / (j + 1 : ℝ) :=
  CHScattered.exists_disjoint_exhaust_and_ball (D := D.stageData) (N := N) (α := α) hα hv m j
    t (a := a) ha han hdist

/-- One step of the `ℕ`-recursion inside a single ordinal stage `α ≠ ⊥`. -/
abbrev stageStepData (D : DiamondData) := CHScattered.stageStepData D.stageData

/-- The `ℕ`-recursion at stage `α ≠ ⊥`, returning `(bound s, choice s)` at step `s`. -/
abbrev stageRec (D : DiamondData) := CHScattered.stageRec D.stageData

/-- The `j`-th chosen piece for the `i`-th point of `layer α` (`α ≠ ⊥`). -/
abbrev stageChoice (D : DiamondData) := CHScattered.stageChoice D.stageData

/-- The `j`-th piece set for the `i`-th point of `layer α` (`α ≠ ⊥`). -/
abbrev stagePiece (D : DiamondData) := CHScattered.stagePiece D.stageData

theorem stageRec_bound_ge (D : DiamondData) (N : Point → ℕ → Set Point) (α : OmegaOne)
    (hα : α ≠ ⊥) (hv : ValidBelow D N α) (s : ℕ) :
    s ≤ (stageRec D N α hα hv s).1 :=
  CHScattered.stageRec_bound_ge D.stageData N α hα hv s

theorem stageRec_bound_strictMono (D : DiamondData) (N : Point → ℕ → Set Point) (α : OmegaOne)
    (hα : α ≠ ⊥) (hv : ValidBelow D N α) :
    StrictMono (fun s ↦ (stageRec D N α hα hv s).1) :=
  CHScattered.stageRec_bound_strictMono D.stageData N α hα hv

theorem stageStepData_spec (D : DiamondData) (N : Point → ℕ → Set Point) (α : OmegaOne)
    (hα : α ≠ ⊥) (hv : ValidBelow D N α) (s : ℕ) :
    let ij := Nat.unpair s
    let z : Point := (layerEquiv α ij.1).val
    let γ : OmegaOne := (enumLe α (Nat.unpair ij.2).1).val
    let F : Set Point := closureBelow N α (D.guess γ)
    let res := stageRec D N α hα hv (s + 1)
    let prevB := (stageRec D N α hα hv s).1
    (∀ a ka, res.2 = some (a, ka) →
      a ∈ F ∧ a.level < α ∧
      Disjoint (N a ka) (exhaust N α hα prevB) ∧
      N a ka ⊆ exhaust N α hα res.1 ∧
      ∀ u ∈ N a ka, dist (D.proj u) (D.proj z) < 1 / (ij.2 + 1 : ℝ)) ∧
    (NonCompactNear D N α F (D.proj z) → ∃ a ka, res.2 = some (a, ka)) :=
  CHScattered.stageStepData_spec D.stageData N α hα hv s

/-- The stage-`α` neighbourhood definition for `p ∈ layer α`, normalized to depend only on `N` on
`below α`. -/
abbrev stageNhd (D : DiamondData) := CHScattered.stageNhd D.stageData

/-- The well-founded recursion defining the basic neighbourhoods at each level `α`. -/
abbrev layerNhd (D : DiamondData) := CHScattered.layerNhd D.stageData

/-- The global basic neighbourhood `N D p k` of a point `p : Point` at radius index `k : ℕ`. -/
abbrev N (D : DiamondData) := CHScattered.N D.stageData

theorem N_eq_stageNhd (D : DiamondData) (p : Point) (k : ℕ) :
    N D p k = stageNhd D (N D) p.level p k :=
  CHScattered.N_eq_stageNhd D.stageData p k

theorem stagePiece_disjoint {D : DiamondData} {N_lt : Point → ℕ → Set Point} {α : OmegaOne}
    {hα : α ≠ ⊥} {hv : ValidBelow D N_lt α} {i₁ j₁ i₂ j₂ : ℕ}
    (hne : (i₁, j₁) ≠ (i₂, j₂)) :
    Disjoint (stagePiece D N_lt α hα hv i₁ j₁) (stagePiece D N_lt α hα hv i₂ j₂) :=
  CHScattered.stagePiece_disjoint (D := D.stageData) (N_lt := N_lt) (α := α) (hα := hα)
    (hv := hv) (i₁ := i₁) (j₁ := j₁) (i₂ := i₂) (j₂ := j₂) hne

/-- All six neighbourhood invariants hold at every ordinal level `α`. -/
theorem validLe_all (D : DiamondData) (α : OmegaOne) : ValidLe D (N D) α :=
  CHScattered.validLe_all D.stageData α

theorem validBelow_all (D : DiamondData) (α : OmegaOne) : ValidBelow D (N D) α :=
  CHScattered.validBelow_all D.stageData α

theorem mem_N (D : DiamondData) (p : Point) (k : ℕ) : p ∈ N D p k :=
  CHScattered.mem_N D.stageData p k

theorem anti_N (D : DiamondData) (p : Point) {k k' : ℕ} (h : k ≤ k') :
    N D p k' ⊆ N D p k :=
  CHScattered.anti_N D.stageData p (k := k) (k' := k') h

theorem sub_below_N (D : DiamondData) (p : Point) (k : ℕ) :
    N D p k ⊆ below p.level ∪ {p} :=
  CHScattered.sub_below_N D.stageData p k

theorem proj_ball_N (D : DiamondData) (p : Point) (k : ℕ) {q : Point} (hq : q ∈ N D p k) :
    dist (D.proj q) (D.proj p) < 1 / (k + 1 : ℝ) :=
  CHScattered.proj_ball_N D.stageData p k (q := q) hq

theorem open_like_N (D : DiamondData) (p : Point) (k : ℕ) {q : Point} (hq : q ∈ N D p k) :
    ∃ m : ℕ, N D q m ⊆ N D p k :=
  CHScattered.open_like_N D.stageData p k (q := q) hq

theorem closed_like_N (D : DiamondData) (p : Point) (k : ℕ) {q : Point} (hq : q ∉ N D p k) :
    ∃ m : ℕ, Disjoint (N D q m) (N D p k) :=
  CHScattered.closed_like_N D.stageData p k (q := q) hq

/-- The diamond-constructed space on `Point` for fixed `DiamondData`. -/
abbrev SpaceOf (D : DiamondData) := CHScattered.SpaceOf D.stageData

/-- The `k`-th basic neighbourhood of `p` viewed as a subset of `SpaceOf D`. -/
abbrev nhdSet (D : DiamondData) := CHScattered.nhdSet D.stageData

/-- The continuous projection `SpaceOf D → [0, 1]`. -/
abbrev projOf (D : DiamondData) := CHScattered.projOf D.stageData

/-- The open initial segment `below α` viewed as a subset of `SpaceOf D`. -/
abbrev belowOf (D : DiamondData) := CHScattered.belowOf D.stageData

/-- The topology on `SpaceOf D`, generated by the neighbourhood bases `nhdSet D p k`. -/
instance instTopologicalSpaceSpaceOf (D : DiamondData) : TopologicalSpace (SpaceOf D) :=
  CHScattered.instTopologicalSpaceSpaceOf D.stageData

theorem isOpen_nhdSet (D : DiamondData) (p : SpaceOf D) (k : ℕ) :
    IsOpen (nhdSet D p k) :=
  CHScattered.isOpen_nhdSet D.stageData p k

theorem isClosed_nhdSet (D : DiamondData) (p : SpaceOf D) (k : ℕ) :
    IsClosed (nhdSet D p k) :=
  CHScattered.isClosed_nhdSet D.stageData p k

theorem isClopen_nhdSet (D : DiamondData) (p : SpaceOf D) (k : ℕ) :
    IsClopen (nhdSet D p k) :=
  CHScattered.isClopen_nhdSet D.stageData p k

theorem nhds_hasBasis_nhdSet (D : DiamondData) (p : SpaceOf D) :
    (𝓝 p).HasBasis (fun _ : ℕ ↦ True) (fun k ↦ nhdSet D p k) :=
  CHScattered.nhds_hasBasis_nhdSet D.stageData p

theorem isOpen_belowOf (D : DiamondData) (α : OmegaOne) :
    IsOpen (belowOf D α) :=
  CHScattered.isOpen_belowOf D.stageData α

theorem continuous_projOf (D : DiamondData) : Continuous (projOf D) :=
  CHScattered.continuous_projOf D.stageData

theorem isCompact_nhdSet (D : DiamondData) (p : SpaceOf D) (k : ℕ) :
    IsCompact (nhdSet D p k) :=
  CHScattered.isCompact_nhdSet D.stageData p k

/-- `SpaceOf D` is Hausdorff. -/
instance instT2SpaceSpaceOf (D : DiamondData) : T2Space (SpaceOf D) :=
  CHScattered.instT2SpaceSpaceOf D.stageData

/-- `SpaceOf D` is zero-dimensional. -/
instance instZeroDimensionalSpaceSpaceOf (D : DiamondData) : ZeroDimensionalSpace (SpaceOf D) :=
  CHScattered.instZeroDimensionalSpaceSpaceOf D.stageData

/-- `SpaceOf D` is scattered. -/
instance instScatteredSpaceSpaceOf (D : DiamondData) : ScatteredSpace (SpaceOf D) :=
  CHScattered.instScatteredSpaceSpaceOf D.stageData

/-- The key diamond-hitting lemma: at stage `α ≠ ⊥`, if `closureBelow (N D) α (D.guess γ)` is
non-compact near `D.proj p` for `p ∈ layer α` and `γ ≤ α`, then every basic neighbourhood
`N D p k` meets `closureBelow (N D) α (D.guess γ)`. -/
theorem hits_closureBelow (D : DiamondData) {α γ : OmegaOne} (hα : α ≠ ⊥) (hγα : γ ≤ α)
    {p : Point} (hp : p.level = α)
    (hnc : NonCompactNear D (N D) α (closureBelow (N D) α (D.guess γ)) (D.proj p))
    (k : ℕ) : (N D p k ∩ closureBelow (N D) α (D.guess γ)).Nonempty :=
  CHScattered.hits_closureBelow D.stageData (α := α) (γ := γ) hα hγα (p := p) hp hnc k

end TopologyByExample.Conj3ScatteredNormalZD

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DiamondScatteredProperties
section _Consolidated_003

/-!
# Global properties of the diamond scattered space over `[0, 1]`

For `D : DiamondData` and `SpaceOf D` constructed in `Conj3ScatteredNormalZDConstruction`, we prove:

* `isCompact_of_isClosed_of_countable`: every countable closed subset of `SpaceOf D` is compact.
* `exists_closed_tail`: for every closed `F ⊆ SpaceOf D`, there exist a closed `K ⊆ [0, 1]` and
  `α < ω₁` such that `F \ belowOf D α = projOf D ⁻¹' K \ belowOf D α`.
* `instNormalSpaceSpaceOf` and `instPerfectlyNormalSpaceSpaceOf`: `SpaceOf D` is perfectly normal.
* `not_clopen_sep_zero_one`: the disjoint closed fibres `projOf D ⁻¹' {0}` and `projOf D ⁻¹' {1}`
  cannot be separated by any clopen subset of `SpaceOf D`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace Function
open scoped Cardinal unitInterval

namespace TopologyByExample.Conj3ScatteredNormalZD

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- Bottom element on `OmegaOne` from its well-founded linear order. -/
local instance : OrderBot OmegaOne := WellFoundedLT.toOrderBot OmegaOne
/-- Successor order on `OmegaOne` from its well-founded linear order. -/
local instance : SuccOrder OmegaOne := SuccOrder.ofLinearWellFoundedLT OmegaOne

/-! ### Closure helpers -/

/-- View a subset of `Point` as a subset of `SpaceOf D`. -/
abbrev setOf (D : DiamondData) (A : Set Point) : Set (SpaceOf D) := A

theorem mem_closure_iff_nhdSet (D : DiamondData) {S : Set (SpaceOf D)} {p : SpaceOf D} :
    p ∈ closure S ↔ ∀ k : ℕ, (nhdSet D p k ∩ S).Nonempty := by
  rw [mem_closure_iff_nhds_basis (nhds_hasBasis_nhdSet D p)]
  simp only [true_imp_iff]
  exact forall_congr' fun k ↦
    ⟨fun ⟨y, hyS, hyN⟩ ↦ ⟨y, hyN, hyS⟩, fun ⟨y, hyN, hyS⟩ ↦ ⟨y, hyS, hyN⟩⟩

theorem closureBelow_eq_closure_inter_below (D : DiamondData) (α : OmegaOne) (A : Set Point) :
    setOf D (closureBelow (N D) α A) = closure (setOf D A) ∩ belowOf D α := by
  ext w
  change (w ∈ below α ∧ ∀ k : ℕ, (N D w k ∩ A).Nonempty) ↔
    w ∈ closure (setOf D A) ∧ w ∈ belowOf D α
  rw [mem_closure_iff_nhdSet]
  exact and_comm

theorem mem_closure_of_hits_closureBelow (D : DiamondData) {α : OmegaOne} {A : Set Point}
    {p : Point} (h : ∀ k : ℕ, (N D p k ∩ closureBelow (N D) α A).Nonempty) :
    (p : SpaceOf D) ∈ closure (setOf D A) := by
  let p' : SpaceOf D := p
  change p' ∈ closure (setOf D A)
  rw [mem_closure_iff_nhdSet]
  intro k
  obtain ⟨q, hqN, hqcl⟩ := h k
  obtain ⟨m, hm⟩ := open_like_N D p k hqN
  obtain ⟨a, haN, haA⟩ := hqcl.2 m
  exact ⟨a, hm haN, haA⟩

/-! ### Countable closed sets are compact -/

/-- Every countable closed subset of `SpaceOf D` is compact. -/
theorem isCompact_of_isClosed_of_countable (D : DiamondData) {E : Set (SpaceOf D)}
    (hEcl : IsClosed E) (hEc : E.Countable) : IsCompact E := by
  by_contra hnc
  have hex_t : ∃ t : I, ∀ ε > 0, ¬ IsCompact (E ∩ projOf D ⁻¹' Metric.closedBall t ε) := by
    by_contra hall
    push Not at hall
    choose ε hεpos hεcomp using hall
    have hcov : (univ : Set I) ⊆ ⋃ t : I, Metric.ball t (ε t) := fun t _ ↦
      mem_iUnion.2 ⟨t, Metric.mem_ball_self (hεpos t)⟩
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun t : I ↦ Metric.ball t (ε t))
      (fun _ ↦ Metric.isOpen_ball) hcov
    have hEsub : E ⊆ ⋃ t ∈ s, E ∩ projOf D ⁻¹' Metric.closedBall t (ε t) := by
      intro p hpE
      obtain ⟨t, hts, htball⟩ := mem_iUnion₂.1 (hs (mem_univ (projOf D p)))
      exact mem_iUnion₂.2 ⟨t, hts, hpE, Metric.ball_subset_closedBall htball⟩
    have hcompU : IsCompact (⋃ t ∈ s, E ∩ projOf D ⁻¹' Metric.closedBall t (ε t)) :=
      (Finset.finite_toSet s).isCompact_biUnion fun t _ ↦ hεcomp t
    exact hnc (hcompU.of_isClosed_subset hEcl hEsub)
  obtain ⟨t, ht⟩ := hex_t
  let ξ : OmegaOne := D.coord.symm t
  have hξt : D.coord ξ = t := D.coord.apply_symm_apply t
  obtain ⟨β, hβ⟩ := exists_bound_below_of_countable (S := E) hEc
  obtain ⟨γ, hγg, hγgt⟩ := D.stationary E (isClub_Ioi (max β ξ))
  change max β ξ < γ at hγgt
  have hβγ : β < γ := lt_of_le_of_lt (le_max_left β ξ) hγgt
  have hξγ : ξ < γ := lt_of_le_of_lt (le_max_right β ξ) hγgt
  have hγne : γ ≠ ⊥ := ne_of_gt (bot_le.trans_lt hγgt)
  have hE_sub_γ : (E : Set Point) ⊆ below γ := fun p hp ↦ (hβ hp).trans hβγ
  have hguess_eq : D.guess γ = E := hγg.trans (inter_eq_left.2 hE_sub_γ)
  have hcl_eq : closureBelow (N D) γ (D.guess γ) = E := by
    have h1 := closureBelow_eq_closure_inter_below D γ (D.guess γ)
    have h2 : setOf D (D.guess γ) = E := hguess_eq
    rw [h2, hEcl.closure_eq] at h1
    exact h1.trans (inter_eq_left.2 hE_sub_γ)
  have hncNear : NonCompactNear D (N D) γ (closureBelow (N D) γ (D.guess γ)) t := by
    rw [hcl_eq]
    intro s k _
    let ε : ℝ := 1 / (2 * (k + 1 : ℝ))
    have hεpos : 0 < ε := by positivity
    let E' : Set (SpaceOf D) := E ∩ projOf D ⁻¹' Metric.closedBall t ε
    have hE'cl : IsClosed E' :=
      hEcl.inter (Metric.isClosed_closedBall.preimage (continuous_projOf D))
    have hUcomp : IsCompact (⋃ w ∈ s, nhdSet D w 0) :=
      (Finset.finite_toSet s).isCompact_biUnion fun w _ ↦ isCompact_nhdSet D w 0
    have hnotSub : ¬ E' ⊆ ⋃ w ∈ s, nhdSet D w 0 := fun hsub ↦
      ht ε hεpos (hUcomp.of_isClosed_subset hE'cl hsub)
    obtain ⟨a, ⟨haE, haBall⟩, haNot⟩ := not_subset.1 hnotSub
    refine ⟨a, haE, haNot, ?_⟩
    have h1 : dist (D.proj a) t ≤ ε := haBall
    have h2 : ε < 1 / (k + 1 : ℝ) := by
      dsimp only [ε]
      rw [div_lt_div_iff₀ (by positivity) (by positivity)]
      linarith
    exact lt_of_le_of_lt h1 h2
  let p : Point := ⟨γ, ξ, 0, le_of_lt hξγ⟩
  have hp_proj : D.proj p = t := hξt
  have hp_hits : ∀ k : ℕ, (N D p k ∩ closureBelow (N D) γ (D.guess γ)).Nonempty := fun k ↦
    hits_closureBelow D hγne le_rfl rfl (hp_proj ▸ hncNear) k
  have hp_cl : (p : SpaceOf D) ∈ closure E := by
    have h := mem_closure_of_hits_closureBelow D hp_hits
    have h2 : setOf D (D.guess γ) = E := hguess_eq
    rwa [h2] at h
  rw [hEcl.closure_eq] at hp_cl
  exact lt_asymm hβγ (hβ hp_cl)

/-! ### Master closure property `(★)` -/

/-- Transfinite persistence of `NonCompactNear` from a guessed stage `γ` upward to all `α ≥ γ`. -/
private theorem persist_nonCompactNear (D : DiamondData) {K : Set I} {γ : OmegaOne}
    (hγne : γ ≠ ⊥)
    (hbase : ∀ t ∈ K, NonCompactNear D (N D) γ (closureBelow (N D) γ (D.guess γ)) t)
    (hdense : ∀ t ∈ K, ∀ ε > 0, ∃ ζ < γ, D.coord ζ ∈ K ∧ dist (D.coord ζ) t < ε) :
    ∀ α : OmegaOne, γ ≤ α →
      (∀ t ∈ K, NonCompactNear D (N D) α (closureBelow (N D) α (D.guess γ)) t) ∧
      (∀ p : Point, p.level = α → D.proj p ∈ K →
        (p : SpaceOf D) ∈ closure (setOf D (D.guess γ))) := by
  intro α
  refine wellFounded_lt.induction (C := fun α ↦ γ ≤ α →
    (∀ t ∈ K, NonCompactNear D (N D) α (closureBelow (N D) α (D.guess γ)) t) ∧
    (∀ p : Point, p.level = α → D.proj p ∈ K →
      (p : SpaceOf D) ∈ closure (setOf D (D.guess γ)))) α fun α ih hγα ↦ ?_
  have hαne : α ≠ ⊥ := ne_of_gt (lt_of_lt_of_le (bot_lt_iff_ne_bot.2 hγne) hγα)
  have hnc_all : ∀ t ∈ K, NonCompactNear D (N D) α (closureBelow (N D) α (D.guess γ)) t := by
    intro t htK s k hs
    rcases eq_or_lt_of_le hγα with rfl | hγlt
    · exact hbase t htK s k hs
    · obtain ⟨ζ, hζγ, hζK, hζDist⟩ := hdense t htK (1 / (k + 1 : ℝ)) (by positivity)
      by_cases hlim : IsSuccLimit α
      · obtain ⟨δ, hδγ, hδα, hδs⟩ : ∃ δ, γ ≤ δ ∧ δ < α ∧ ∀ w ∈ s, w.level < δ := by
          rcases s.eq_empty_or_nonempty with rfl | hsne
          · exact ⟨γ, le_rfl, hγlt, by simp⟩
          · let m := max γ (Order.succ (s.sup' hsne Point.level))
            have hmα : m < α :=
              max_lt hγlt (hlim.succ_lt ((Finset.sup'_lt_iff hsne).2 fun w hw ↦ hs w hw))
            exact ⟨m, le_max_left _ _, hmα, fun w hw ↦
              (Order.lt_succ_of_le (Finset.le_sup' Point.level hw)).trans_le (le_max_right _ _)⟩
        let a : Point := ⟨δ, ζ, 0, le_of_lt (hζγ.trans_le hδγ)⟩
        have ha_cl : (a : SpaceOf D) ∈ closure (setOf D (D.guess γ)) :=
          (ih δ hδα hδγ).2 a rfl hζK
        have ha_mem : a ∈ closureBelow (N D) α (D.guess γ) := by
          have heq := closureBelow_eq_closure_inter_below D α (D.guess γ)
          change (a : SpaceOf D) ∈ setOf D (closureBelow (N D) α (D.guess γ))
          rw [heq]
          exact ⟨ha_cl, hδα⟩
        have ha_not : a ∉ ⋃ w ∈ s, N D w 0 := by
          intro hmem
          obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
          have hle : a.level ≤ w.level := by
            rcases sub_below_N D w 0 haw with hlt | rfl
            · exact le_of_lt hlt
            · exact le_rfl
          exact not_lt.2 hle (hδs w hws)
        exact ⟨a, ha_mem, ha_not, hζDist⟩
      · have hnotmin : ¬ IsMin α := fun hmin ↦ hαne (le_antisymm (hmin bot_le) bot_le)
        have hex : ∃ β, CovBy β α := by
          by_contra hall
          push Not at hall
          exact hlim ⟨hnotmin, fun β hβα ↦ hall β hβα⟩
        obtain ⟨β, hβα⟩ := hex
        have hβlt : β < α := hβα.lt
        have hγβ : γ ≤ β := by
          by_contra h
          exact hβα.2 (not_le.1 h) hγlt
        let n : ℕ := s.sup Point.copy + 1
        let a : Point := ⟨β, ζ, n, le_of_lt (hζγ.trans_le hγβ)⟩
        have ha_cl : (a : SpaceOf D) ∈ closure (setOf D (D.guess γ)) :=
          (ih β hβlt hγβ).2 a rfl hζK
        have ha_mem : a ∈ closureBelow (N D) α (D.guess γ) := by
          have heq := closureBelow_eq_closure_inter_below D α (D.guess γ)
          change (a : SpaceOf D) ∈ setOf D (closureBelow (N D) α (D.guess γ))
          rw [heq]
          exact ⟨ha_cl, hβlt⟩
        have ha_not : a ∉ ⋃ w ∈ s, N D w 0 := by
          intro hmem
          obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
          have hwβ : w.level ≤ β := hβα.le_of_lt (hs w hws)
          rcases sub_below_N D w 0 haw with hlt | rfl
          · exact not_lt.2 hwβ hlt
          · have hle : a.copy ≤ s.sup Point.copy := Finset.le_sup (f := Point.copy) hws
            dsimp only [a, n] at hle
            omega
        exact ⟨a, ha_mem, ha_not, hζDist⟩
  refine ⟨hnc_all, fun p hp hpK ↦ ?_⟩
  exact mem_closure_of_hits_closureBelow D fun k ↦
    hits_closureBelow D hαne hγα hp (hnc_all (D.proj p) hpK) k

/-- For every closed set `F` of `SpaceOf D`, there exist a closed set `K ⊆ [0, 1]` and a countable
ordinal `α` such that `F` agrees with `projOf D ⁻¹' K` outside `belowOf D α`. -/
theorem exists_closed_tail (D : DiamondData) {F : Set (SpaceOf D)} (hF : IsClosed F) :
    ∃ (K : Set I) (α : OmegaOne), IsClosed K ∧
      F \ belowOf D α = projOf D ⁻¹' K \ belowOf D α := by
  classical
  let tailCl (α : OmegaOne) : Set I := closure (projOf D '' (F \ belowOf D α))
  let K : Set I := ⋂ α : OmegaOne, tailCl α
  have hKcl : IsClosed K := isClosed_iInter fun _ ↦ isClosed_closure
  have htail_anti : Antitone tailCl := fun α β hαβ ↦
    closure_mono (image_mono (sdiff_subset_sdiff_right fun _ hp ↦ lt_of_lt_of_le hp hαβ))
  rcases K.eq_empty_or_nonempty with hKemp | hKne
  · have hcov : (univ : Set I) ⊆ ⋃ α : OmegaOne, (tailCl α)ᶜ := by
      rw [← compl_iInter]
      change univ ⊆ Kᶜ
      rw [hKemp, compl_empty]
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun α ↦ (tailCl α)ᶜ)
      (fun _ ↦ isClosed_closure.isOpen_compl) hcov
    obtain ⟨α₀, hα₀⟩ : ∃ α₀ : OmegaOne, ∀ α ∈ s, α ≤ α₀ := by
      rcases s.eq_empty_or_nonempty with rfl | hsne
      · exact ⟨⊥, by simp⟩
      · exact ⟨s.sup' hsne id, fun α hα ↦ Finset.le_sup' id hα⟩
    refine ⟨∅, α₀, isClosed_empty, ?_⟩
    rw [preimage_empty, empty_sdiff]
    ext p
    simp only [Set.mem_sdiff, mem_empty_iff_false, iff_false]
    rintro ⟨hpF, hpNot⟩
    obtain ⟨α, hαs, hαnot⟩ := mem_iUnion₂.1 (hs (mem_univ (projOf D p)))
    exact hαnot (htail_anti (hα₀ α hαs) (subset_closure ⟨p, ⟨hpF, hpNot⟩, rfl⟩))
  · have hopen_eq : Kᶜ = ⋃ α : OmegaOne, (tailCl α)ᶜ := by
      change (⋂ α, tailCl α)ᶜ = _
      rw [compl_iInter]
    obtain ⟨T, hTc, hT⟩ := eq_open_union_countable (fun α : OmegaOne ↦ (tailCl α)ᶜ)
      (fun _ ↦ isClosed_closure.isOpen_compl)
    obtain ⟨α₁, hα₁⟩ := exists_bound_of_countable hTc
    have hK_eq_α₁ : tailCl α₁ = K := by
      refine subset_antisymm ?_ (iInter_subset tailCl α₁)
      intro t ht
      by_contra htK
      have htU : t ∈ ⋃ α ∈ T, (tailCl α)ᶜ := by
        rw [hT, ← hopen_eq]; exact htK
      obtain ⟨α, hαT, htnot⟩ := mem_iUnion₂.1 htU
      exact htnot (htail_anti (le_of_lt (hα₁ hαT)) ht)
    obtain ⟨DKsub, hDKc, hDKd⟩ := TopologicalSpace.exists_countable_dense K
    let DK : Set I := Subtype.val '' DKsub
    have hDK_sub : DK ⊆ K := by rintro _ ⟨x, _, rfl⟩; exact x.property
    have hDK_cnt : DK.Countable := hDKc.image Subtype.val
    have hDK_dense : ∀ t ∈ K, ∀ ε > 0, ∃ s ∈ DK, dist s t < ε := by
      intro t ht ε hε
      have hopen : IsOpen (Subtype.val ⁻¹' Metric.ball t ε : Set K) :=
        Metric.isOpen_ball.preimage continuous_subtypeVal
      have hne : (Subtype.val ⁻¹' Metric.ball t ε : Set K).Nonempty :=
        ⟨⟨t, ht⟩, Metric.mem_ball_self hε⟩
      obtain ⟨x, hxBall, hxDK⟩ := hDKd.inter_open_nonempty _ hopen hne
      exact ⟨x.val, mem_image_of_mem Subtype.val hxDK, hxBall⟩
    obtain ⟨α₂, hα₂⟩ := exists_bound_of_countable (hDK_cnt.image D.coord.symm)
    let B (qn : ℚ × ℕ) : Set Point :=
      {p : Point | p ∈ F ∧ dist (D.proj p : ℝ) (qn.1 : ℝ) < 1 / (qn.2 + 1 : ℝ)}
    have hB_unb : ∀ qn : ℚ × ℕ, (∃ t ∈ K, dist (t : ℝ) (qn.1 : ℝ) < 1 / (qn.2 + 1 : ℝ)) →
        ∀ α : OmegaOne, ∃ p ∈ B qn, α ≤ p.level := by
      intro qn ⟨t, htK, htDist⟩ α
      have htCl : t ∈ closure (projOf D '' (F \ belowOf D α)) := iInter_subset tailCl α htK
      let U : Set I := {u : I | dist (u : ℝ) (qn.1 : ℝ) < 1 / (qn.2 + 1 : ℝ)}
      have hUo : IsOpen U := by
        have : U = Subtype.val ⁻¹' Metric.ball (qn.1 : ℝ) (1 / (qn.2 + 1 : ℝ)) := rfl
        rw [this]
        exact Metric.isOpen_ball.preimage continuous_subtypeVal
      obtain ⟨_, hpU, p, ⟨hpF, hpNot⟩, rfl⟩ := mem_closure_iff.1 htCl U hUo htDist
      exact ⟨p, ⟨hpF, hpU⟩, not_lt.1 hpNot⟩
    let stepFn (α : OmegaOne) (qn : ℚ × ℕ) : OmegaOne :=
      if h : ∃ p ∈ B qn, α ≤ p.level then Order.succ (Classical.choose h).level else α
    have hbound : ∀ α : OmegaOne, ∃ β : OmegaOne, ∀ qn : ℚ × ℕ, stepFn α qn < β := fun α ↦ by
      obtain ⟨β, hβ⟩ := exists_bound_of_countable (Set.countable_range (stepFn α))
      exact ⟨β, fun qn ↦ hβ (mem_range_self qn)⟩
    choose g hg using hbound
    have hcf : Order.cof OmegaOne ≠ ℵ₀ := cof_omegaOne_ne_aleph0
    let C1 : Set OmegaOne := {β | ∀ α < β, g α < β}
    have hC1 : IsClub C1 := IsClub.diag hcf fun α ↦ isClub_Ioi (g α)
    let CF : Set OmegaOne := (C1 ∩ {β | IsSuccLimit β}) ∩ Ioi (max α₁ α₂)
    have hCF : IsClub CF := (hC1.inter hcf isClub_limitStages).inter hcf (isClub_Ioi (max α₁ α₂))
    obtain ⟨γ, hγg, ⟨⟨hγC1, hγlim⟩, hγgt⟩⟩ := D.stationary F hCF
    change max α₁ α₂ < γ at hγgt
    have hα₁γ : α₁ < γ := lt_of_le_of_lt (le_max_left α₁ α₂) hγgt
    have hα₂γ : α₂ < γ := lt_of_le_of_lt (le_max_right α₁ α₂) hγgt
    have hγne : γ ≠ ⊥ := ne_of_gt (bot_le.trans_lt hγgt)
    have hbase : ∀ t ∈ K, NonCompactNear D (N D) γ (closureBelow (N D) γ (D.guess γ)) t := by
      intro t htK s k hs
      obtain ⟨δ, hδγ, hδs⟩ : ∃ δ < γ, ∀ w ∈ s, w.level < δ := by
        rcases s.eq_empty_or_nonempty with rfl | hsne
        · exact ⟨⊥, hγlim.bot_lt, by simp⟩
        · let m := s.sup' hsne Point.level
          have hmγ : m < γ := (Finset.sup'_lt_iff hsne).2 fun w hw ↦ hs w hw
          exact ⟨Order.succ m, hγlim.succ_lt hmγ, fun w hw ↦
            Order.lt_succ_of_le (Finset.le_sup' Point.level hw)⟩
      let r : ℝ := 1 / (2 * (k + 1 : ℝ))
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show (0 : ℝ) < r by positivity)
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn
        (show (t : ℝ) - 1 / (n + 1 : ℝ) < (t : ℝ) by
          linarith [show (0 : ℝ) < 1 / (n + 1 : ℝ) by positivity])
      have htq : dist (t : ℝ) (q : ℝ) < 1 / (n + 1 : ℝ) := by
        rw [Real.dist_eq, abs_lt]
        constructor <;> linarith
      have hexB : ∃ p ∈ B (q, n), δ ≤ p.level := hB_unb (q, n) ⟨t, htK, htq⟩ δ
      let a : Point := Classical.choose hexB
      have haSpec := Classical.choose_spec hexB
      have ha_lt_γ : a.level < γ := by
        have h1 : a.level < stepFn δ (q, n) := by
          dsimp only [stepFn]
          rw [dite_eq_left_of_eq_true (eq_true hexB)]
          exact Order.lt_succ a.level
        exact h1.trans ((hg δ (q, n)).trans (hγC1 δ hδγ))
      have ha_mem : a ∈ closureBelow (N D) γ (D.guess γ) := by
        refine ⟨ha_lt_γ, fun m ↦ ⟨a, mem_N D a m, ?_⟩⟩
        rw [hγg]
        exact ⟨haSpec.1.1, ha_lt_γ⟩
      have ha_not : a ∉ ⋃ w ∈ s, N D w 0 := by
        intro hmem
        obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
        have hle : a.level ≤ w.level := by
          rcases sub_below_N D w 0 haw with hlt | rfl
          · exact le_of_lt hlt
          · exact le_rfl
        exact not_lt.2 haSpec.2 (lt_of_le_of_lt hle (hδs w hws))
      have ha_dist : dist (D.proj a) t < 1 / (k + 1 : ℝ) := by
        change dist (D.proj a : ℝ) (t : ℝ) < 1 / (k + 1 : ℝ)
        have htri := dist_triangle (D.proj a : ℝ) (q : ℝ) (t : ℝ)
        have hqsym : dist (q : ℝ) (t : ℝ) < 1 / (n + 1 : ℝ) := by rwa [dist_comm]
        have h2r : 2 * r = 1 / (k + 1 : ℝ) := by dsimp only [r]; field_simp
        linarith [haSpec.1.2]
      exact ⟨a, ha_mem, ha_not, ha_dist⟩
    have hdense : ∀ t ∈ K, ∀ ε > 0, ∃ ζ < γ, D.coord ζ ∈ K ∧ dist (D.coord ζ) t < ε := by
      intro t htK ε hε
      obtain ⟨u, huDK, huDist⟩ := hDK_dense t htK ε hε
      refine ⟨D.coord.symm u, (hα₂ (mem_image_of_mem D.coord.symm huDK)).trans hα₂γ, ?_, ?_⟩
      · simpa using hDK_sub huDK
      · simpa using huDist
    have hpersist := persist_nonCompactNear D hγne hbase hdense
    refine ⟨K, γ, hKcl, ?_⟩
    ext p
    simp only [Set.mem_sdiff, mem_preimage]
    refine and_congr_left fun hpNot ↦ ?_
    have hγp : γ ≤ Point.level p := not_lt.1 hpNot
    constructor
    · intro hpF
      rw [← hK_eq_α₁]
      exact subset_closure ⟨p, ⟨hpF, fun hlt ↦ hpNot (lt_trans hlt hα₁γ)⟩, rfl⟩
    · intro hpK
      have hp_cl : (p : SpaceOf D) ∈ closure (setOf D (D.guess γ)) :=
        (hpersist (Point.level p) hγp).2 p rfl hpK
      have hsub : setOf D (D.guess γ) ⊆ F := by
        change D.guess γ ⊆ F
        rw [hγg]
        exact inter_subset_left
      exact hF.closure_eq ▸ closure_mono hsub hp_cl

/-! ### Normality and perfect normality -/

/-- General countable open-cover separation lemma: if two sets are covered by countably many open
sets whose closures miss the other set, they can be separated by disjoint open sets. -/
private theorem exists_disjoint_open_of_countable_cover {X : Type*} [TopologicalSpace X]
    {A B : Set X} {U V : ℕ → Set X}
    (hUo : ∀ n, IsOpen (U n)) (hVo : ∀ n, IsOpen (V n))
    (hAU : A ⊆ ⋃ n, U n) (hBV : B ⊆ ⋃ n, V n)
    (hUB : ∀ n, Disjoint (closure (U n)) B) (hVA : ∀ n, Disjoint (closure (V n)) A) :
    ∃ G H : Set X, IsOpen G ∧ IsOpen H ∧ A ⊆ G ∧ B ⊆ H ∧ Disjoint G H := by
  let G : Set X := ⋃ n, U n \ ⋃ m ∈ Finset.range (n + 1), closure (V m)
  let H : Set X := ⋃ n, V n \ ⋃ m ∈ Finset.range (n + 1), closure (U m)
  refine ⟨G, H, ?_, ?_, ?_, ?_, ?_⟩
  · refine isOpen_iUnion fun n ↦ (hUo n).sdiff ?_
    exact (Finset.finite_toSet _).isClosed_biUnion fun _ _ ↦ isClosed_closure
  · refine isOpen_iUnion fun n ↦ (hVo n).sdiff ?_
    exact (Finset.finite_toSet _).isClosed_biUnion fun _ _ ↦ isClosed_closure
  · intro x hxA
    obtain ⟨n, hxn⟩ := mem_iUnion.1 (hAU hxA)
    refine mem_iUnion.2 ⟨n, hxn, ?_⟩
    intro hmem
    obtain ⟨m, _, hxm⟩ := mem_iUnion₂.1 hmem
    exact Set.disjoint_left.1 (hVA m) hxm hxA
  · intro x hxB
    obtain ⟨n, hxn⟩ := mem_iUnion.1 (hBV hxB)
    refine mem_iUnion.2 ⟨n, hxn, ?_⟩
    intro hmem
    obtain ⟨m, _, hxm⟩ := mem_iUnion₂.1 hmem
    exact Set.disjoint_left.1 (hUB m) hxm hxB
  · rw [Set.disjoint_left]
    intro x hxG hxH
    obtain ⟨n, hxUn, hxNotV⟩ := mem_iUnion.1 hxG
    obtain ⟨m, hxVm, hxNotU⟩ := mem_iUnion.1 hxH
    rcases le_total m n with hmn | hnm
    · exact hxNotV (mem_iUnion₂.2 ⟨m, Finset.mem_range.2 (Nat.lt_succ_of_le hmn),
        subset_closure hxVm⟩)
    · exact hxNotU (mem_iUnion₂.2 ⟨n, Finset.mem_range.2 (Nat.lt_succ_of_le hnm),
        subset_closure hxUn⟩)

private theorem exists_countable_cover_disjoint_closure (D : DiamondData)
    {A B : Set (SpaceOf D)} {KA KB WA : Set I} {α : OmegaOne}
    (hAcl : IsClosed A) (hBcl : IsClosed B) (hAB : Disjoint A B)
    (hAtail : A \ belowOf D α = projOf D ⁻¹' KA \ belowOf D α)
    (hBtail : B \ belowOf D α = projOf D ⁻¹' KB \ belowOf D α)
    (hWAo : IsOpen WA) (hKAWA : KA ⊆ WA) (hWAclKB : Disjoint (closure WA) KB) :
    ∃ U : ℕ → Set (SpaceOf D), (∀ n, IsOpen (U n)) ∧ A ⊆ ⋃ n, U n ∧
      ∀ n, Disjoint (closure (U n)) B := by
  classical
  let EB : Set (SpaceOf D) := B ∩ projOf D ⁻¹' closure WA
  have hEBcl : IsClosed EB := hBcl.inter (isClosed_closure.preimage (continuous_projOf D))
  have hEB_sub : EB ⊆ belowOf D α := by
    intro p ⟨hpB, hpW⟩
    by_contra hnot
    have hm : p ∈ B \ belowOf D α := ⟨hpB, hnot⟩
    rw [hBtail] at hm
    exact Set.disjoint_left.1 hWAclKB hpW hm.1
  have hEBcomp : IsCompact EB :=
    isCompact_of_isClosed_of_countable D hEBcl ((countable_below α).mono hEB_sub)
  have hEB_sep : ∀ y : EB, ∃ k : ℕ, Disjoint (nhdSet D y.val k) A := fun y ↦ by
    have hyA : y.val ∉ A := Set.disjoint_right.1 hAB y.property.1
    obtain ⟨k, _, hk⟩ := (nhds_hasBasis_nhdSet D y.val).mem_iff.1 (hAcl.isOpen_compl.mem_nhds hyA)
    exact ⟨k, Set.disjoint_left.2 fun z hz hzA ↦ hk hz hzA⟩
  choose kB hkB using hEB_sep
  obtain ⟨sB, hsB⟩ := hEBcomp.elim_finite_subcover (fun y : EB ↦ nhdSet D y.val (kB y))
    (fun y ↦ isOpen_nhdSet D y.val (kB y))
    (fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, mem_N D y (kB ⟨y, hy⟩)⟩)
  let DB : Set (SpaceOf D) := ⋃ y ∈ sB, nhdSet D y.val (kB y)
  have hDBo : IsOpen DB := isOpen_biUnion fun y _ ↦ isOpen_nhdSet D y.val (kB y)
  have hDBc : IsClosed DB :=
    (Finset.finite_toSet sB).isClosed_biUnion fun y _ ↦ isClosed_nhdSet D y.val (kB y)
  have hDBA : Disjoint DB A := disjoint_iUnion₂_left.2 fun y _ ↦ hkB y
  let Otail : Set (SpaceOf D) := projOf D ⁻¹' WA \ DB
  have hOtail_o : IsOpen Otail := (hWAo.preimage (continuous_projOf D)).sdiff hDBc
  have hOtail_cl : Disjoint (closure Otail) B := by
    have hsub1 : closure Otail ⊆ projOf D ⁻¹' closure WA \ DB := by
      refine closure_minimal (fun p ⟨hpW, hpDB⟩ ↦ ⟨subset_closure hpW, hpDB⟩) ?_
      exact (isClosed_closure.preimage (continuous_projOf D)).sdiff hDBo
    rw [Set.disjoint_left]
    intro p hpCl hpB
    have h1 := hsub1 hpCl
    exact h1.2 (hsB ⟨hpB, h1.1⟩)
  let Asmall : Set (SpaceOf D) := A ∩ belowOf D α
  have hAsmall_c : Asmall.Countable := (countable_below α).mono inter_subset_right
  have hpt : ∀ x : SpaceOf D, x ∈ Asmall → ∃ k : ℕ, Disjoint (nhdSet D x k) B := fun x hx ↦ by
    have hxB : x ∉ B := Set.disjoint_left.1 hAB hx.1
    obtain ⟨k, _, hk⟩ := (nhds_hasBasis_nhdSet D x).mem_iff.1 (hBcl.isOpen_compl.mem_nhds hxB)
    exact ⟨k, Set.disjoint_left.2 fun z hz hzB ↦ hk hz hzB⟩
  let family : Set (Set (SpaceOf D)) :=
    insert Otail
      ((fun x : Asmall ↦ nhdSet D x.val (Classical.choose (hpt x.val x.property))) '' univ)
  have hfam_c : family.Countable := by
    have : Countable Asmall := Set.countable_coe_iff.2 hAsmall_c
    exact (Set.countable_univ.image _).insert Otail
  have hfam_ne : family.Nonempty := ⟨Otail, mem_insert _ _⟩
  obtain ⟨U, hUrange⟩ := hfam_c.exists_eq_range hfam_ne
  refine ⟨U, ?_, ?_, ?_⟩
  · intro n
    have hmem : U n ∈ family := hUrange.symm ▸ mem_range_self n
    rcases mem_insert_iff.1 hmem with hEq | ⟨x, _, hEq⟩
    · rw [hEq]; exact hOtail_o
    · rw [← hEq]; exact isOpen_nhdSet D x.val _
  · intro p hpA
    by_cases hpα : p ∈ belowOf D α
    · let x : Asmall := ⟨p, hpA, hpα⟩
      have hmem : nhdSet D x.val (Classical.choose (hpt x.val x.property)) ∈ range U := by
        rw [← hUrange]
        exact Or.inr ⟨x, mem_univ x, rfl⟩
      obtain ⟨n, hn⟩ := hmem
      exact mem_iUnion.2 ⟨n, hn.symm ▸ mem_N D p _⟩
    · have hm : p ∈ A \ belowOf D α := ⟨hpA, hpα⟩
      rw [hAtail] at hm
      have hpO : p ∈ Otail := ⟨hKAWA hm.1, Set.disjoint_right.1 hDBA hpA⟩
      have hmem : Otail ∈ range U := by rw [← hUrange]; exact mem_insert _ _
      obtain ⟨n, hn⟩ := hmem
      exact mem_iUnion.2 ⟨n, hn.symm ▸ hpO⟩
  · intro n
    have hmem : U n ∈ family := hUrange.symm ▸ mem_range_self n
    rcases mem_insert_iff.1 hmem with hEq | ⟨x, _, hEq⟩
    · rw [hEq]; exact hOtail_cl
    · rw [← hEq, (isClosed_nhdSet D x.val _).closure_eq]
      exact Classical.choose_spec (hpt x.val x.property)

/-- `SpaceOf D` is normal. -/
instance instNormalSpaceSpaceOf (D : DiamondData) : NormalSpace (SpaceOf D) := by
  classical
  refine ⟨fun F₁ F₂ hF₁ hF₂ hdisj ↦ ?_⟩
  obtain ⟨K₁, α₁, hK₁cl, htail₁⟩ := exists_closed_tail D hF₁
  obtain ⟨K₂, α₂, hK₂cl, htail₂⟩ := exists_closed_tail D hF₂
  let α : OmegaOne := max α₁ α₂
  have hF₁_tail : F₁ \ belowOf D α = projOf D ⁻¹' K₁ \ belowOf D α := by
    ext p
    simp only [Set.mem_sdiff]
    refine and_congr_left fun hnot ↦ ?_
    have h1 : p ∉ belowOf D α₁ := fun h ↦ hnot (lt_of_lt_of_le h (le_max_left α₁ α₂))
    have hmem : p ∈ F₁ \ belowOf D α₁ ↔ p ∈ projOf D ⁻¹' K₁ \ belowOf D α₁ := by rw [htail₁]
    simpa [h1] using hmem
  have hF₂_tail : F₂ \ belowOf D α = projOf D ⁻¹' K₂ \ belowOf D α := by
    ext p
    simp only [Set.mem_sdiff]
    refine and_congr_left fun hnot ↦ ?_
    have h2 : p ∉ belowOf D α₂ := fun h ↦ hnot (lt_of_lt_of_le h (le_max_right α₁ α₂))
    have hmem : p ∈ F₂ \ belowOf D α₂ ↔ p ∈ projOf D ⁻¹' K₂ \ belowOf D α₂ := by rw [htail₂]
    simpa [h2] using hmem
  have hKdisj : Disjoint K₁ K₂ := by
    rw [Set.disjoint_left]
    intro t ht₁ ht₂
    let ξ := D.coord.symm t
    let p0 : Point := ⟨max α ξ, ξ, 0, le_max_right α ξ⟩
    let p : SpaceOf D := p0
    have hpNot : p ∉ belowOf D α := not_lt.2 (le_max_left α ξ)
    have hp_proj : projOf D p = t := D.coord.apply_symm_apply t
    have hm1 : p ∈ projOf D ⁻¹' K₁ \ belowOf D α := ⟨by rwa [mem_preimage, hp_proj], hpNot⟩
    rw [← hF₁_tail] at hm1
    have hm2 : p ∈ projOf D ⁻¹' K₂ \ belowOf D α := ⟨by rwa [mem_preimage, hp_proj], hpNot⟩
    rw [← hF₂_tail] at hm2
    exact Set.disjoint_left.1 hdisj hm1.1 hm2.1
  obtain ⟨W₁', W₂', hW₁'o, hW₂'o, hK₁W₁', hK₂W₂', hW'disj⟩ :=
    normal_separation hK₁cl hK₂cl hKdisj
  obtain ⟨W₁, hW₁o, hK₁W₁, hW₁cl⟩ := normal_exists_closure_subset hK₁cl hW₁'o hK₁W₁'
  obtain ⟨W₂, hW₂o, hK₂W₂, hW₂cl⟩ := normal_exists_closure_subset hK₂cl hW₂'o hK₂W₂'
  have hW₁cl_disj : Disjoint (closure W₁) K₂ :=
    (hW'disj.mono_left hW₁cl).mono_right hK₂W₂'
  have hW₂cl_disj : Disjoint (closure W₂) K₁ :=
    (hW'disj.symm.mono_left hW₂cl).mono_right hK₁W₁'
  obtain ⟨U, hUo, hF₁U, hUB⟩ :=
    exists_countable_cover_disjoint_closure D hF₁ hF₂ hdisj hF₁_tail hF₂_tail
      hW₁o hK₁W₁ hW₁cl_disj
  obtain ⟨V, hVo, hF₂V, hVA⟩ :=
    exists_countable_cover_disjoint_closure D hF₂ hF₁ hdisj.symm hF₂_tail hF₁_tail
      hW₂o hK₂W₂ hW₂cl_disj
  exact exists_disjoint_open_of_countable_cover hUo hVo hF₁U hF₂V hUB hVA

/-- `SpaceOf D` is perfectly normal. -/
instance instPerfectlyNormalSpaceSpaceOf (D : DiamondData) : PerfectlyNormalSpace (SpaceOf D) where
  closed_gdelta F hF := by
    obtain ⟨K, α, hKcl, htail⟩ := exists_closed_tail D hF
    obtain ⟨G, hGo, hGK⟩ := isGδ_iff_eq_iInter_nat.1 hKcl.isGδ
    let U₁ : Set (SpaceOf D) := ⋂ n : ℕ, projOf D ⁻¹' G n ∪ belowOf D α
    let U₂ : Set (SpaceOf D) := ⋂ x ∈ Fᶜ ∩ belowOf D α, ({x} : Set (SpaceOf D))ᶜ
    have hU₁ : IsGδ U₁ := IsGδ.iInter_of_isOpen fun n ↦
      ((hGo n).preimage (continuous_projOf D)).union (isOpen_belowOf D α)
    have hU₂ : IsGδ U₂ :=
      IsGδ.biInter_of_isOpen ((countable_below α).mono inter_subset_right) fun _ _ ↦
        isClosed_singleton.isOpen_compl
    have hFeq : F = U₁ ∩ U₂ := by
      ext p
      simp only [U₁, U₂, mem_inter_iff, mem_iInter, mem_union, mem_preimage, mem_compl_iff,
        mem_singleton_iff]
      constructor
      · intro hpF
        refine ⟨fun n ↦ ?_, fun x ⟨hxF, _⟩ hpx ↦ hxF (hpx ▸ hpF)⟩
        by_cases hpα : p ∈ belowOf D α
        · exact Or.inr hpα
        · left
          have hm : p ∈ F \ belowOf D α := ⟨hpF, hpα⟩
          rw [htail] at hm
          exact (hGK.symm ▸ iInter_subset G n) hm.1
      · rintro ⟨h1, h2⟩
        by_cases hpα : p ∈ belowOf D α
        · by_contra hpF
          exact h2 p ⟨hpF, hpα⟩ rfl
        · have hpK : projOf D p ∈ K := by
            rw [hGK]
            refine mem_iInter.2 fun n ↦ ?_
            exact (h1 n).resolve_right hpα
          have hm : p ∈ projOf D ⁻¹' K \ belowOf D α := ⟨hpK, hpα⟩
          rw [← htail] at hm
          exact hm.1
    rw [hFeq]
    exact hU₁.inter hU₂

/-! ### Failure of strong zero-dimensionality -/

/-- The disjoint closed fibres over `0` and `1` cannot be separated by a clopen set. -/
theorem not_clopen_sep_zero_one (D : DiamondData) :
    ¬ ∃ C : Set (SpaceOf D), IsClopen C ∧
      projOf D ⁻¹' {(0 : I)} ⊆ C ∧ Disjoint C (projOf D ⁻¹' {(1 : I)}) := by
  rintro ⟨C, hCclop, h0C, hC1⟩
  obtain ⟨K₁, α₁, hK₁cl, htail₁⟩ := exists_closed_tail D hCclop.isClosed
  obtain ⟨K₂, α₂, hK₂cl, htail₂⟩ := exists_closed_tail D hCclop.isOpen.isClosed_compl
  let α : OmegaOne := max α₁ α₂
  have hpt : ∀ t : I, (t ∈ K₁ ↔ t ∉ K₂) ∧ (t ∈ K₁ ∨ t ∈ K₂) := fun t ↦ by
    let ξ := D.coord.symm t
    let p0 : Point := ⟨max α ξ, ξ, 0, le_max_right α ξ⟩
    let p : SpaceOf D := p0
    have hp_proj : projOf D p = t := D.coord.apply_symm_apply t
    have hpNot₁ : p ∉ belowOf D α₁ :=
      not_lt.2 ((le_max_left α₁ α₂).trans (le_max_left α ξ))
    have hpNot₂ : p ∉ belowOf D α₂ :=
      not_lt.2 ((le_max_right α₁ α₂).trans (le_max_left α ξ))
    have h1 : p ∈ C ↔ t ∈ K₁ := by
      have h : p ∈ C \ belowOf D α₁ ↔ p ∈ projOf D ⁻¹' K₁ \ belowOf D α₁ := by rw [htail₁]
      simpa [hpNot₁, hp_proj] using h
    have h2 : p ∉ C ↔ t ∈ K₂ := by
      have h : p ∈ Cᶜ \ belowOf D α₂ ↔ p ∈ projOf D ⁻¹' K₂ \ belowOf D α₂ := by rw [htail₂]
      simpa [hpNot₂, hp_proj] using h
    constructor
    · rw [← h1, ← h2, not_not]
    · rw [← h1, ← h2]; exact em (p ∈ C)
  have h0K₁ : (0 : I) ∈ K₁ := by
    let ξ := D.coord.symm (0 : I)
    let p0 : Point := ⟨max α ξ, ξ, 0, le_max_right α ξ⟩
    let p : SpaceOf D := p0
    have hp0 : projOf D p = 0 := D.coord.apply_symm_apply 0
    have hpC : p ∈ C := h0C hp0
    have hpNot₁ : p ∉ belowOf D α₁ :=
      not_lt.2 ((le_max_left α₁ α₂).trans (le_max_left α ξ))
    have hm : p ∈ C \ belowOf D α₁ := ⟨hpC, hpNot₁⟩
    rw [htail₁] at hm
    have hpK : projOf D p ∈ K₁ := hm.1
    rwa [hp0] at hpK
  have h1K₂ : (1 : I) ∈ K₂ := by
    let ξ := D.coord.symm (1 : I)
    let p0 : Point := ⟨max α ξ, ξ, 0, le_max_right α ξ⟩
    let p : SpaceOf D := p0
    have hp1 : projOf D p = 1 := D.coord.apply_symm_apply 1
    have hpC : p ∉ C := fun h ↦ Set.disjoint_left.1 hC1 h hp1
    have hpNot₂ : p ∉ belowOf D α₂ :=
      not_lt.2 ((le_max_right α₁ α₂).trans (le_max_left α ξ))
    have hm : p ∈ Cᶜ \ belowOf D α₂ := ⟨hpC, hpNot₂⟩
    rw [htail₂] at hm
    have hpK : projOf D p ∈ K₂ := hm.1
    rwa [hp1] at hpK
  have hK₁o : IsOpen K₁ := by
    have heq : K₁ = K₂ᶜ := by ext t; exact (hpt t).1
    rw [heq]
    exact hK₂cl.isOpen_compl
  have hK₂o : IsOpen K₂ := by
    have heq : K₂ = K₁ᶜ := by
      ext t
      exact ⟨fun h h1 ↦ ((hpt t).1.1 h1) h, fun h ↦ (hpt t).2.resolve_left h⟩
    rw [heq]
    exact hK₁cl.isOpen_compl
  obtain ⟨t, -, ht₁, ht₂⟩ :=
    isPreconnected_univ K₁ K₂ hK₁o hK₂o (fun t _ ↦ (hpt t).2)
      ⟨0, mem_univ 0, h0K₁⟩ ⟨1, mem_univ 1, h1K₂⟩
  exact (hpt t).1.1 ht₁ ht₂

end TopologyByExample.Conj3ScatteredNormalZD

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.FortSpaces
section _Consolidated_004

/-!
# Fort spaces

The *Fort space* on a set `X` with a point `p` is `X` with the topology in which a set not
containing `p` is open, and a set containing `p` is open if its complement is finite. It is the
one-point compactification of the discrete space `X ∖ {p}`, and that is how we take it: for a
discrete space `X`, the Fort space is `OnePoint X`, whose point at infinity plays the role of `p`.

For every discrete `X`, `OnePoint X` is compact, Hausdorff and zero-dimensional, and sequentially
compact; every injective sequence converges to the point at infinity. If `X` is infinite, the
point at infinity is the only non-isolated point, so the space is almost discrete. It is first
countable exactly when `X` is countable: if `X` is countable, the cofinite filter on `X` is
countably generated; if the point at infinity has a countable neighbourhood base, then `X` is
σ-compact, and a σ-compact discrete space is countable.

For countably infinite `X`, the Fort space is the ordinal space `ω + 1`
(`TopologyByExample.FortSpaces.exists_homeomorph_Iio_omega0_add_one`).

## Main statements

* `TopologyByExample.FortSpaces.almostDiscreteSpace`: for infinite `X`, `OnePoint X` is almost
  discrete.
* `TopologyByExample.FortSpaces.firstCountableTopology`,
  `TopologyByExample.FortSpaces.not_firstCountableTopology`: first countable for countable `X`,
  not for uncountable `X`.
* `TopologyByExample.FortSpaces.seqCompactSpace`: sequentially compact.
* `TopologyByExample.FortSpaces.not_countableChainCondition`: for uncountable `X`, the countable
  chain condition fails.
* `TopologyByExample.FortSpaces.tendsto_infty_of_injective`: an injective sequence converges to
  the point at infinity.
* `TopologyByExample.FortSpaces.exists_homeomorph_Iio_omega0_add_one`: the countably infinite Fort
  space is homeomorphic to the space of ordinals `< ω + 1`.
* `TopologyByExample.FortSpaces.exists_homeomorph_harmonicSet`: the countably infinite Fort space
  is homeomorphic to the subspace `{0} ∪ {1 / (n + 1)}` of the real line.
* `Filter.cofinite_eq_iInf_principal_compl_singleton`: the cofinite filter is the infimum of the
  principal filters of the complements of points, so it is countably generated on a countable
  type (`Filter.isCountablyGenerated_cofinite`).

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Examples 23 and 24.

## Tags

Fort space, one-point compactification, discrete space, almost discrete, first countable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint
open scoped Ordinal

namespace Filter

/-- The cofinite filter is the infimum of the principal filters of the complements of
singletons. -/
theorem cofinite_eq_iInf_principal_compl_singleton (α : Type*) :
    (cofinite : Filter α) = ⨅ x : α, 𝓟 {x}ᶜ := by
  refine le_antisymm (le_iInf fun x ↦ le_principal_iff.2 (finite_singleton x).compl_mem_cofinite)
    fun s hs ↦ ?_
  have hfin : Set.Finite sᶜ := hs
  have : ⋂ x ∈ sᶜ, ({x}ᶜ : Set α) ⊆ s := fun y hy ↦ by
    by_contra h
    exact mem_iInter₂.1 hy y h rfl
  exact mem_of_superset (((Filter.biInter_mem hfin).2 fun x _ ↦
    mem_iInf_of_mem x (mem_principal_self _))) this

/-- On a countable type, the cofinite filter is countably generated. -/
instance isCountablyGenerated_cofinite {α : Type*} [Countable α] :
    (cofinite : Filter α).IsCountablyGenerated := by
  rw [cofinite_eq_iInf_principal_compl_singleton]
  infer_instance

end Filter

namespace TopologyByExample

namespace FortSpaces

variable {X : Type*} [TopologicalSpace X] [DiscreteTopology X]

/-- The Fort space `OnePoint X` of a discrete space `X` is Hausdorff. -/
instance t2Space : T2Space (OnePoint X) :=
  t2Space_onePoint

/-- The Fort space `OnePoint X` of a discrete space `X` is zero-dimensional. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace (OnePoint X) :=
  zeroDimensionalSpace_onePoint

/-- For countable `X`, the Fort space `OnePoint X` is countable. -/
theorem countable {X : Type*} [Countable X] : Countable (OnePoint X) :=
  inferInstanceAs (Countable (Option X))

/-- For infinite `X`, the Fort space `OnePoint X` is infinite. -/
theorem not_finite {X : Type*} [Infinite X] : ¬Finite (OnePoint X) :=
  not_finite_iff_infinite.2 (Infinite.of_injective _ OnePoint.coe_injective)

/-- In the Fort space, every point of `X` is isolated. -/
theorem isOpen_singleton_coe (x : X) : IsOpen ({(x : OnePoint X)} : Set (OnePoint X)) := by
  rw [OnePoint.isOpen_iff_of_notMem (by simp)]
  exact isOpen_discrete _

/-- In the neighbourhoods of the point at infinity of the Fort space, the cofinite filter of
`X`. -/
theorem nhds_infty_eq_cofinite :
    𝓝 (∞ : OnePoint X) = map (↑) (cofinite : Filter X) ⊔ pure ∞ := by
  rw [OnePoint.nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite]

/-- For infinite `X`, the point at infinity of the Fort space is not isolated: `{∞}` would be a
neighbourhood of it, so `X` would be finite. -/
theorem not_isOpen_singleton_infty [Infinite X] : ¬IsOpen ({∞} : Set (OnePoint X)) := by
  intro h
  have h' : ({∞} : Set (OnePoint X)) ∈ 𝓝 ∞ := h.mem_nhds rfl
  rw [nhds_infty_eq_cofinite, mem_sup, mem_map] at h'
  have : ((↑) ⁻¹' ({∞} : Set (OnePoint X)) : Set X) = ∅ := by ext; simp
  rw [this] at h'
  exact (Filter.cofinite_neBot (α := X)).ne (empty_mem_iff_bot.1 h'.1)

/-- For infinite `X`, the Fort space `OnePoint X` is almost discrete: the point at infinity is its
only non-isolated point. -/
theorem almostDiscreteSpace [Infinite X] : AlmostDiscreteSpace (OnePoint X) :=
  ⟨⟨∞, not_isOpen_singleton_infty, fun x hx ↦ by
    cases x with
    | infty => exact absurd rfl hx
    | coe x => exact isOpen_singleton_coe x⟩⟩

/-- For uncountable `X`, the Fort space `OnePoint X` does not satisfy the countable chain
condition: its isolated points are uncountably many pairwise disjoint nonempty open sets. -/
theorem not_countableChainCondition [Uncountable X] :
    ¬∀ S : Set (Set (OnePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := fun h ↦ by
  have := (almostDiscreteSpace (X := X)).countable h
  exact not_countable (OnePoint.coe_injective.countable : Countable X)

/-- For countable `X`, the Fort space `OnePoint X` is first countable: the neighbourhoods of the
point at infinity are generated by the cofinite filter of `X`, which is countably generated. -/
theorem firstCountableTopology [Countable X] : FirstCountableTopology (OnePoint X) :=
  ⟨fun x ↦ by
    cases x with
    | infty => rw [nhds_infty_eq_cofinite]; infer_instance
    | coe x => rw [OnePoint.nhds_coe_eq, nhds_discrete]; infer_instance⟩

/-- A σ-compact discrete space is countable: its compact subsets are finite. -/
theorem countable_of_sigmaCompactSpace [SigmaCompactSpace X] : Countable X := by
  rw [← countable_univ_iff, ← iUnion_compactCovering]
  exact countable_iUnion fun n ↦ (isCompact_compactCovering X n).finite_of_discrete.countable

/-- For uncountable `X`, the Fort space `OnePoint X` is not first countable: a countable
neighbourhood base at the point at infinity would make `X` σ-compact, hence countable. -/
theorem not_firstCountableTopology [Uncountable X] : ¬FirstCountableTopology (OnePoint X) :=
  fun _ ↦ by
    have := sigmaCompactSpace_of_isCountablyGenerated_nhds_infty (X := X)
    exact not_countable (countable_of_sigmaCompactSpace (X := X))

/-- The Fort space `OnePoint X` of a discrete space is sequentially compact, as is the one-point
compactification of every first countable space. -/
theorem seqCompactSpace : SeqCompactSpace (OnePoint X) :=
  seqCompactSpace_onePoint_of_firstCountableTopology

/-- The cofinite filter of the Fort space is finer than the neighbourhood filter of the point at
infinity: every neighbourhood of the point at infinity has finite complement. -/
theorem nhds_infty_le_cofinite : (cofinite : Filter (OnePoint X)) ≤ 𝓝 ∞ := by
  intro s hs
  rw [nhds_infty_eq_cofinite, mem_sup, mem_map, mem_pure] at hs
  obtain ⟨hs, hinf⟩ := hs
  rw [mem_cofinite]
  refine ((hs : ((↑) ⁻¹' s : Set X)ᶜ.Finite).image ((↑) : X → OnePoint X)).subset ?_
  intro y hy
  cases y with
  | infty => exact absurd hinf hy
  | coe y => exact ⟨y, hy, rfl⟩

/-- In the Fort space, every injective sequence converges to the point at infinity. -/
theorem tendsto_infty_of_injective {u : ℕ → OnePoint X} (hu : u.Injective) :
    Tendsto u atTop (𝓝 ∞) := by
  rw [← Nat.cofinite_eq_atTop]
  exact (hu.tendsto_cofinite).mono_right nhds_infty_le_cofinite

/-! ### The countable Fort space is `ω + 1` -/

/-- `ω < ω + 1`. -/
theorem omega0_lt_add_one : (ω : Ordinal.{0}) < ω + 1 :=
  Order.lt_add_one_iff.2 le_rfl

/-- The map from `ℕ` with a top element added to the ordinals `< ω + 1`: each natural number to
itself, and the top element to `ω`. -/
noncomputable def withTopNatToIio (x : WithTop ℕ) : Set.Iio (ω + 1 : Ordinal.{0}) :=
  x.recTopCoe ⟨ω, mem_Iio.2 omega0_lt_add_one⟩ fun n ↦
    ⟨n, mem_Iio.2 ((Ordinal.natCast_lt_omega0 n).trans omega0_lt_add_one)⟩

/-- The map `withTopNatToIio` is strictly monotone. -/
theorem withTopNatToIio_strictMono : StrictMono withTopNatToIio := by
  intro a b hab
  induction b using WithTop.recTopCoe with
  | top =>
    induction a using WithTop.recTopCoe with
    | top => exact absurd hab (lt_irrefl _)
    | coe a =>
      change ((a : Ordinal.{0})) < ω
      exact Ordinal.natCast_lt_omega0 a
  | coe b =>
    induction a using WithTop.recTopCoe with
    | top => exact absurd hab (not_lt.2 le_top)
    | coe a =>
      change ((a : Ordinal.{0})) < b
      exact Nat.cast_lt.2 (WithTop.coe_lt_coe.1 hab)

/-- The map `withTopNatToIio` is surjective: every ordinal `≤ ω` is a natural number or `ω`. -/
theorem withTopNatToIio_surjective : Function.Surjective withTopNatToIio := by
  rintro ⟨o, ho⟩
  rcases (Order.lt_add_one_iff.1 (mem_Iio.1 ho)).lt_or_eq with ho' | rfl
  · obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.1 ho'
    exact ⟨(n : WithTop ℕ), rfl⟩
  · exact ⟨⊤, rfl⟩

/-- `ℕ` with a greatest element added is order isomorphic to the ordinals `< ω + 1`. -/
noncomputable def withTopNatOrderIsoIio : WithTop ℕ ≃o Set.Iio (ω + 1 : Ordinal.{0}) :=
  StrictMono.orderIsoOfSurjective withTopNatToIio withTopNatToIio_strictMono
    withTopNatToIio_surjective

/-- **The countably infinite Fort space is `ω + 1`.** For a countably infinite discrete space `X`,
the Fort space `OnePoint X` is homeomorphic to the space of ordinals `< ω + 1`, with the order
topology, by a map sending the point at infinity to `ω`. -/
theorem exists_homeomorph_Iio_omega0_add_one [Countable X] [Infinite X] :
    ∃ e : OnePoint X ≃ₜ Set.Iio (ω + 1 : Ordinal.{0}), (e ∞ : Ordinal.{0}) = ω := by
  obtain ⟨f⟩ : Nonempty (X ≃ ℕ) := nonempty_equiv_of_countable
  let g : X ≃ₜ ℕ := f.toHomeomorphOfContinuousOpen continuous_of_discreteTopology
    fun _ _ ↦ isOpen_discrete _
  refine ⟨g.onePointCongr.trans ((onePointHomeomorphWithTop ℕ).trans
    withTopNatOrderIsoIio.toHomeomorph), ?_⟩
  have h1 : g.onePointCongr ∞ = ∞ := rfl
  simp only [Homeomorph.trans_apply, h1, onePointHomeomorphWithTop_infty,
    OrderIso.coe_toHomeomorph, withTopNatOrderIsoIio, StrictMono.coe_orderIsoOfSurjective]
  rfl

/-! ### The countable Fort space is a convergent sequence with its limit -/

/-- The set `{0} ∪ {1 / (n + 1) : n ∈ ℕ}` of real numbers. -/
noncomputable def harmonicSet : Set ℝ := insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1))

/-- The set `{0} ∪ {1 / (n + 1)}` is compact: it is a convergent sequence with its limit. -/
theorem isCompact_harmonicSet : IsCompact harmonicSet := by
  have h := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
  rw [← Nat.cofinite_eq_atTop] at h
  exact h.isCompact_insert_range_of_cofinite

/-- The map from the Fort space on `ℕ` onto `{0} ∪ {1 / (n + 1)}`: `n ↦ 1 / (n + 1)`, `∞ ↦ 0`. -/
noncomputable def harmonicMap (p : OnePoint ℕ) : harmonicSet :=
  p.elim ⟨0, mem_insert _ _⟩ fun n ↦ ⟨1 / ((n : ℝ) + 1), mem_insert_of_mem _ ⟨n, rfl⟩⟩

/-- The map `harmonicMap` is continuous, since `1 / (n + 1) → 0`. -/
theorem continuous_harmonicMap : Continuous harmonicMap := by
  rw [OnePoint.continuous_iff_from_nat, tendsto_subtype_rng]
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- The map `harmonicMap` is a bijection. -/
theorem harmonicMap_bijective : Function.Bijective harmonicMap := by
  have hpos (n : ℕ) : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  refine ⟨fun p q hpq ↦ ?_, ?_⟩
  · have hpq' := congrArg Subtype.val hpq
    cases p with
    | infty =>
      cases q with
      | infty => rfl
      | coe m => exact absurd hpq'.symm (hpos m).ne'
    | coe n =>
      cases q with
      | infty => exact absurd hpq' (hpos n).ne'
      | coe m =>
        simp only [harmonicMap, OnePoint.elim_some, one_div, inv_inj, add_left_inj,
          Nat.cast_inj] at hpq'
        rw [hpq']
  · rintro ⟨x, rfl | ⟨n, rfl⟩⟩
    · exact ⟨∞, rfl⟩
    · exact ⟨n, rfl⟩

/-- **The countably infinite Fort space is a convergent sequence with its limit.** For a
countably infinite discrete space `X`, the Fort space `OnePoint X` is homeomorphic to the subspace
`{0} ∪ {1 / (n + 1) : n ∈ ℕ}` of the real line, by a map sending the point at infinity to `0`. -/
theorem exists_homeomorph_harmonicSet [Countable X] [Infinite X] :
    ∃ e : OnePoint X ≃ₜ harmonicSet, (e ∞ : ℝ) = 0 := by
  obtain ⟨f⟩ : Nonempty (X ≃ ℕ) := nonempty_equiv_of_countable
  let g : X ≃ₜ ℕ := f.toHomeomorphOfContinuousOpen continuous_of_discreteTopology
    fun _ _ ↦ isOpen_discrete _
  have : CompactSpace harmonicSet := isCompact_iff_compactSpace.1 isCompact_harmonicSet
  exact ⟨g.onePointCongr.trans
    (continuous_harmonicMap.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _
      harmonicMap_bijective)), rfl⟩

end FortSpaces

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.MillerComposants
section _Consolidated_005

/-!
# Countable avoidance and the quotient of composants

The compact exhaustion makes every composant of an indecomposable metric
continuum meagre. Countably many occupied composants consequently leave a
dense complement. The actual quotient by sharing a composant is uncountable;
under the continuum hypothesis it has exactly continuum cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [SecondCountableTopology X] [PreconnectedSpace X]

/-- A composant is a countable union of nowhere-dense compact subcontinua. -/
theorem IndecomposableSpace.isMeagre_composant (hX : IndecomposableSpace X) (x : X) :
    IsMeagre (composant x) := by
  rw [composant_eq_iUnion]
  exact isMeagre_iUnion fun U ↦
    (hX.isNowhereDense (isCompact_composantPiece x U) isPreconnected_connectedComponentIn
      (composantPiece_ne_univ x U)).isMeagre

/-- Countably many occupied composants have dense complement. -/
theorem IndecomposableSpace.dense_compl_composants (hX : IndecomposableSpace X)
    {D : Set X} (hD : D.Countable) : Dense (⋃ x ∈ D, composant x)ᶜ :=
  dense_of_mem_residual (isMeagre_biUnion hD fun x _ ↦ hX.isMeagre_composant x)

/-- Every nonempty open set contains a point outside all countably many occupied composants. -/
theorem IndecomposableSpace.exists_new_composant (hX : IndecomposableSpace X)
    {D U : Set X} (hD : D.Countable) (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ x ∈ U, ∀ y ∈ D, x ∉ composant y := by
  obtain ⟨x, hx, hxU⟩ := (hX.dense_compl_composants hD).exists_mem_open hU hUne
  exact ⟨x, hxU, fun y hy hc ↦ hx (mem_iUnion.mpr ⟨y, mem_iUnion.mpr ⟨hy, hc⟩⟩)⟩

variable [Nontrivial X]

/-- Sharing a proper subcontinuum is an equivalence relation in an indecomposable continuum. -/
def IndecomposableSpace.composantSetoid (hX : IndecomposableSpace X) : Setoid X where
  r x y := y ∈ composant x
  iseqv := ⟨mem_composant_self, fun h ↦ mem_composant_symm h,
    fun h₁ h₂ ↦ hX.mem_composant_trans h₁ h₂⟩

/-- The actual type of distinct composants. -/
abbrev IndecomposableSpace.Composants (hX : IndecomposableSpace X) :=
  Quotient hX.composantSetoid

/-- A countable list cannot exhaust the distinct composants. -/
theorem IndecomposableSpace.not_countable_composants (hX : IndecomposableSpace X) :
    ¬Countable hX.Composants := by
  intro hc
  let : Countable hX.Composants := hc
  let representative : hX.Composants → X := Quotient.out
  obtain ⟨x, _, hx⟩ := hX.exists_new_composant (countable_range representative)
    isOpen_univ (Set.univ_nonempty : (univ : Set X).Nonempty)
  let q : hX.Composants := Quotient.mk _ x
  apply hx (representative q) (mem_range_self q)
  exact Quotient.exact (Quotient.out_eq q)

/-- Under CH the distinct composants have exactly continuum cardinality. -/
theorem IndecomposableSpace.cardinal_composants_of_ch (hX : IndecomposableSpace X)
    (hCH : continuum.{u} = ℵ₁) : #hX.Composants = continuum := by
  apply le_antisymm
  · exact (mk_le_of_surjective (Quotient.mk_surjective (s := hX.composantSetoid))).trans
      cardinal_mk_le_continuum_of_secondCountable_t0
  · rw [hCH, aleph_one_le_iff]
    exact not_le.mp fun hc ↦ hX.not_countable_composants (mk_le_aleph0_iff.mp hc)

end TopologyByExample

end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ScatteredDoubleGraph
section _Consolidated_006

/-!
# The union of two graphs coinciding on a zero set

This subspace of a product has two closed sheets projecting homeomorphically onto the
base. A clopen set separating the two lifts of a point gives a clopen neighbourhood
of the point inside the cozero set of the defining function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
namespace TopologyByExample.DoubleGraph
variable {X : Type*} [TopologicalSpace X]

/-- Union of the zero graph with the graph of a continuous real function. -/
abbrev Space (f : C(X, ℝ)) := {z : X × ℝ // z.2 = 0 ∨ z.2 = f z.1}

variable (f : C(X, ℝ))

/-- Inclusion of the zero graph. -/
def lower (x : X) : Space f := ⟨(x,0), Or.inl rfl⟩

/-- Inclusion of the given graph. -/
def upper (x : X) : Space f := ⟨(x,f x), Or.inr rfl⟩

/-- Projection onto the domain of the function. -/
def proj (z : Space f) : X := z.val.1

theorem continuous_proj : Continuous (proj f) := continuous_fst.comp continuous_subtypeVal

theorem continuous_lower : Continuous (lower f) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

theorem continuous_upper : Continuous (upper f) :=
  (continuous_id.prodMk f.continuous).subtype_mk _

instance [Nonempty X] : Nonempty (Space f) := Nonempty.map (lower f) inferInstance

theorem isClosedEmbedding_lower : IsClosedEmbedding (lower f) := by
  refine ⟨Function.LeftInverse.isEmbedding
    (show Function.LeftInverse (proj f) (lower f) from fun _ ↦ rfl)
    (continuous_proj f) (continuous_lower f), ?_⟩
  have e : range (lower f) = (fun z : Space f ↦ z.val.2) ⁻¹' {0} := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      rfl
    · intro hz
      exact ⟨proj f z, Subtype.ext (Prod.ext rfl (Eq.symm hz))⟩
  rw [e]
  exact isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)

theorem isClosedEmbedding_upper : IsClosedEmbedding (upper f) := by
  refine ⟨Function.LeftInverse.isEmbedding
    (show Function.LeftInverse (proj f) (upper f) from fun _ ↦ rfl)
    (continuous_proj f) (continuous_upper f), ?_⟩
  have e : range (upper f) = {z : Space f | z.val.2 = f (proj f z)} := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      rfl
    · intro hz
      exact ⟨proj f z, Subtype.ext (Prod.ext rfl (Eq.symm hz))⟩
  rw [e]
  exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) (f.continuous.comp
    (continuous_proj f))

instance [T1Space X] [ScatteredSpace X] : ScatteredSpace (Space f) :=
  scatteredSpace_of_continuous_of_finite_preimage (continuous_proj f) fun x ↦ by
    refine ((finite_singleton (lower f x)).insert (upper f x)).subset ?_
    rintro ⟨⟨s, t⟩, h | h⟩ hx
    · have hs : s = x := hx
      subst x
      exact Or.inr (Subtype.ext (Prod.ext rfl h))
    · have hs : s = x := hx
      subst x
      exact Or.inl (Subtype.ext (Prod.ext rfl h))

/-- The two sheets form a finite closed cover. -/
instance [CountablyMetacompactSpace X] : CountablyMetacompactSpace (Space f) := by
  let S : ℕ → Set (Space f) := fun n ↦ n.casesOn (range (lower f)) fun _ ↦ range (upper f)
  apply countablyMetacompactSpace_of_countable_closed_cover S
  · intro n
    cases n with
    | zero => exact (isClosedEmbedding_lower f).isClosed_range
    | succ n => exact (isClosedEmbedding_upper f).isClosed_range
  · apply eq_univ_of_forall
    rintro ⟨⟨x,y⟩, h | h⟩
    · exact mem_iUnion.mpr ⟨0, x, Subtype.ext (Prod.ext rfl h.symm)⟩
    · exact mem_iUnion.mpr ⟨1, x, Subtype.ext (Prod.ext rfl h.symm)⟩
  · intro n
    cases n with
    | zero => exact (Homeomorph.countablyMetacompactSpace_iff
        (isClosedEmbedding_lower f).isEmbedding.toHomeomorph).mp inferInstance
    | succ n => exact (Homeomorph.countablyMetacompactSpace_iff
        (isClosedEmbedding_upper f).isEmbedding.toHomeomorph).mp inferInstance

/-- In the absence of a clopen neighbourhood in the cozero set, the two lifts of a
point cannot be clopen-separated. -/
theorem not_totallySeparatedSpace {p : X} (hp : f p ≠ 0)
    (h : ∀ U : Set X, IsClopen U → p ∈ U → U ⊆ {x | f x ≠ 0} → False) :
    ¬TotallySeparatedSpace (Space f) := by
  intro ht
  have hne : upper f p ≠ lower f p := fun he ↦ hp (congrArg (fun z : Space f ↦ z.val.2) he)
  obtain ⟨C, hC, hu, hl⟩ := totallySeparatedSpace_iff_exists_isClopen.mp ht hne
  apply h _ ((hC.preimage (continuous_upper f)).inter (hC.preimage (continuous_lower f)).compl)
    ⟨hu,hl⟩
  intro x hx he
  have e : upper f x = lower f x := Subtype.ext (Prod.ext rfl he)
  have hux : upper f x ∈ C := hx.1
  exact hx.2 (e ▸ hux : lower f x ∈ C)

end TopologyByExample.DoubleGraph

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.SmallCardinalities
section _Consolidated_007

/-!
# Lower bounds of three and four points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample.SmallCardinalities

universe u v
variable {X : Type u} {Y : Type v}

private theorem invariant [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ) (e : X ≃ₜ Y) :
    (n : Cardinal) ≤ #X ↔ (n : Cardinal) ≤ #Y := by
  rw [← lift_le.{v}, ← lift_le.{u, v} (b := #Y), e.toEquiv.lift_cardinal_eq,
    lift_natCast, lift_natCast]

/-- Homeomorphisms preserve having at least three points. -/
theorem three_iff [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    3 ≤ #X ↔ 3 ≤ #Y := by
  simpa using invariant 3 e

/-- Homeomorphisms preserve having at least four points. -/
theorem four_iff [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    4 ≤ #X ↔ 4 ≤ #Y := by
  simpa using invariant 4 e

/-- At least three points imply nontriviality. -/
theorem not_subsingleton (h : 3 ≤ #X) : ¬ Subsingleton X :=
  fun hs ↦ (by norm_num : ¬ (3 : Cardinal) ≤ 1) (h.trans (le_one_iff_subsingleton.mpr hs))

/-- Four points suffice for three. -/
theorem three_of_four (h : 4 ≤ #X) : 3 ≤ #X := le_trans (by norm_num) h

/-- An infinite set has at least four elements. -/
theorem four_of_not_finite (h : ¬ Finite X) : 4 ≤ #X :=
  ofNat_le_aleph0.trans (not_lt.mp (mt mk_lt_aleph0_iff.mp h))

/-- Removing a cut point leaves at least two points. -/
theorem three_of_hasCutPoint [TopologicalSpace X] [HasCutPoint X] : 3 ≤ #X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  have h : 1 < #({p}ᶜ : Set X) :=
    lt_of_not_ge fun h ↦ hp (mk_le_one_iff_set_subsingleton.mp h).isPreconnected
  have he : insert p ({p}ᶜ : Set X) = Set.univ := by simp [← Set.singleton_union]
  rw [← mk_univ, ← he, mk_insert (by simp)]
  exact (by norm_num : (3 : Cardinal) = 2 + 1).le.trans
    (add_le_add_left (two_le_iff_one_lt.mpr h) _)

/-- A nontrivial set gains a third point on adjoining a point. -/
theorem three_option [Nontrivial X] : 3 ≤ #(Option X) := by
  rw [mk_option]
  have h : 2 ≤ #X := two_le_iff_one_lt.mpr (one_lt_iff_nontrivial.mpr inferInstance)
  exact (by norm_num : (3 : Cardinal) = 2 + 1).le.trans (add_le_add_left h _)

/-- Adjoining one point takes two distinct points to three and three to four. -/
theorem extension :
    (Subsingleton X ∨ 3 ≤ #(Option X)) ∧ (4 ≤ #(Option X) → 3 ≤ #X) ∧
      (3 ≤ #X → 4 ≤ #(Option X)) := by
  refine ⟨?_, ?_, ?_⟩
  · rcases subsingleton_or_nontrivial X with h | h
    · exact .inl h
    · exact .inr three_option
  · rw [mk_option]
    intro h
    by_contra! hlt
    have hle : #X ≤ 2 := by
      rw [← Nat.cast_ofNat (R := Cardinal) (n := 2), ← lt_natCast_add_one_iff]
      norm_num
      exact hlt
    exact (by norm_num : ¬ (4 : Cardinal) ≤ 2 + 1) (h.trans (add_le_add_left hle _))
  · rw [mk_option]
    exact fun h ↦ (by norm_num : (4 : Cardinal) = 3 + 1).le.trans (add_le_add_left h _)

private theorem two_of_not_subsingleton (h : ¬ Subsingleton X) : 2 ≤ #X :=
  two_le_iff_one_lt.mpr (lt_of_not_ge (mt le_one_iff_subsingleton.mp h))

/-- A sum of two nontrivial sets has at least four points. -/
theorem four_sum {Z : Type v} : Subsingleton X ∨ Subsingleton Z ∨ 4 ≤ #(X ⊕ Z) := by
  by_cases hx : Subsingleton X
  · exact .inl hx
  by_cases hz : Subsingleton Z
  · exact .inr (.inl hz)
  rw [mk_sum]
  have hX : 2 ≤ lift.{v} #X := by rw [← lift_two.{v, u}, lift_le]; exact two_of_not_subsingleton hx
  have hZ : 2 ≤ lift.{u} #Z := by rw [← lift_two.{u, v}, lift_le]; exact two_of_not_subsingleton hz
  exact .inr (.inr ((by norm_num : (4 : Cardinal) = 2 + 2).le.trans
    (add_le_add hX hZ)))

/-- A product of two nontrivial sets has at least four points. -/
theorem four_prod {Z : Type v} : Subsingleton X ∨ Subsingleton Z ∨ 4 ≤ #(X × Z) := by
  by_cases hx : Subsingleton X
  · exact .inl hx
  by_cases hz : Subsingleton Z
  · exact .inr (.inl hz)
  rw [mk_prod]
  have hX : 2 ≤ lift.{v} #X := by rw [← lift_two.{v, u}, lift_le]; exact two_of_not_subsingleton hx
  have hZ : 2 ≤ lift.{u} #Z := by rw [← lift_two.{u, v}, lift_le]; exact two_of_not_subsingleton hz
  exact .inr (.inr ((by norm_num : (4 : Cardinal) = 2 * 2).le.trans
    (mul_le_mul' hX hZ)))

/-- A two-point set has fewer than three elements. -/
theorem not_three (h : #X = 2) : ¬ 3 ≤ #X := by rw [h]; norm_num

/-- A three-point set has fewer than four elements. -/
theorem not_four (h : #X = 3) : ¬ 4 ≤ #X := by rw [h]; norm_num

/-- A four-element finite type has at least four elements. -/
theorem four_of_card [Fintype X] (h : Fintype.card X = 4) : 4 ≤ #X := by
  rw [mk_fintype, h]
  norm_num

/-- The three-point set has size three. -/
theorem fin_three : #(Fin 3) = 3 := by
  rw [mk_fin]
  norm_num

/-- A change of topology leaves the two points of the Boolean type intact. -/
theorem pair : #(WithTopology Bool ⊤) = 2 :=
  (mk_congr (WithTopology.equiv Bool ⊤)).trans mk_bool

/-- A change of topology leaves the three elements intact. -/
theorem triple : #(WithTopology (Fin 3) ⊤) = 3 := by
  rw [mk_congr (WithTopology.equiv (Fin 3) ⊤), mk_fin]
  norm_num

/-- Adjoining a point to a two-element set gives three elements. -/
theorem option_three (h : #X = 2) : #(Option X) = 3 := by
  rw [mk_option, h]
  norm_num

/-- Taking the sum of a singleton and a two-element set gives three elements. -/
theorem sum_three {Z : Type} (h : #Z = 2) : #(Unit ⊕ Z) = 3 := by
  rw [mk_sum, lift_id, lift_id, h]
  norm_num

end TopologyByExample.SmallCardinalities

end

end _Consolidated_007
