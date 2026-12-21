/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
import TopologyByExample.Spaces.CofiniteReal
import TopologyByExample.Spaces.ContinuumCube
import TopologyByExample.Spaces.RealDirectSum
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.TinyBundle028
import TopologyByExample.Theorems.WedgeAndTailProperties
import TopologyByExample.Operators.CoreProductTransfers
import TopologyByExample.Operators.ProductTransfers

/-!
# Compact intervals with a stalk at every point

The stalk duplicate of two intervals is a nonseparable compact Hausdorff space.
Projections onto the base and the individual stalks give first countability,
and paths along the base and the stalks give local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace Topology Set
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.IntervalStalkProducts

open FrontierMined StalkDuplicate

private abbrev D := StalkDuplicate I univ I 0
private abbrev Index := ↥(univ : Set I)

local instance : T2Space D := StalkDuplicate.t2Space
local instance : CompactSpace D := StalkDuplicate.compactSpace
local instance : CompletelyNormalSpace D := StalkDuplicate.completelyNormalSpace
local instance : PreconnectedSpace D := StalkDuplicate.preconnectedSpace
local instance : Nonempty D := StalkDuplicate.nonempty

private theorem on_stalk (w : D) :
    ∃ y : I, stalkEmb (p₀ := (0 : I)) (S := univ) ⟨proj w, trivial⟩ y = w := by
  rcases w with x | ⟨s, y⟩
  · exact ⟨0, stalkEmb_base _⟩
  exact ⟨y.val, stalkEmb_of_ne s y.property⟩

private def base (x : I) : D := Sum.inl x

private theorem base_cont : Continuous base := by
  refine continuous_def.mpr fun W hw ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hxu, hd⟩ := (StalkDuplicate.isOpen_iff _ |>.mp hw).2 x hx
  refine ⟨U, fun z hz ↦ ?_, hu, hxu⟩
  by_cases he : z = x
  · exact he.symm ▸ hx
  exact hd _ hz he (show base z ∈ proj ⁻¹' {z} from rfl)

private noncomputable def height (s : Index) : D → I
  | Sum.inl _ => 0
  | Sum.inr (t, y) => by classical exact if t = s then y.val else 0

private theorem height_eq (s t : Index) (y : I) :
    height s (stalkEmb t y) = if t = s then y else 0 := by
  by_cases h : y = 0
  · simp [h, height]
  rw [stalkEmb_of_ne t h]
  simp [height]

private theorem height_cont (s : Index) : Continuous (height s) := by
  refine continuous_def.mpr fun W hw ↦ (StalkDuplicate.isOpen_iff _).mpr ⟨?_, ?_⟩
  · intro t
    rw [← preimage_comp, show height s ∘ stalkEmb t =
      (fun y : I ↦ if t = s then y else 0) from funext (height_eq s t)]
    by_cases h : t = s
    · simp only [h, ↓reduceIte]; exact hw.preimage continuous_id
    simp only [h, ↓reduceIte]
    exact hw.preimage continuous_const
  intro x hx
  refine ⟨{z : I | z ≠ s.val ∨ x = s.val}, ?_, by tauto, ?_⟩
  · by_cases h : x = s.val
    · simp [h]
    simp only [h, or_false]
    exact (isClosed_singleton (x := s.val)).isOpen_compl
  intro z hz hzx w hwz
  have hne : z ≠ s.val := by
    rcases hz with h | h
    · exact h
    exact h ▸ hzx
  obtain ⟨y, hy⟩ := on_stalk w
  change height s w ∈ W
  have h : (⟨proj w, trivial⟩ : Index) ≠ s := fun e ↦
    hne ((show proj w = z from hwz).symm.trans (congrArg Subtype.val e))
  rw [← hy, height_eq, ite_eq_right h]
  exact hx

local instance : FirstCountableTopology D := by
  apply firstCountable_of_countablyCompact_of_gdeltaPoints
  intro w
  let s : Index := ⟨proj w, trivial⟩
  have e : ({w} : Set D) = proj ⁻¹' {proj w} ∩ height s ⁻¹' {height s w} := by
    ext v
    refine ⟨fun h ↦ by rw [mem_singleton_iff] at h; subst v; exact ⟨rfl, rfl⟩, ?_⟩
    rintro ⟨(h : proj v = proj w), (hh : height s v = height s w)⟩
    obtain ⟨y, hy⟩ := on_stalk v
    obtain ⟨z, hz⟩ := on_stalk w
    rw [h] at hy
    change stalkEmb s y = v at hy
    change stalkEmb s z = w at hz
    rw [← hy, ← hz, height_eq, height_eq, ite_eq_left rfl, ite_eq_left rfl] at hh
    exact (hy.symm.trans (by rw [hh, hz]) : v = w)
  rw [e]
  exact (isClosed_singleton.isGδ.preimage continuous_proj).inter
    (isClosed_singleton.isGδ.preimage (height_cont s))

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
local instance : PathConnectedSpace I :=
  isPathConnected_iff_pathConnectedSpace.mp ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)

local instance : LocallyPathConnectedSpace D := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun z G hg ↦
    (StalkDuplicate.isOpen_iff _).mpr ⟨?_, ?_⟩
  · intro s
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    change JoinedIn G z (stalkEmb s x) at hx
    refine ⟨pathComponentIn (stalkEmb s ⁻¹' G) x, ?_,
      (hg.preimage (continuous_stalkEmb s)).pathComponentIn _,
      mem_pathComponentIn_self hx.target_mem⟩
    intro y hy
    exact hx.trans (((show JoinedIn _ x y from hy).map
      (continuous_stalkEmb s).continuousOn).mono (image_preimage_subset _ _))
  intro x hx
  change JoinedIn G z (base x) at hx
  obtain ⟨U, hu, hxu, hd⟩ := (StalkDuplicate.isOpen_iff _ |>.mp hg).2 x hx.target_mem
  refine ⟨U ∩ pathComponentIn (base ⁻¹' G) x,
    hu.inter ((hg.preimage base_cont).pathComponentIn _),
    ⟨hxu, mem_pathComponentIn_self hx.target_mem⟩, ?_⟩
  intro u hu hne w hw
  have hzu := hx.trans (((show JoinedIn _ x u from hu.2).map base_cont.continuousOn).mono
    (image_preimage_subset _ _))
  obtain ⟨y, hy⟩ := on_stalk w
  rw [show proj w = u from hw] at hy
  let t : Index := ⟨u, trivial⟩
  have hj := (isPathConnected_univ (X := I)).joinedIn 0 (mem_univ _) y (mem_univ _)
  have hm := hj.map (continuous_stalkEmb (p₀ := (0 : I)) t).continuousOn
  change stalkEmb t y = w at hy
  rw [stalkEmb_base, hy] at hm
  apply hzu.trans (hm.mono _)
  rintro _ ⟨v, _, rfl⟩
  exact hd u hu.1 hne (proj_stalkEmb _ _)

local instance : PathConnectedSpace D :=
  pathConnectedSpace_iff_connectedSpace.mpr ⟨inferInstance⟩

private theorem non_ccc : ¬∀ S : Set (Set D),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  StalkDuplicate.not_ccc not_countable_univ (one_ne_zero : (1 : I) ≠ 0)

private theorem nonsep : ¬ SeparableSpace D :=
  fun _ ↦ non_ccc countableChainCondition_of_separableSpace

private theorem not_perfect : ¬ PerfectlyNormalSpace D := by
  intro h
  have : HereditarilyLindelofSpace D :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact non_ccc countableChainCondition_of_hereditarilyLindelofSpace

private abbrev R := ℕ → ℝ

private theorem not_sigma : ¬ SigmaCompactSpace R := by
  intro h
  have : NowhereLocallyCompactSpace R := PolishSpaces.realPower_nowhereLocallyCompact
  have he : IsEmpty R := PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty
  exact he.false 0

private theorem obstruction : ¬ CompletelyNormalSpace (D × R) := by
  refine not_completelyNormalSpace_prod_of_firstCountable not_perfect fun h ↦ ?_
  exact (not_subsingleton R) subsingleton_of_discreteTopology_of_preconnectedSpace

private theorem prod_nonsep {X : Type} [TopologicalSpace X] [Nonempty X] :
    ¬ SeparableSpace (D × X) :=
  fun _ ↦ nonsep (separableSpace_of_prod_left (Y := X))

/-- A compact factor supplies the nonseparability and obstructs complete normality. -/
public theorem op11727 : GeneralObstructionRowMUA11727 := by
  exact ⟨D × R, inferInstance, inferInstance, obstruction, inferInstance, inferInstance,
    inferInstance, prod_nonsep, inferInstance,
    fun h ↦ not_sigma (sigmaCompactSpace_prod_iff.mp h).2⟩

/-- The same product is regular. -/
public theorem op11708 : GeneralObstructionRowMUA11708 :=
  ⟨D × R, inferInstance, inferInstance, obstruction, inferInstance, inferInstance,
    inferInstance, prod_nonsep, inferInstance⟩

/-- In particular the product has closed points. -/
public theorem op11683 : GeneralObstructionRowMUA11683 :=
  ⟨D × R, inferInstance, inferInstance, obstruction, inferInstance, inferInstance,
    inferInstance, prod_nonsep, inferInstance⟩

open Solutions.Sweep30E2Wedges

/-- A wedge with the line preserves complete normality and loses sequential compactness. -/
public theorem op11697 : GeneralObstructionRowMUA11697 := by
  have : HasClosedPoint D := hasClosedPoint_of_t1Space
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have : ¬ SeqCompactSpace ℝ := by
    intro h
    have : CompactSpace ℝ := LindelofSpace.compactSpace
    exact noncompact_univ ℝ isCompact_univ
  have := nonsep
  refine ⟨ClosedPointWedge D ℝ, inferInstance, ?_⟩
  sweep30WedgeTac

private abbrev C := D × CofiniteTopology ℝ

local instance : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  CofiniteReal.locallyPathConnectedSpace
local instance : PathPreconnectedSpace (CofiniteTopology ℝ) := ⟨CofiniteReal.joined⟩

private theorem not_t2_prod {X : Type} [TopologicalSpace X] [Nonempty X] :
    ¬ T2Space (C × X) :=
  fun h ↦ CofiniteReal.not_t2Space (t2Space_prod_iff.mp (t2Space_prod_iff.mp h).1).2

private theorem not_sep_prod {X : Type} [TopologicalSpace X] [Nonempty X] :
    ¬ SeparableSpace (C × X) :=
  fun _ ↦ prod_nonsep (separableSpace_of_prod_left (X := C) (Y := X))

open CWComplexes

/-- The direct sum contributes a failure of weak local compactness. -/
public theorem op11731 : GeneralObstructionRowMUA11731 := by
  have : CWComplexSpace RealDirectSum := RealDirectSum.cwComplexSpace
  have : SeparableSpace RealDirectSum := RealDirectSum.separableSpace
  have : SigmaCompactSpace RealDirectSum := cw_separable_sigmaCompact
  have : LocallyPathConnectedSpace RealDirectSum := cw_locallyPathConnected
  have : ConnectedSpace RealDirectSum := RealDirectSum.connectedSpace
  have : PathConnectedSpace RealDirectSum := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  refine ⟨C × RealDirectSum, inferInstance, inferInstance, not_t2_prod, inferInstance,
    inferInstance, not_sep_prod, inferInstance, fun h ↦ ?_⟩
  have := (weaklyLocallyCompactSpace_prod_iff.mp h).2
  exact RealDirectSum.not_locallyCompactSpace inferInstance

/-- The continuum cube supplies compactness without sequential compactness. -/
public theorem op11732 : GeneralObstructionRowMUA11732 := by
  have := ContinuumCube.injectivelyPathConnectedSpace
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  exact ⟨C × ContinuumCube, inferInstance, inferInstance,
    fun h ↦ not_t2_prod (X := ContinuumCube) inferInstance,
    inferInstance, inferInstance, not_sep_prod, inferInstance,
    fun h ↦ ContinuumCube.not_seqCompactSpace
      (CoreProductTransfers.seqCompactSpace_prod_iff.mp h).2⟩

end TopologyByExample.OpenProblems.Resolved.IntervalStalkProducts
