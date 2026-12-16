/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

import Mathlib.Order.OrderIsoNat
import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Order.T5
import Mathlib.Topology.PartitionOfUnity
public import TopologyByExample.Cardinals.Basic
import TopologyByExample.Cardinals.Inequalities
import all TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Spaces.Polish.Bundle16
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.CompactHausdorff.Bundle10
public import TopologyByExample.Spaces.General.Bundle28
public import TopologyByExample.Spaces.Polish.Bundle13
public import TopologyByExample.Spaces.Polish.Bundle06
public import TopologyByExample.Spaces.Polish.Bundle11
public import TopologyByExample.Spaces.Polish.Bundle04
public import TopologyByExample.Spaces.Polish.Bundle09
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SetTheoretic.Bundle09
public import TopologyByExample.Spaces.RealAndMetric.Bundle12
public import TopologyByExample.Spaces.General.Bundle29
import all TopologyByExample.Spaces.General.Bundle29
public import TopologyByExample.Spaces.Polish.Bundle14
import TopologyByExample.Theorems.AlgebraicTopology.Bundle02
import all TopologyByExample.Theorems.CompactHausdorff.Bundle07
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
import all TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Compactness.Bundle08
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DomainTheory.Bundle01
import TopologyByExample.Theorems.DomainTheory.Bundle02
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
import all TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
import TopologyByExample.Theorems.HomeomorphismGroups.Bundle07
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle07
import TopologyByExample.Theorems.Polish.Bundle15
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Sapirovskii.Bundle01
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.Separation.Bundle05
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.General.Bundle22`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BridgeClassical
section _Consolidated_001

/-!
# Classical properties of the ultrafilter bridge trees

Every open set reaches arbitrarily high finite stages. The closed stages
therefore witness meagreness. A closed ultrafilter spine obstructs radiality
and sequentiality, while a finite row contains convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.UltrafilterCorkscrew TopologyByExample.BiconnectedBridge

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type} [TopologicalSpace B]

private def branch (n : ℕ) : BiconnectedBridge.Ord :=
  ⟨spine (.ofNat n),
    fun h ↦ UltrafilterNat.ofNat_ne_infty n (congrArg (fun t : Space ↦ t.val.2) h),
    fun _ h ↦ p_ne_q (congrArg (fun t : Space ↦ t.val.1) h)⟩

private theorem open_child {U : Set (BiconnectedBridgeTree B)} (hu : IsOpen U)
    (w : BiconnectedBridgeTree B) (hw : w ∈ U) : ∃ n, child w (branch n) ∈ U := by
  have ht := ((continuous_copy w).comp continuous_spine).continuousAt
    (x := UltrafilterNat.infty)
  have hz : (copy w ∘ spine) UltrafilterNat.infty ∈ U := by
    change copy w neg ∈ U
    rwa [copy_neg]
  obtain ⟨n,hn⟩ := ((ht.tendsto.comp UltrafilterNat.tendsto_ofNat_freeU).eventually
    (hu.eventually_mem hz)).exists
  exact ⟨n,copy_ord w (branch n) ▸ (show copy w (branch n).val ∈ U from hn)⟩

private theorem closed_stage (n : ℕ) :
    IsClosed {w : BiconnectedBridgeTree B | depth w ≤ n} := by
  apply isClosed_iff.mpr
  refine ⟨?_, fun w ↦ ?_⟩
  · simp [preimage, depth]
  by_cases h : w.depth < n
  · rw [eq_univ_of_forall (s := copy w ⁻¹' _) ?_]
    · exact isClosed_univ
    intro x
    rcases bridge_cases x with rfl | ⟨i,rfl⟩ | ⟨a,rfl⟩ <;>
      simp [depth, h.le, Nat.succ_le_of_lt h]
  apply isClosed_of_subset_ports
  intro x hx
  rcases bridge_cases x with rfl | ⟨i,rfl⟩ | ⟨a,rfl⟩
  · exact mem_insert _ _
  · exact mem_insert_of_mem _ (mem_range_self _)
  simp only [mem_preimage, copy_ord, mem_ofPred, depth] at hx
  exact (h hx).elim

/-- The finite stages are closed and nowhere dense. -/
theorem meagre : IsMeagre (univ : Set (BiconnectedBridgeTree B)) := by
  have hc : (univ : Set (BiconnectedBridgeTree B)) = ⋃ n : ℕ, {w | w.depth ≤ n} :=
    eq_univ_of_forall (fun w ↦ mem_iUnion.mpr ⟨w.depth, Nat.le_refl _⟩) |>.symm
  rw [hc]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  rw [IsNowhereDense, (closed_stage n).closure_eq]
  let U := interior {w : BiconnectedBridgeTree B | w.depth ≤ n}
  apply eq_empty_of_forall_notMem
  intro w hw
  have high (k : ℕ) : ∃ v ∈ U, k ≤ depth v := by
    induction k with
    | zero => exact ⟨w,hw,Nat.zero_le _⟩
    | succ k ih =>
      obtain ⟨v,hv,hk⟩ := ih
      obtain ⟨j,hj⟩ := open_child isOpen_interior v hv
      exact ⟨_,hj,Nat.succ_le_succ hk⟩
  obtain ⟨v,hv,hk⟩ := high (n+1)
  exact Nat.not_succ_le_self n (hk.trans (interior_subset hv))

private def spMap : SingleUltrafilter freeU ≃ₜ UltrafilterNat where
  toFun x := (SingleUltrafilter.equivOption freeU x).elim .infty .ofNat
  invFun
    | .infty => SingleUltrafilter.point freeU
    | .ofNat n => SingleUltrafilter.nat freeU n
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl
  continuous_toFun := continuous_def.mpr fun s hs ↦
    SingleUltrafilter.isOpen_iff.mpr (UltrafilterNat.isOpen_iff.mp hs)
  continuous_invFun := continuous_def.mpr fun s hs ↦
    UltrafilterNat.isOpen_iff.mpr (SingleUltrafilter.isOpen_iff.mp hs)

private theorem closed_spine : IsClosedEmbedding spine := by
  refine ⟨isEmbedding_spine,?_⟩
  have he : range spine = (fun x : Space ↦ x.val.1) ⁻¹' {p} := by
    ext z
    constructor
    · rintro ⟨a,rfl⟩
      rfl
    intro h
    exact ⟨z.val.2,Subtype.ext (Prod.ext (show z.val.1 = p from h).symm rfl)⟩
  rw [he]
  exact isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)

variable [T1Space B] [Nonempty B]

omit [Nonempty B] in
private theorem spine_embedding (b : B) :
    IsClosedEmbedding (copy (base b) ∘ spine ∘ spMap) :=
  (isClosedEmbedding_copy_base b).comp (closed_spine.comp spMap.isClosedEmbedding)

private theorem spine_discrete : SequentiallyDiscreteSpace (SingleUltrafilter freeU) := by
  have : T1Space (SingleUltrafilter freeU) := spMap.isEmbedding.t1Space
  have : AnticompactSpace (SingleUltrafilter freeU) := SingleUltrafilter.anticompactSpace
  exact AnticompactSpace.sequentiallyDiscreteSpace

/-- The closed ultrafilter spine is sequentially discrete but not discrete. -/
theorem not_sequential : ¬ SequentialSpace (BiconnectedBridgeTree B) := by
  intro h
  have := spine_discrete
  have := CompactHausdorff.sequentialSpace_of_isClosedEmbedding
    (spine_embedding (Classical.ofNonempty : B))
  have hc : IsClosed ({SingleUltrafilter.point freeU}ᶜ : Set (SingleUltrafilter freeU)) := by
    apply IsSeqClosed.isClosed
    intro f x hf ht
    obtain ⟨i,hi⟩ := (spine_discrete.eventually_eq_of_tendsto f x ht).exists
    exact hi ▸ hf i
  exact SingleUltrafilter.not_isOpen_singleton_point (isClosed_compl_iff.mp hc)

/-- Radiality on the countable spine would imply the Fréchet property. -/
theorem not_radial : ¬ RadialSpace (BiconnectedBridgeTree B) := by
  intro h
  have := spine_discrete
  have := CompactHausdorff.radialSpace_of_embedding
    (spine_embedding (Classical.ofNonempty : B)).isEmbedding
  have : CountablyTightSpace (SingleUltrafilter freeU) :=
    ⟨fun A x hx ↦ ⟨A,subset_rfl,to_countable _,hx⟩⟩
  have := CompactHausdorff.radial_countablyTight_frechetUrysohn (X := SingleUltrafilter freeU)
  have : DiscreteTopology (SingleUltrafilter freeU) := SequentiallyDiscreteSpace.discreteTopology
  exact SingleUltrafilter.not_isOpen_singleton_point (F := freeU) (isOpen_discrete _)

omit [T1Space B] in
/-- A single finite row already contains an injective convergent sequence. -/
theorem has_sequence : HasNontrivialConvergentSequence (BiconnectedBridgeTree B) := by
  have h : HasNontrivialConvergentSequence Z := by
    by_contra hn
    have := CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hn
    exact KnasterKuratowski.not_discreteTopology_params SequentiallyDiscreteSpace.discreteTopology
  obtain ⟨f,x,hi,ht⟩ := h.out
  let b : B := Classical.ofNonempty
  let g := copy (base b) ∘ slice 0
  have hg : Continuous g := (continuous_copy _).comp (continuous_slice _)
  exact ⟨g ∘ f,g x, (injective_copy_base b).comp ((isOpenEmbedding_slice 0).injective.comp hi),
    (hg.tendsto _).comp ht⟩

section Width

omit [T1Space B] [Nonempty B]

private theorem ordinary_large : 𝔠 ≤ #BiconnectedBridge.Ord := by
  have hz : #Z = 𝔠 :=
    (mk_congr KnasterKuratowski.paramsHomeomorph.toEquiv).symm.trans FanCardinality.punctured
  have hi : (univ : Set Z).Infinite := by
    apply aleph0_le_mk_set.mp
    rw [mk_univ,hz]
    exact aleph0_le_continuum
  let S := (univ : Set Z) \ {q}
  have hs : #S = 𝔠 := by
    rw [show S = Set.univ \ {q} from rfl, mk_sdiff_eq_left hi, mk_univ,hz]
    rw [mk_singleton,mk_univ,hz]
    exact one_lt_aleph0.trans aleph0_lt_continuum
  let f : S → BiconnectedBridge.Ord := fun z ↦
    ⟨slice 0 z.val,fun h ↦ UltrafilterNat.ofNat_ne_infty 0 (congrArg (fun a : Space ↦ a.val.2) h),
      fun _ h ↦ z.property.2 (congrArg (fun a : Space ↦ a.val.1) h)⟩
  have hf : Function.Injective f := by
    intro z w h
    exact Subtype.ext (congrArg (fun a : BiconnectedBridge.Ord ↦ a.val.val.1) h)
  exact hs ▸ mk_le_of_injective hf

private def label : BiconnectedBridgeTree B → Option BiconnectedBridge.Ord
  | apex _ | base _ => none
  | child w z => if w.depth = 0 then some z else label w

private def region (v : BiconnectedBridge.Ord) : Set (BiconnectedBridgeTree B) :=
  {w | 2 ≤ w.depth ∧ label w = some v}

private theorem open_region (v : BiconnectedBridge.Ord) : IsOpen (region (B := B) v) := by
  refine isOpen_iff.mpr ⟨?_,fun w ↦ ?_⟩
  · simp [region,preimage,depth]
  by_cases he : 0 < w.depth ∧ label w = some v
  · rw [← isClosed_compl_iff]
    apply isClosed_of_subset_ports
    intro x hx
    rcases bridge_cases x with rfl | ⟨n,rfl⟩ | ⟨a,rfl⟩
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ (mem_range_self _)
    apply False.elim
    apply hx
    rw [mem_preimage,copy_ord]
    exact ⟨Nat.succ_le_succ he.1, by simp [label,he.1.ne',he.2]⟩
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  apply False.elim
  apply he
  rcases mem_copy_preimage.mp hx with ⟨_,hw⟩ | ⟨n,_,hn⟩ | ⟨a,_,ha⟩
  · exact ⟨lt_of_lt_of_le (by decide : 0 < 2) hw.1, hw.2⟩
  · exact (Nat.not_succ_le_zero _ hn.1).elim
  have hp : 0 < w.depth := Nat.le_of_succ_le_succ ha.1
  exact ⟨hp,by simpa [label,hp.ne'] using ha.2⟩

private def mark (v : BiconnectedBridge.Ord) : BiconnectedBridgeTree B :=
  child (child (apex 0) v) (branch 0)

omit [TopologicalSpace B] in
private theorem mark_mem (v : BiconnectedBridge.Ord) : mark (B := B) v ∈ region v :=
  ⟨Nat.le_refl 2,rfl⟩

/-- There are continuum many disjoint nonempty open subtrees. -/
theorem not_ccc : ¬ ∀ S : Set (Set (BiconnectedBridgeTree B)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hc := h (range (region (B := B))) (by
    rintro _ ⟨v,rfl⟩
    exact ⟨open_region v,mark v,mark_mem v⟩) (by
    rintro _ ⟨v,rfl⟩ _ ⟨u,rfl⟩ hn
    exact disjoint_left.mpr fun _ hx hy ↦
      hn (congrArg _ (Option.some.inj (hx.2.symm.trans hy.2))))
  have hi : Function.Injective (region (B := B)) := by
    intro v u he
    have hm : mark (B := B) v ∈ region u := he ▸ mark_mem v
    exact Option.some.inj ((mark_mem (B := B) v).2.symm.trans hm.2)
  have : Countable BiconnectedBridge.Ord := by
    have := hc.to_subtype
    exact (Equiv.ofInjective _ hi).injective.countable
  exact aleph0_lt_continuum.not_ge (ordinary_large.trans mk_le_aleph0)

private theorem closed_marks (S : Set (BiconnectedBridgeTree B)) (hs : S ⊆ range mark) :
    IsClosed S := by
  refine isClosed_iff.mpr ⟨?_, fun w ↦ ?_⟩
  · rw [eq_empty_of_forall_notMem (s := base ⁻¹' S) ?_]
    · exact isClosed_empty
    intro b hb
    obtain ⟨v,hv⟩ := hs hb
    cases hv
  have hf : copy w ⁻¹' S ⊆ ({neg,(branch 0).val} : Set Space) := by
    intro x hx
    rcases mem_copy_preimage.mp hx with ⟨rfl,_⟩ | ⟨n,_,hn⟩ | ⟨a,rfl,ha⟩
    · exact Or.inl rfl
    · obtain ⟨v,hv⟩ := hs hn
      cases hv
    obtain ⟨v,hv⟩ := hs ha
    exact Or.inr (congrArg Subtype.val (child.inj hv).2.symm)
  exact ((finite_singleton _).insert _ |>.subset hf).isClosed

/-- Mark one child for each of continuum many distinct parents. -/
theorem closed_discrete :
    ∃ s : Set (BiconnectedBridgeTree B), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨range mark, closed_marks _ subset_rfl, ?_, ?_⟩
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨v,rfl⟩
    refine ⟨region v,open_region v,Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨mark_mem v,mem_range_self _⟩)⟩
    rintro _ ⟨hv,u,rfl⟩
    have he : u = v := Option.some.inj ((mark_mem (B := B) u).2.symm.trans hv.2)
    exact congrArg _ he
  · have hi : Function.Injective (mark (B := B)) :=
      fun _ _ he ↦ (child.inj (child.inj he).1).2
    exact ordinary_large.trans_eq (mk_congr (Equiv.ofInjective _ hi))

end Width

omit [T1Space B] [Nonempty B] in
/-- The countably many common apexes form a dispersion set. -/
theorem countable_dispersion [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (BiconnectedBridgeTree B) :=
  ⟨_, (countable_univ.image apex), isTotallyDisconnected_compl_apex (D := Set.univ) univ_mem⟩

private theorem tight_bridge : CountablyTightSpace Space := by
  refine ⟨fun A x hx ↦ ?_⟩
  choose C hc hs hd using fun n ↦ exists_countable_dense_subset (slice n ⁻¹' A)
  let D := (A ∩ {neg}) ∪ ⋃ n, slice n '' C n
  refine ⟨D, union_subset inter_subset_left (iUnion_subset fun n ↦ image_subset_iff.mpr (hs n)),
    ((countable_singleton neg).mono inter_subset_right).union
      (countable_iUnion fun n ↦ (hc n).image _), ?_⟩
  refine closure_minimal (s := A) ?_ isClosed_closure hx
  intro a ha
  rcases eq_neg_or_slice a with rfl | ⟨n,z,rfl⟩
  · exact subset_closure (Or.inl ⟨ha,rfl⟩)
  exact closure_mono ((subset_iUnion (fun n ↦ slice n '' C n) n).trans subset_union_right)
    (image_closure_subset_closure_image (continuous_slice n) (mem_image_of_mem _ (hd n ha)))

omit [T1Space B] [Nonempty B] in
/-- The bridge tree over a countably tight starting space is countably tight. -/
theorem tight [CountablyTightSpace B] : CountablyTightSpace (BiconnectedBridgeTree B) := by
  refine ⟨fun A x hx ↦ ?_⟩
  let D := {y | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  have hA : A ⊆ D := fun y hy ↦
    ⟨{y},singleton_subset_iff.mpr hy,countable_singleton _,subset_closure rfl⟩
  have pull {Y : Type} [TopologicalSpace Y] [h : CountablyTightSpace Y]
      {f : Y → BiconnectedBridgeTree B} (hf : Continuous f) : IsClosed (f ⁻¹' D) := by
    apply isClosed_of_closure_subset
    intro y hy
    obtain ⟨T,ht,hc,hcl⟩ := h.out _ _ hy
    have : Countable T := hc.to_subtype
    choose C hs hn hd using fun t : T ↦ (show f t ∈ D from ht t.property)
    refine ⟨⋃ t, C t,iUnion_subset hs,countable_iUnion hn,?_⟩
    change y ∈ f ⁻¹' closure (⋃ t, C t)
    exact closure_minimal (fun t ht' ↦
      closure_mono (subset_iUnion C ⟨t,ht'⟩) (hd ⟨t,ht'⟩)) (isClosed_closure.preimage hf) hcl
  let := tight_bridge
  exact closure_minimal hA
    (isClosed_iff.mpr ⟨pull continuous_base,fun w ↦ pull (continuous_copy w)⟩) hx

omit [T1Space B] [Nonempty B] in
/-- A first-countable starting space suffices for countable tightness. -/
theorem tight_of_first [FirstCountableTopology B] :
    CountablyTightSpace (BiconnectedBridgeTree B) := by
  let : CountablyTightSpace B := CompactHausdorff.sequential_countablyTight
  exact tight

end TopologyByExample.BiconnectedBridgeTree

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BridgeClassicalProfiles
section _Consolidated_002

/-!
# Cardinality and tightness of classical bridge trees

The tree is coded by a starting vertex followed by a finite list of ordinary
bridge parameters. A horizontal copy of the closed ordinal interval in the
starting space obstructs countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BridgeProfiles

variable {B : Type}

private theorem prod_le {X Y : Type} (hx : #X ≤ 𝔠) (hy : #Y ≤ 𝔠) : #(X × Y) ≤ 𝔠 := by
  rw [mk_prod,lift_id,lift_id]
  exact (mul_le_mul' hx hy).trans_eq continuum_mul_self

private theorem sum_le {X Y : Type} (hx : #X ≤ 𝔠) (hy : #Y ≤ 𝔠) : #(X ⊕ Y) ≤ 𝔠 := by
  rw [mk_sum,lift_id,lift_id]
  exact (add_le_add hx hy).trans_eq (Cardinal.add_eq_self aleph0_le_continuum)

private theorem small {X : Type} [Countable X] : #X ≤ 𝔠 :=
  mk_le_aleph0.trans aleph0_le_continuum

private theorem ord_le : #BiconnectedBridge.Ord ≤ 𝔠 := by
  have hz : #BiconnectedBridge.Z = 𝔠 :=
    (mk_congr KnasterKuratowski.paramsHomeomorph.toEquiv).symm.trans FanCardinality.punctured
  have hc : Countable UltrafilterCorkscrew.UltrafilterNat :=
    (show Function.Injective (fun x : UltrafilterCorkscrew.UltrafilterNat ↦
      match x with
      | .infty => none
      | .ofNat n => some n) from by rintro (_|_) (_|_) h <;> simp_all).countable
  exact (mk_subtype_le _).trans ((mk_subtype_le _).trans (prod_le hz.le small))

open BiconnectedBridgeTree in
private theorem tree_card [TopologicalSpace B] (hB : #B ≤ 𝔠) : #(BiconnectedBridgeTree B) = 𝔠 := by
  let f : (ℕ ⊕ B) × List BiconnectedBridge.Ord → BiconnectedBridgeTree B :=
    fun ⟨v,l⟩ ↦ l.foldr (fun a w ↦ child w a) (v.elim apex base)
  have hf : Function.Surjective f := by
    intro w
    induction w with
    | apex n => exact ⟨(.inl n, []),rfl⟩
    | base b => exact ⟨(.inr b, []),rfl⟩
    | child w a ih =>
      obtain ⟨⟨v,l⟩,rfl⟩ := ih
      exact ⟨(v,a :: l),rfl⟩
  refine le_antisymm ((mk_le_of_surjective hf).trans (prod_le (sum_le small hB)
    ((mk_list_le_max _).trans (max_le aleph0_le_continuum ord_le)))) ?_
  obtain ⟨s,_,_,hs⟩ := closed_discrete (B := B)
  exact hs.trans (mk_set_le _)

private theorem omega_le : #OmegaOne ≤ 𝔠 :=
  OrdinalCardinalities.omegaOne.le.trans aleph_one_le_continuum

private theorem closed_le : #(OnePoint OmegaOne) ≤ 𝔠 := by
  change #(Option OmegaOne) ≤ 𝔠
  rw [mk_option]
  exact (add_le_add omega_le (one_le_aleph0.trans aleph0_le_continuum)).trans_eq
    (Cardinal.add_eq_self aleph0_le_continuum)

private theorem plank_le : #(OnePoint OmegaOne × OnePoint ℕ) ≤ 𝔠 :=
  prod_le closed_le (small (X := Option ℕ))

private theorem balogh_le : #Balogh.Space ≤ 𝔠 := by
  let f : Balogh.Space → Set ℕ × ℕ := fun b ↦ (b.index,b.height)
  have hi : Function.Injective f := by rintro ⟨i,n⟩ ⟨j,m⟩ h; simpa [f] using h
  exact (mk_le_of_injective hi).trans (prod_le (by simp) small)

private theorem deleted_le : #DeletedTychonoffPlank ≤ 𝔠 :=
  OrdinalCardinalities.deletedTychonoff.le.trans aleph_one_le_continuum

private theorem cork_le : #TychonoffCorkscrew.Space ≤ 𝔠 :=
  TychonoffCorkscrew.cardinality.le.trans aleph_one_le_continuum

private theorem deleted_cork_le : #DeletedTychonoffCorkscrew.Space ≤ 𝔠 :=
  DeletedTychonoffCorkscrew.cardinality.le.trans aleph_one_le_continuum

theorem BingH.not_power : ¬ #BingH ≤ 2 ^ 𝔠 := fun h ↦
  BingExampleH.not_cardinality_atMost
    ((mk_le_of_injective BiconnectedBridgeTree.base_injective).trans h)

private theorem not_tight [TopologicalSpace B] {f : OnePoint OmegaOne → B}
    (he : IsEmbedding f) : ¬ CountablyTightSpace B := by
  intro h
  have hc := CompactHausdorff.countablyTightSpace_of_embedding he
  let i : OmegaOne → OnePoint OmegaOne := OnePoint.some
  have hm : OnePoint.infty ∈ closure (range i) := by
    apply mem_closure_iff.mpr
    intro U hu hx
    by_contra hn
    have e : (OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' Uᶜ = Set.univ :=
      eq_univ_of_forall fun a ha ↦ hn ⟨i a,ha,mem_range_self a⟩
    exact OmegaOne.not_compactSpace ⟨e ▸ ((OnePoint.isOpen_iff_of_mem hx).mp hu).2⟩
  obtain ⟨C,hs,ht,hx⟩ := hc.out _ _ hm
  obtain ⟨β,hβ⟩ := OmegaOne.bddAbove_of_countable (ht.preimage OnePoint.coe_injective)
  have ho := ((OmegaOne.isCompact_Iic β).image OnePoint.continuous_coe).isClosed.isOpen_compl
  obtain ⟨z,hz,hzc⟩ := mem_closure_iff.mp hx _ ho (by
    rintro ⟨a,_,ha⟩
    exact OnePoint.coe_ne_infty a ha)
  obtain ⟨a,rfl⟩ := hs hzc
  exact hz ⟨a,hβ hzc,rfl⟩

private theorem plank : IsEmbedding
    (fun a : OnePoint OmegaOne ↦ (a,((0 : ℕ) : OnePoint ℕ))) :=
  IsEmbedding.of_leftInverse (fun _ ↦ rfl) continuous_fst (continuous_id.prodMk continuous_const)

private theorem deleted : IsEmbedding (fun a ↦ DeletedTychonoffPlank.mkNat a 0) :=
  IsEmbedding.of_leftInverse (fun _ ↦ rfl) (continuous_fst.comp continuous_subtypeVal)
    (DeletedTychonoffPlank.continuous_mkNat 0)

attribute [local instance] TychonoffCorkscrew.scatteredSpace
  DeletedTychonoffCorkscrew.totallySeparatedSpace

theorem Corkscrew.treeCard : #Corkscrew = 𝔠 :=
  tree_card cork_le

theorem Corkscrew.not_tightness : ¬ CountablyTightSpace Corkscrew :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    ((TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted))

theorem Corkscrew.dispersion : HasCountableDispersionSet Corkscrew :=
  BiconnectedBridgeTree.countable_dispersion

theorem CorkscrewBalogh.treeCard : #CorkscrewBalogh = 𝔠 :=
  tree_card (sum_le cork_le balogh_le)

theorem CorkscrewBalogh.not_tightness : ¬ CountablyTightSpace CorkscrewBalogh :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    (IsEmbedding.inl.comp ((TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted)))

theorem CorkscrewBalogh.dispersion : HasCountableDispersionSet CorkscrewBalogh :=
  BiconnectedBridgeTree.countable_dispersion

theorem DeletedCorkscrew.treeCard : #DeletedCorkscrew = 𝔠 :=
  tree_card deleted_cork_le

theorem DeletedCorkscrew.not_tightness : ¬ CountablyTightSpace DeletedCorkscrew :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted))

theorem DeletedCorkscrew.dispersion : HasCountableDispersionSet DeletedCorkscrew :=
  BiconnectedBridgeTree.countable_dispersion

theorem DeletedCorkscrewBalogh.treeCard : #DeletedCorkscrewBalogh = 𝔠 :=
  tree_card (sum_le deleted_cork_le balogh_le)

theorem DeletedCorkscrewBalogh.not_tightness : ¬ CountablyTightSpace DeletedCorkscrewBalogh :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    (IsEmbedding.inl.comp ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp
      deleted)))

theorem DeletedCorkscrewBalogh.dispersion : HasCountableDispersionSet DeletedCorkscrewBalogh :=
  BiconnectedBridgeTree.countable_dispersion

theorem DeletedPlank.treeCard : #DeletedPlank = 𝔠 :=
  tree_card deleted_le

theorem DeletedPlank.not_tightness : ¬ CountablyTightSpace DeletedPlank :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    deleted)

theorem DeletedPlankBalogh.treeCard : #DeletedPlankBalogh = 𝔠 :=
  tree_card (sum_le deleted_le balogh_le)

theorem DeletedPlankBalogh.not_tightness : ¬ CountablyTightSpace DeletedPlankBalogh :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    (IsEmbedding.inl.comp deleted))

theorem Plank.treeCard : #Plank = 𝔠 :=
  tree_card plank_le

theorem Plank.not_tightness : ¬ CountablyTightSpace Plank :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    plank)

theorem PlankBalogh.treeCard : #PlankBalogh = 𝔠 :=
  tree_card (sum_le plank_le balogh_le)

theorem PlankBalogh.not_tightness : ¬ CountablyTightSpace PlankBalogh :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    (IsEmbedding.inl.comp plank))

theorem ClosedOrdinal.treeCard : #ClosedOrdinal = 𝔠 :=
  tree_card closed_le

theorem ClosedOrdinal.not_tightness : ¬ CountablyTightSpace ClosedOrdinal :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    IsEmbedding.id)

theorem PlankOrdinal.treeCard : #PlankOrdinal = 𝔠 :=
  tree_card (sum_le plank_le omega_le)

theorem PlankOrdinal.not_tightness : ¬ CountablyTightSpace PlankOrdinal :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    (IsEmbedding.inl.comp plank))

theorem BaloghOnly.treeCard : #BaloghOnly = 𝔠 :=
  tree_card balogh_le

theorem OrdinalSeed.treeCard : #OrdinalSeed = 𝔠 :=
  tree_card omega_le

theorem Point.treeCard : #Point = 𝔠 :=
  tree_card small

end TopologyByExample.BridgeProfiles

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.BouquetClassicalProfiles
section _Consolidated_003

/-!
# Size and tightness for bouquets over particular index spaces

The closed embedding of the base transports the obstruction to countable
tightness from the closed ordinal interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.BouquetClassical

open KnasterDowkerBouquet BridgeProfiles OrdinalCombinatorics

local instance : Nonempty NonUrysohn := ⟨NonUrysohn.pole false⟩

private theorem size {D : Type} [Nonempty D] (h : #D ≤ 𝔠) :
    #(KnasterDowkerBouquet D) = 𝔠 := card.trans (max_eq_right h)

theorem omega_card : #KnasterOmegaOneBouquet = 𝔠 := size omega_le

theorem closed_card : #KnasterOmegaOnePlusOneBouquet = 𝔠 := size closed_le

theorem plank_card : #KnasterTychonoffPlankBouquet = 𝔠 := size plank_le

theorem sum_card : #KnasterOmegaOneTychonoffBouquet = 𝔠 :=
  size (sum_le omega_le plank_le)

theorem deleted_card : #KnasterDeletedPlankBouquet = 𝔠 := size deleted_le

theorem cork_card : #KnasterTychonoffCorkscrewBouquet = 𝔠 := size cork_le

theorem deleted_cork_card : #KnasterDeletedCorkscrewBouquet = 𝔠 := size deleted_cork_le

theorem non_card : #KnasterNonUrysohnBouquet = 𝔠 := size small

theorem balogh_card : #Balogh.Bouquet = 𝔠 := size balogh_le

theorem nyikos_card (h : Diamond) : #(KnasterNyikosBouquet h) = 𝔠 :=
  size (NyikosDowker.cardinal_space_continuum h).le

theorem rudin_card : #KnasterRudinBouquet = #RudinDowker.Space :=
  card.trans (max_eq_left RudinDowker.continuum_le_cardinal)

theorem closed_not_tight : ¬ CountablyTightSpace KnasterOmegaOnePlusOneBouquet :=
  not_tight isClosedEmbedding_base.isEmbedding

theorem plank_not_tight : ¬ CountablyTightSpace KnasterTychonoffPlankBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp plank)

theorem sum_not_tight : ¬ CountablyTightSpace KnasterOmegaOneTychonoffBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp (IsEmbedding.inr.comp plank))

theorem deleted_not_tight : ¬ CountablyTightSpace KnasterDeletedPlankBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp deleted)

theorem cork_not_tight : ¬ CountablyTightSpace KnasterTychonoffCorkscrewBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp
    ((TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted))

theorem deleted_cork_not_tight : ¬ CountablyTightSpace KnasterDeletedCorkscrewBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp
    ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted))

theorem balogh_large : 𝔠 ≤ #Balogh.Space := by
  let f : Set ℕ → Balogh.Space := fun s ↦ ⟨s,0⟩
  rw [← mk_set_nat]
  exact mk_le_of_injective (f := f) fun _ _ h ↦ congrArg (fun x : Balogh.Space ↦ x.index) h

theorem omega_un : Uncountable OmegaOne :=
  aleph0_lt_mk_iff.mp (by rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one)

theorem closed_un : Uncountable (OnePoint OmegaOne) := by
  have := omega_un
  exact OnePoint.coe_injective.uncountable

theorem plank_un : Uncountable (OnePoint OmegaOne × OnePoint ℕ) := by
  have := closed_un
  exact plank.injective.uncountable

theorem sum_un : Uncountable OmegaOneSumTychonoffPlank := by
  have := omega_un
  exact Function.Injective.uncountable Sum.inl_injective

theorem deleted_un : Uncountable DeletedTychonoffPlank := by
  have := closed_un
  exact deleted.injective.uncountable

theorem cork_un : Uncountable TychonoffCorkscrew.Space := by
  have := deleted_un
  exact (TychonoffCorkscrew.closedEmbedding_chart 0).injective.uncountable

theorem deleted_cork_un : Uncountable DeletedTychonoffCorkscrew.Space := by
  have := deleted_un
  exact (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).injective.uncountable

theorem balogh_un : Uncountable Balogh.Space :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le balogh_large)

theorem rudin_un : Uncountable RudinDowker.Space :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le RudinDowker.continuum_le_cardinal)

theorem nyikos_un (h : Diamond) : Uncountable (NyikosDowker.Space h) :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le
    (NyikosDowker.cardinal_space_continuum h).ge)


theorem non_baire : BaireSpace KnasterNonUrysohnBouquet := baire

theorem non_sequence : HasNontrivialConvergentSequence KnasterNonUrysohnBouquet := sequence

theorem rudin_not_tight : ¬ CountablyTightSpace KnasterRudinBouquet := by
  intro h
  have hc := CompactHausdorff.countablyTightSpace_of_embedding
    (KnasterDowkerBouquet.isClosedEmbedding_base (D := RudinDowker.Space)).isEmbedding
  have : DiscreteTopology RudinDowker.Space := PSpace.discrete_of_countablyTight
  exact RudinDowker.not_countablyParacompactSpace inferInstance

theorem non_dim : CountableDimensionalSpace KnasterNonUrysohnBouquet := by
  have : CountableDimensionalSpace NonUrysohn := countableDimensionalSpace_of_countable
  exact dim

theorem jones_dim {Y : Type*} [TopologicalSpace Y] [ZeroDimensionalSpace Y]
    (d : DoubleJones.Data Y) : CountableDimensionalSpace (DoubleJones.Space d) := by
  let G : Bool ⊕ ℤ → Set (DoubleJones.Space d)
    | .inl false => {.neg}
    | .inl true => {.pos}
    | .inr n => range (d.chart n)
  have hz : ∀ i, ZeroDimensionalSpace (G i) := by
    rintro ((_ | _)|n)
    · exact inferInstanceAs (ZeroDimensionalSpace ({.neg} : Set (DoubleJones.Space d)))
    · exact inferInstanceAs (ZeroDimensionalSpace ({.pos} : Set (DoubleJones.Space d)))
    exact (Homeomorph.zeroDimensionalSpace_iff
      (d.closedEmbedding_chart n).isEmbedding.toHomeomorph).mp inferInstance
  obtain ⟨e,he⟩ := exists_surjective_nat (Bool ⊕ ℤ)
  refine ⟨G ∘ e,eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_,fun n ↦ hz _⟩
  obtain ⟨z,rfl⟩ := d.surjective_quotient x
  obtain ⟨i,hi⟩ : ∃ i, d.quotient z ∈ G i := by
    cases z with
    | neg => exact ⟨.inl false,rfl⟩
    | pos => exact ⟨.inl true,rfl⟩
    | layer n y => exact ⟨.inr n,y,rfl⟩
  obtain ⟨n,rfl⟩ := he i
  exact ⟨n,hi⟩

theorem cork_dim : CountableDimensionalSpace TychonoffCorkscrew.Space :=
  jones_dim TychonoffCorkscrew.gluing

theorem deleted_cork_dim : CountableDimensionalSpace DeletedTychonoffCorkscrew.Space := by
  have := cork_dim
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

theorem cork_bouquet_dim : CountableDimensionalSpace KnasterTychonoffCorkscrewBouquet := by
  have := cork_dim
  exact dim

theorem deleted_cork_bouquet_dim :
    CountableDimensionalSpace KnasterDeletedCorkscrewBouquet := by
  have := deleted_cork_dim
  exact dim

open TopologicalSpace in
theorem second {D : Type} [TopologicalSpace D] [FirstCountableTopology D] [Countable D] :
    SecondCountableTopology (KnasterDowkerBouquet D) := by
  have : FirstCountableTopology (KnasterDowkerBouquet D) := first
  choose V hv hb using fun x : KnasterDowkerBouquet D ↦
    (nhds_basis_opens x).exists_antitone_subbasis
  let s := insert apex (range (base (D := D)))
  let B := (⋃ x ∈ s, range (V x)) ∪
    (⋃ d : D, (fun U ↦ petal d '' U) '' countableBasis KInner)
  have hc : B.Countable := (((countable_range _).insert _).biUnion fun _ _ ↦
    countable_range _).union (countable_iUnion fun _ ↦ (countable_countableBasis _).image _)
  suffices h : IsTopologicalBasis B from h.secondCountableTopology hc
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro U (h|h)
    · obtain ⟨x,_,n,rfl⟩ := mem_iUnion₂.mp h
      exact (hv x n).2
    obtain ⟨d,V,hV,rfl⟩ := mem_iUnion.mp h
    exact (isOpenEmbedding_petal d).isOpenMap _ (isOpen_of_mem_countableBasis hV)
  intro x U hx hu
  by_cases hs : x ∈ s
  · obtain ⟨n,_,hn⟩ := (hb x).toHasBasis.mem_iff.mp (hu.mem_nhds hx)
    exact ⟨V x n,.inl (mem_iUnion₂.mpr ⟨x,hs,mem_range_self _⟩),(hv x n).1,hn⟩
  cases x with
  | apex => exact (hs (mem_insert _ _)).elim
  | base d => exact (hs (mem_insert_of_mem _ (mem_range_self _))).elim
  | petal d z =>
    obtain ⟨W,hw,hz,he⟩ := (isBasis_countableBasis KInner).isOpen_iff.mp
      (hu.preimage (continuous_petal d)) z hx
    exact ⟨_,.inr (mem_iUnion.mpr ⟨d,W,hw,rfl⟩),mem_image_of_mem _ hz,image_subset_iff.mpr he⟩

private theorem obstruct {D : Type} [TopologicalSpace D] {f : OnePoint OmegaOne → D}
    (he : IsEmbedding f) : ¬ RadialSpace (KnasterDowkerBouquet D) :=
  fun _ ↦ not_tight he tight_of_radial

theorem closed_not_radial : ¬ RadialSpace KnasterOmegaOnePlusOneBouquet :=
  obstruct IsEmbedding.id

theorem plank_not_radial : ¬ RadialSpace KnasterTychonoffPlankBouquet :=
  obstruct plank

theorem sum_not_radial : ¬ RadialSpace KnasterOmegaOneTychonoffBouquet :=
  obstruct (IsEmbedding.inr.comp plank)

theorem deleted_not_radial : ¬ RadialSpace KnasterDeletedPlankBouquet :=
  obstruct deleted

theorem cork_not_radial : ¬ RadialSpace KnasterTychonoffCorkscrewBouquet :=
  obstruct ((TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted)

theorem deleted_cork_not_radial : ¬ RadialSpace KnasterDeletedCorkscrewBouquet :=
  obstruct ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted)

theorem rudin_not_radial : ¬ RadialSpace KnasterRudinBouquet := by
  intro h
  have : CountablyTightSpace RudinDowker.Space := tight_of_radial
  have : DiscreteTopology RudinDowker.Space := PSpace.discrete_of_countablyTight
  exact RudinDowker.not_countablyParacompactSpace inferInstance

end TopologyByExample.BouquetClassical

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ChoquetPairs
section _Consolidated_004

/-!
# The strong Choquet game on scattered and countable spaces

On a scattered space the second player can force a decrease in rank at
each change of marked point. On a countable T₁ space the first player can
use a dense-in-itself subspace to avoid every possible outcome.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

section Countability

variable {X : Type*} [TopologicalSpace X]

/-- The singleton partition of a countable T₁ space has closed fibres. -/
theorem RadialMore.subsingleton_of_countable_sigmaConnected [Countable X] [T1Space X]
    [h : RadialMore.SigmaConnected X] : Subsingleton X := by
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat X
  refine ⟨fun x y ↦ hf (h.out f (fun n ↦ ?_) x y)⟩
  exact (Set.Subsingleton.finite (fun a ha b hb ↦
    hf ((show f a = n from ha).trans (show f b = n from hb).symm))).isClosed

/-- Intersect with a countable neighbourhood of the closure point. -/
theorem LocallyCountableSpace.countablyTight [h : LocallyCountableSpace X] :
    CountablyTightSpace X := by
  constructor
  intro A x hx
  obtain ⟨U, hu, hc⟩ := h.out x
  refine ⟨A ∩ U, inter_subset_left, hc.mono inter_subset_right, mem_closure_iff_nhds.mpr ?_⟩
  intro V hv
  obtain ⟨y, ⟨hy, hy'⟩, ha⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hv hu)
  exact ⟨y, hy, ha, hy'⟩

/-- Interchanging the points reverses the specialization. -/
theorem BihomogeneousSpace.r0 [h : BihomogeneousSpace X] : R0Space X := by
  refine ⟨⟨fun x y hxy ↦ ?_⟩⟩
  obtain ⟨e, hx, hy⟩ := h.out x y
  simpa [hx, hy] using hxy.map e.continuous

end Countability

namespace StronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

/-- Respond at each marked point by isolating it among points of at least its rank. -/
theorem of_scattered [ScatteredSpace X] : StronglyChoquetSpace X := by
  choose rank hmem hisol using exists_isolated_derivative_stage (X := X)
  refine tactic (fun _ x _ V ↦ ∀ y ∈ V, y ≠ x → rank y < rank x)
    (fun _ x U hu ↦ ?_) (fun x U hu ha hr ↦ ?_)
  · have hi := hisol x
    rw [accPt_iff_nhds] at hi
    push Not at hi
    obtain ⟨V, hv, he⟩ := hi
    refine ⟨_, inter_mem hu hv, inter_subset_left, fun y hy hn ↦ ?_⟩
    by_contra hlt
    have hym := iteratedDerivedSet_antitone (univ : Set X) (le_of_not_gt hlt) (hmem y)
    exact hn (he y ⟨hy.2, hym⟩)
  obtain ⟨_, ⟨n, rfl⟩, hmin⟩ := wellFounded_lt.has_min (range (rank ∘ x))
    (range_nonempty _)
  refine ⟨x n, fun m ↦ ?_⟩
  rcases le_or_gt m n with h | h
  · exact ha h (mem_of_mem_nhds (hu n))
  obtain ⟨V, _, _, hs, hv⟩ := hr n
  have hm : x m ∈ U m := mem_of_mem_nhds (hu m)
  have he : x m = x n := by
    by_contra hn
    exact hmin _ (mem_range_self m) (hs _ (hv (ha h hm)) hn)
  exact he ▸ hm

/-- Enumerate the space and play in a subspace without isolated points,
excluding one more point at each turn. -/
theorem scattered_of_countable [h : StronglyChoquetSpace X] [T1Space X] [Countable X] :
    ScatteredSpace X := by
  classical
  apply scatteredSpace_iff_exists_isolated.mpr
  intro s hs
  by_contra! hn
  let : Nonempty X := hs.to_subtype.map Subtype.val
  obtain ⟨a, ha⟩ := exists_surjective_nat X
  obtain ⟨V, hv, hw⟩ := h.out
  let B (n : ℕ) (t : Fin n → X × Set X) : Set X :=
    match n with
    | 0 => univ
    | n + 1 => if (t (Fin.last n)).2 ∈ 𝓝 (t (Fin.last n)).1 ∧ (t (Fin.last n)).1 ∈ s then
        V n (t ∘ Fin.castSucc) (t (Fin.last n)) else univ
  have hb (n : ℕ) (t : Fin n → X × Set X) : ∃ x ∈ s, B n t ∈ 𝓝 x := by
    obtain ⟨x, hx⟩ := hs
    cases n with
    | zero => exact ⟨x, hx, univ_mem⟩
    | succ n =>
      simp only [B]
      split
      · rename_i hp
        exact ⟨_, hp.2, (hv _ _ _ hp.1).1⟩
      exact ⟨x, hx, univ_mem⟩
  obtain ⟨p, hp⟩ := WSpace.play (fun n t ↦ {p : X × Set X |
      (p.2 ∈ 𝓝 p.1 ∧ p.1 ∈ s) ∧ a n ∉ p.2 ∧ p.2 ⊆ B n t}) (fun n t ↦ by
    obtain ⟨x, hx, hh⟩ := hb n t
    have ho : IsOpen (interior (B n t)) := isOpen_interior
    have hi := mem_interior_iff_mem_nhds.mpr hh
    have he : ∃ y ∈ s, y ∈ interior (B n t) ∧ y ≠ a n := by
      by_cases h : x = a n
      · obtain ⟨y, hy, hy'⟩ := Set.not_subset.mp (hn x hx _ (ho.mem_nhds hi))
        exact ⟨y, hy.2, hy.1, h ▸ hy'⟩
      exact ⟨x, hx, hi, h⟩
    obtain ⟨y, hy, hy', hne⟩ := he
    exact ⟨(y, interior (B n t) ∩ {a n}ᶜ),
      ⟨inter_mem (ho.mem_nhds hy') (isClosed_singleton.isOpen_compl.mem_nhds hne), hy⟩,
      fun h ↦ h.2 rfl, inter_subset_left.trans interior_subset⟩)
  obtain ⟨y, hy⟩ := hw p (fun n ↦ (hp n).1.1) fun n ↦ by
    have hh : (past p (n + 1) (Fin.last n)).2 ∈ 𝓝 (past p (n + 1) (Fin.last n)).1 ∧
        (past p (n + 1) (Fin.last n)).1 ∈ s := (hp n).1
    have h' := (hp (n + 1)).2.2
    simp only [B, ite_eq_left hh] at h'
    exact h'
  obtain ⟨n, rfl⟩ := ha y
  exact (hp n).2.1 (hy n)

end StronglyChoquetSpace

/-- Compact exhaustions of the finite-dimensional stages suffice for all compact sets. -/
theorem RealDirectSum.hemicompact : CompactTests.Hemicompact RealDirectSum := by
  let E (n : ℕ) := CompactExhaustion.choice (Fin n → ℝ)
  let K (p : ℕ × ℕ) := embedN p.1 '' E p.1 p.2
  obtain ⟨a, ha⟩ := exists_surjective_nat (ℕ × ℕ)
  refine ⟨K ∘ a, fun n ↦ ((E _).isCompact _).image (continuous_embedN _), fun A hA ↦ ?_⟩
  obtain ⟨n, hn⟩ := isCompact_subset_range_embedN hA
  let f (x : RealDirectSum) : Fin n → ℝ := fun i ↦ x i.val
  have hf : Continuous f := continuous_pi fun i ↦ continuous_eval i.val
  obtain ⟨k, hk⟩ := (E n).exists_superset_of_isCompact (hA.image hf)
  obtain ⟨m, hm⟩ := ha (n, k)
  refine ⟨m, fun x hx ↦ ?_⟩
  rw [Function.comp_apply, hm]
  refine ⟨f x, hk (mem_image_of_mem _ hx), ?_⟩
  obtain ⟨v, rfl⟩ := hn hx
  have he : f (embedN n v) = v := by
    ext i
    simp [f, embedN_apply]
  exact congrArg (embedN n) he

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ConvergentFreeSequence
section _Consolidated_005

/-!
# Convergent free sequences of length `ω₁`

A sequence `x : ω₁ → X` is *free* if for every `α` the closures of `x '' [0, α)` and
`x '' [α, ω₁)` are disjoint. This file proves that in a compact Hausdorff space in which every
nonempty closed set contains a point of countable `π`-character (relative to that closed set), every
free sequence of length `ω₁` yields one that converges. Combined with Arhangel'skiĭ's free-sequence
theorem and Šapirovskiĭ's mapping theorem this gives the case of the theorem of Juhász and
Szentmiklóssy in which no closed subspace maps continuously onto the Cantor cube `2^{ω₁}`.

The argument works directly in the set `Z` of complete accumulation points of the tails of the free
sequence, `Z = ⋂ α, closure (x '' [α, ω₁))`, and needs no irreducible map: a point `p ∈ Z` with a
countable local `π`-base in `Z` is the limit of a free sequence of points chosen in suitable
closed sets shrinking to `p`.

## Main results

* `exists_tendsto_freeSequence_of_freeSequence`: a free sequence gives a convergent free sequence
  when every nonempty closed set has a point of countable `π`-character in it.
* `exists_tendsto_freeSequence_of_not_countablyTight`: a compact Hausdorff space that is not
  countably tight, and has no closed subspace mapping onto `2^{ω₁}`, contains a convergent free
  sequence of length `ω₁`.

## References

* I. Juhász and Z. Szentmiklóssy, *Convergent free sequences in compact spaces*,
  Proc. Amer. Math. Soc. 116 (1992) 1153–1160 (main theorem, in the case in which no closed
  subspace maps onto `2^{ω₁}`, which uses Šapirovskiĭ's theorem). The proof was consulted in
  Z. Szentmiklóssy's DSc dissertation, §1.1, not in the original paper.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.ConvergentFreeSequence

universe u

/-- A recursion on `ω₁` with countable look-back: for every `R` there is `ξ` with
`R β (ξ β) ≤ ξ α` whenever `β < α`. -/
theorem exists_omegaOne_rec_bound (R : OmegaOne → OmegaOne → OmegaOne) :
    ∃ ξ : OmegaOne → OmegaOne, ∀ α β, β < α → R β (ξ β) ≤ ξ α := by
  have hb : ∀ s : Set OmegaOne, s.Countable → ∃ b, ∀ a ∈ s, a ≤ b :=
    fun s hs ↦ OmegaOne.bddAbove_of_countable hs
  choose! bnd hbnd using hb
  let ξ : OmegaOne → OmegaOne := (wellFounded_lt (α := OmegaOne)).fix
    (fun α rec ↦ bnd (range fun b : Iio α ↦ R b (rec b b.property)))
  refine ⟨ξ, fun α β hβ ↦ ?_⟩
  have hξ : ξ α = bnd (range fun b : Iio α ↦ R b (ξ b)) :=
    WellFounded.fix_eq _ _ _
  have := (OmegaOne.countable_Iio α).to_subtype
  rw [hξ]
  exact hbnd _ (countable_range _) _ ⟨⟨β, hβ⟩, rfl⟩

section Core

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- The core construction: `x` is free, `W α` its tail closures, `Z = ⋂ W α`, and `p ∈ Z` is
approximated by a countable family of pairs `B i ⊆ C i` (open, closed) with each `B i` meeting `Z`
and every neighbourhood of `p` containing the trace on `Z` of some `C i`. -/
theorem exists_tendsto_freeSequence_of_family (x : OmegaOne → X)
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {ι : Type*} [Countable ι] (B C : ι → Set X) (hBo : ∀ i, IsOpen (B i))
    (hCc : ∀ i, IsClosed (C i)) (hBC : ∀ i, B i ⊆ C i) (p : X)
    (hp : ∀ α, p ∈ closure (x '' Ici α))
    (hBZ : ∀ i, (B i ∩ ⋂ α, closure (x '' Ici α)).Nonempty)
    (hCp : ∀ U : Set X, IsOpen U → p ∈ U → ∃ i, C i ∩ ⋂ α, closure (x '' Ici α) ⊆ U) :
    ∃ y : OmegaOne → X,
      (∀ α, Disjoint (closure (y '' Iio α)) (closure (y '' Ici α))) ∧ Tendsto y atTop (𝓝 p) := by
  classical
  set W : OmegaOne → Set X := fun α ↦ closure (x '' Ici α)
  set Z : Set X := ⋂ α, W α
  have hWc : ∀ α, IsClosed (W α) := fun α ↦ isClosed_closure
  have hWanti : Antitone W := fun α β h ↦ closure_mono (image_mono (Ici_subset_Ici.2 h))
  have hxW : ∀ α β, α ≤ β → x β ∈ W α := fun α β h ↦ subset_closure ⟨β, h, rfl⟩
  have hpZ : p ∈ Z := mem_iInter.2 hp
  -- (K): an open set meeting `Z` contains `x β` for unboundedly many `β`.
  have hK : ∀ G : Set X, IsOpen G → (G ∩ Z).Nonempty → ∀ γ, ∃ β, γ ≤ β ∧ x β ∈ G := by
    rintro G hG ⟨z, hzG, hzZ⟩ γ
    obtain ⟨_, hw, ⟨β, hβ, rfl⟩⟩ :=
      mem_closure_iff.1 (mem_iInter.1 hzZ γ) G hG hzG
    exact ⟨β, hβ, hw⟩
  -- The families `𝒰 α` and the closed sets `F α`.
  let 𝒰 : OmegaOne → Set (Set X) := fun α ↦
    {U | IsOpen U ∧ p ∈ U ∧ ∀ i, C i ∩ Z ⊆ U → C i ∩ W α ⊆ U}
  let F : OmegaOne → Set X := fun α ↦ ⋂ U : 𝒰 α, closure (U : Set X)
  have h𝒰mono : ∀ α β, α ≤ β → 𝒰 α ⊆ 𝒰 β := by
    rintro α β h U ⟨hUo, hpU, hU⟩
    exact ⟨hUo, hpU, fun i hi ↦ (inter_subset_inter_right _ (hWanti h)).trans (hU i hi)⟩
  have hFanti : ∀ α β, α ≤ β → F β ⊆ F α := by
    intro α β h y hy
    exact mem_iInter.2 fun U ↦ mem_iInter.1 hy ⟨U, h𝒰mono α β h U.property⟩
  have huniv : ∀ α, univ ∈ 𝒰 α := fun α ↦ ⟨isOpen_univ, mem_univ _, fun _ _ ↦ subset_univ _⟩
  have hinter : ∀ α, ∀ U ∈ 𝒰 α, ∀ V ∈ 𝒰 α, U ∩ V ∈ 𝒰 α := by
    rintro α U ⟨hUo, hpU, hU⟩ V ⟨hVo, hpV, hV⟩
    refine ⟨hUo.inter hVo, ⟨hpU, hpV⟩, fun i hi ↦ subset_inter ?_ ?_⟩
    · exact hU i (hi.trans inter_subset_left)
    · exact hV i (hi.trans inter_subset_right)
  -- (b): the sets `F α` shrink to `p`.
  have hb : ∀ U : Set X, IsOpen U → p ∈ U → ∃ α, F α ⊆ U := by
    intro U hUo hpU
    obtain ⟨t, htn, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hUo.mem_nhds hpU)
    set U' := interior t
    have hU'o : IsOpen U' := isOpen_interior
    have hpU' : p ∈ U' := mem_interior_iff_mem_nhds.2 htn
    have hU'U : closure U' ⊆ U :=
      (closure_minimal interior_subset htc).trans htU
    have hα : ∀ i, ∃ α, C i ∩ Z ⊆ U' → C i ∩ W α ⊆ U' := by
      intro i
      by_cases hi : C i ∩ Z ⊆ U'
      · have hdir : Directed (· ⊇ ·) fun α ↦ C i ∩ W α := fun α β ↦
          ⟨max α β, inter_subset_inter_right _ (hWanti (le_max_left _ _)),
            inter_subset_inter_right _ (hWanti (le_max_right _ _))⟩
        have hcl : ∀ α, IsClosed (C i ∩ W α) := fun α ↦ (hCc i).inter (hWc α)
        have hsub : (⋂ α, C i ∩ W α) ⊆ U' := by
          rw [← inter_iInter]; exact hi
        obtain ⟨α, hα⟩ := exists_subset_nhds_of_isCompact' hdir
          (fun α ↦ (hcl α).isCompact) hcl (hU'o.mem_nhdsSet.2 hsub)
        exact ⟨α, fun _ ↦ hα⟩
      · exact ⟨Classical.arbitrary _, fun h ↦ (hi h).elim⟩
    choose α hα using hα
    obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    have hU'mem : U' ∈ 𝒰 α₀ := ⟨hU'o, hpU', fun i hi ↦
      (inter_subset_inter_right _ (hWanti (hα₀ ⟨i, rfl⟩))).trans (hα i hi)⟩
    exact ⟨α₀, (iInter_subset (fun U : 𝒰 α₀ ↦ closure (U : Set X)) ⟨U', hU'mem⟩).trans hU'U⟩
  -- (c): points of `F α ∩ W ξ` in the closure of an initial segment of `x`.
  have hc : ∀ α ξ, ∃ η, ξ ≤ η ∧ ∃ y, y ∈ F α ∧ y ∈ W ξ ∧ y ∈ closure (x '' Iio η) := by
    intro α ξ
    have hβ : ∀ i, ∃ β, max α ξ ≤ β ∧ x β ∈ B i := fun i ↦ hK (B i) (hBo i) (hBZ i) _
    choose β hβle hβB using hβ
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
    obtain ⟨η, hη⟩ := exists_gt (max b ξ)
    have hβη : ∀ i, β i < η := fun i ↦ (hb ⟨i, rfl⟩).trans_lt ((le_max_left _ _).trans_lt hη)
    set K := closure (x '' Iio η)
    let t : 𝒰 α → Set X := fun U ↦ closure (U : Set X) ∩ W ξ ∩ K
    have htc : ∀ U, IsClosed (t U) := fun U ↦
      (isClosed_closure.inter (hWc ξ)).inter isClosed_closure
    have : Nonempty (𝒰 α) := ⟨⟨univ, huniv α⟩⟩
    have hne : (⋂ U, t U).Nonempty := by
      refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t ?_ ?_
        (fun U ↦ (htc U).isCompact) htc
      · intro U V
        refine ⟨⟨U ∩ V, hinter α U U.property V V.property⟩, ?_, ?_⟩
        · exact inter_subset_inter_left _
            (inter_subset_inter_left _ (closure_mono inter_subset_left))
        · exact inter_subset_inter_left _
            (inter_subset_inter_left _ (closure_mono inter_subset_right))
      · rintro ⟨U, hUo, hpU, hU⟩
        obtain ⟨i, hi⟩ := hCp U hUo hpU
        have hαβ : α ≤ β i := (le_max_left _ _).trans (hβle i)
        have hξβ : ξ ≤ β i := (le_max_right _ _).trans (hβle i)
        exact ⟨x (β i), ⟨subset_closure (hU i hi ⟨hBC i (hβB i), hxW _ _ hαβ⟩),
          hxW _ _ hξβ⟩, subset_closure ⟨β i, hβη i, rfl⟩⟩
    obtain ⟨y, hy⟩ := hne
    rw [mem_iInter] at hy
    exact ⟨η, (le_max_right _ _).trans hη.le, y, mem_iInter.2 fun U ↦ (hy U).1.1,
      (hy ⟨univ, huniv α⟩).1.2, (hy ⟨univ, huniv α⟩).2⟩
  -- The new sequence.
  choose η hξη y hyF hyW hyK using hc
  obtain ⟨ξ, hξ⟩ := exists_omegaOne_rec_bound η
  have hξmono : Monotone ξ := by
    intro β α h
    rcases h.lt_or_eq with h | rfl
    · exact (hξη β (ξ β)).trans (hξ α β h)
    · exact le_rfl
  refine ⟨fun α ↦ y α (ξ α), fun β ↦ ?_, ?_⟩
  · refine (hfree (ξ β)).mono ?_ ?_
    · refine closure_minimal ?_ isClosed_closure
      rintro _ ⟨γ, hγ, rfl⟩
      exact closure_mono (image_mono (Iio_subset_Iio (hξ β γ hγ))) (hyK γ (ξ γ))
    · refine closure_minimal ?_ (hWc _)
      rintro _ ⟨γ, hγ, rfl⟩
      exact hWanti (hξmono hγ) (hyW γ (ξ γ))
  · refine tendsto_nhds.2 fun U hUo hpU ↦ ?_
    obtain ⟨α₀, hα₀⟩ := hb U hUo hpU
    exact mem_atTop_sets.2 ⟨α₀, fun α hα ↦ hα₀ (hFanti α₀ α hα (hyF α (ξ α)))⟩

/-- A free sequence of length `ω₁` in a compact Hausdorff space gives a convergent free sequence of
length `ω₁`, provided every nonempty closed set `F` contains a point with a countable local
`π`-base in `F`. -/
theorem exists_tendsto_freeSequence_of_freeSequence (x : OmegaOne → X)
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    (hπ : ∀ F : Set X, IsClosed F → F.Nonempty →
      ∃ z : F, ∃ 𝒱 : Set (Set F), Sapirovskii.IsLocalPiBase z 𝒱 ∧ 𝒱.Countable) :
    ∃ y : OmegaOne → X, ∃ p : X,
      (∀ α, Disjoint (closure (y '' Iio α)) (closure (y '' Ici α))) ∧
        Tendsto y atTop (𝓝 p) := by
  classical
  set Z : Set X := ⋂ α, closure (x '' Ici α)
  have hZc : IsClosed Z := isClosed_iInter fun _ ↦ isClosed_closure
  have hZne : Z.Nonempty := by
    refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_
      (fun α ↦ ⟨x α, subset_closure ⟨α, le_refl α, rfl⟩⟩)
      (fun _ ↦ isClosed_closure.isCompact) fun _ ↦ isClosed_closure
    intro α β
    exact ⟨max α β, closure_mono (image_mono (Ici_subset_Ici.2 (le_max_left _ _))),
      closure_mono (image_mono (Ici_subset_Ici.2 (le_max_right _ _)))⟩
  obtain ⟨z, 𝒱, ⟨h𝒱o, h𝒱b⟩, h𝒱c⟩ := hπ Z hZc hZne
  have : Countable 𝒱 := h𝒱c.to_subtype
  have hpair : ∀ V : 𝒱, ∃ B C : Set X, IsOpen B ∧ IsClosed C ∧ B ⊆ C ∧ (B ∩ Z).Nonempty ∧
      ∀ w : Z, (w : X) ∈ C → w ∈ (V : Set Z) := by
    rintro ⟨V, hV⟩
    obtain ⟨hVo, q, hq⟩ := h𝒱o V hV
    obtain ⟨t, hto, rfl⟩ := isOpen_induced_iff.1 hVo
    obtain ⟨s, hsn, hsc, hst⟩ := exists_mem_nhds_isClosed_subset (hto.mem_nhds hq)
    exact ⟨interior s, s, isOpen_interior, hsc, interior_subset,
      ⟨q, mem_interior_iff_mem_nhds.2 hsn, q.property⟩, fun w hw ↦ hst hw⟩
  choose B C hBo hCc hBC hBZ hCV using hpair
  obtain ⟨y, hy, hyt⟩ := exists_tendsto_freeSequence_of_family x hfree B C hBo hCc hBC z
    (fun α ↦ mem_iInter.1 z.property α) hBZ (by
      intro U hUo hpU
      obtain ⟨V, hV, hVU⟩ := h𝒱b (Subtype.val ⁻¹' U) (hUo.preimage continuous_subtypeVal) hpU
      exact ⟨⟨V, hV⟩, fun w ⟨hwC, hwZ⟩ ↦ hVU (hCV ⟨V, hV⟩ ⟨w, hwZ⟩ hwC)⟩)
  exact ⟨y, z, hy, hyt⟩

end Core

/-- **Juhász–Szentmiklóssy** (1992), in the case in which no closed subspace maps continuously
onto the Cantor cube `2^{ω₁}`: a compact Hausdorff space that is not countably tight contains a
free sequence of length `ω₁` converging to a point. -/
theorem exists_tendsto_freeSequence_of_not_countablyTight {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hnt : ¬ CountablyTightSpace X)
    (hX : ¬ ∃ Y : Set X, IsClosed Y ∧
      ∃ φ : Y → OmegaOne → Bool, Continuous φ ∧ Function.Surjective φ) :
    ∃ y : OmegaOne → X, ∃ p : X,
      (∀ α, Disjoint (closure (y '' Iio α)) (closure (y '' Ici α))) ∧
        Tendsto y atTop (𝓝 p) := by
  obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hnt
  exact exists_tendsto_freeSequence_of_freeSequence x hx fun F hF hne ↦
    Sapirovskii.exists_countable_isLocalPiBase_of_not_surjective_cube_omegaOne
      (Sapirovskii.not_surjective_cube_of_not_isClosed_surjective_cantorCube hX) hF hne

end TopologyByExample.ConvergentFreeSequence

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CoverPairs
section _Consolidated_006

/-!
# Finite sets in compact neighbourhoods and relative compactness

Given an ω-cover, finitely many members catch all sets of at most n points in
some open neighbourhood of any given compactum. The finite choice can also be
made on a subset relatively compact for covers of the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

private def Pick (s : Set X) : Prop :=
  ∀ V : X → Set X, (∀ x, IsOpen (V x)) → (∀ x, x ∈ V x) →
    ∃ I : Finset X, s ⊆ ⋃ i ∈ I, V i

private def Catches (n : ℕ) (V W : Set X) (F : Set (Set X)) : Prop :=
  ∀ t : Finset X, t.card ≤ n → (t : Set X) ⊆ W → ∃ u ∈ F, V ∪ (t : Set X) ⊆ u

private theorem catches {s : Set X} (h : Pick s) {U : Set (Set X)} (hu : Legal .omega U)
    (n : ℕ) (a : Set X) (ha : a.Finite) :
    ∃ V W : Set X, IsOpen V ∧ IsOpen W ∧ a ⊆ V ∧ s ⊆ W ∧
      ∃ F ⊆ U, F.Finite ∧ Catches n V W F := by
  classical
  induction n generalizing a with
  | zero =>
    obtain ⟨u, hm, hs⟩ := hu.2.2.2 a ha
    refine ⟨u, univ, hu.2.1 u hm, isOpen_univ, hs, subset_univ _, {u},
      singleton_subset_iff.mpr hm, finite_singleton _, fun t ht _ ↦ ⟨u, rfl, ?_⟩⟩
    rw [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero ht), Finset.coe_empty, union_empty]
  | succ n ih =>
    choose V W hv hw hav hsw F hf hfin hcatch using
      fun x ↦ ih (insert x a) (ha.insert x)
    obtain ⟨I, hi⟩ := h V hv (fun x ↦ hav x (mem_insert _ _))
    let P := ⋂ i ∈ I, V i
    let Q := (⋃ i ∈ I, V i) ∩ (⋂ i ∈ I, W i)
    obtain ⟨u, hu', hau⟩ := hu.2.2.2 a ha
    refine ⟨u ∩ P, Q, (hu.2.1 u hu').inter (isOpen_biInter_finset fun i _ ↦ hv i),
      (isOpen_biUnion fun i _ ↦ hv i).inter (isOpen_biInter_finset fun i _ ↦ hw i),
      subset_inter hau (subset_iInter₂ fun i _ ↦ (subset_insert _ _).trans (hav i)),
      subset_inter hi (subset_iInter₂ fun i _ ↦ hsw i), insert u (⋃ i ∈ I, F i),
      insert_subset hu' (iUnion₂_subset fun i _ ↦ hf i),
      (I.finite_toSet.biUnion fun i _ ↦ hfin i).insert u, ?_⟩
    intro t ht hQ
    rcases t.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact ⟨u, mem_insert _ _, by simpa only [Finset.coe_empty, union_empty] using
        (inter_subset_left : u ∩ P ⊆ u)⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hQ hx).1
    have he : (t.erase x : Set X) ⊆ W i := by
      intro z hz
      exact mem_iInter₂.mp (hQ (Finset.mem_of_mem_erase hz)).2 i hi
    obtain ⟨v, hv, htv⟩ := hcatch i (t.erase x)
      (by rw [Finset.card_erase_of_mem hx]; omega) he
    refine ⟨v, Or.inr (mem_iUnion₂.mpr ⟨i, hi, hv⟩), ?_⟩
    apply Subset.trans _ htv
    rintro z (hz | hz)
    · exact Or.inl (mem_iInter₂.mp hz.2 i hi)
    by_cases hzx : z = x
    · exact Or.inl (hzx.symm ▸ hxi)
    exact Or.inr (Finset.mem_erase.mpr ⟨hzx, hz⟩)

private def Good (n : ℕ) (U : Set (Set X)) (W : Set X) : Prop :=
  IsOpen W ∧ ∃ F ⊆ U, F.Finite ∧ Catches n ∅ W F

private theorem finite_piece {s : Set X} (h : Pick s) {U : Set (Set X)} (hu : Legal .omega U)
    (n : ℕ) : ∃ W, Good n U W ∧ s ⊆ W := by
  obtain ⟨V, W, _, hw, _, hs, F, hf, hfin, hc⟩ := catches h hu n ∅ finite_empty
  refine ⟨W, ⟨hw, F, hf, hfin, fun t ht he ↦ ?_⟩, hs⟩
  obtain ⟨u, hm, hsub⟩ := hc t ht he
  exact ⟨u, hm, (union_subset_union_left _ (empty_subset _)).trans hsub⟩

private theorem good_subcover [h : CountableSubcover .compact X]
    {U : Set (Set X)} (hu : Legal .omega U) (n : ℕ) :
    ∃ V ⊆ U, V.Countable ∧ Catches n ∅ univ V := by
  classical
  let A := {W | Good n U W}
  by_cases hall : univ ∈ A
  · obtain ⟨F, hf, hfin, hc⟩ := hall.2
    exact ⟨F, hf, hfin.countable, hc⟩
  have hK : Covers .compact A := by
    intro K hk
    apply finite_piece _ hu n
    exact fun V hv hx ↦ IsCompact.elim_finite_subcover hk V hv
      (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  obtain ⟨w, hw, _⟩ := hK ∅ isCompact_empty
  obtain ⟨B, hb, hbc, hcov⟩ := h.out A ⟨⟨w, hw⟩, fun _ e ↦ e.1, fun _ ↦ hall, hK⟩
  choose! F hf hfin hc using fun W (hm : W ∈ B) ↦ (hb hm).2
  refine ⟨⋃ W ∈ B, F W, iUnion₂_subset hf, hbc.biUnion fun W hm ↦ (hfin W hm).countable, ?_⟩
  intro t ht _
  obtain ⟨W, hW, hsub⟩ := hcov _ t.finite_toSet.isCompact
  obtain ⟨u, hm, hu⟩ := hc W hW t ht hsub
  exact ⟨u, mem_iUnion₂.mpr ⟨W, hW, hm⟩, hu⟩

/-- A k-Lindelöf space is ω-Lindelöf. -/
theorem omega_of_kLindelof [CountableSubcover .compact X] : CountableSubcover .omega X := by
  constructor
  intro U hu
  choose V hv hc hcov using good_subcover hu
  refine ⟨⋃ n, V n, iUnion_subset hv, countable_iUnion hc, ?_⟩
  intro s hs
  change s.Finite at hs
  obtain ⟨u, hm, hsub⟩ := hcov _ hs.toFinset le_rfl (subset_univ _)
  rw [empty_union, hs.coe_toFinset] at hsub
  exact ⟨u, mem_iUnion.mpr ⟨_, hm⟩, hsub⟩

private theorem pick_piece {s : ℕ → Set X} (hs : ∀ n, ∀ U : Set (Set X), Legal .point U →
    ∃ V ⊆ U, V.Finite ∧ s n ⊆ ⋃₀ V) (I : Finset ℕ) : Pick (⋃ i ∈ I, s i) := by
  classical
  intro V hv hx
  rcases isEmpty_or_nonempty X with hempty | hn
  · exact ⟨∅, fun y ↦ isEmptyElim y⟩
  let x := Classical.choice hn
  have hg : Legal .point (range V) := by
    refine ⟨⟨V x, mem_range_self x⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨y, rfl⟩
      exact hv y
    rintro _ ⟨y, rfl⟩
    exact ⟨V y, mem_range_self y, singleton_subset_iff.mpr (hx y)⟩
  choose W hw hf hc using fun i ↦ hs i _ hg
  let B := ⋃ i ∈ I, W i
  have hfin : B.Finite := I.finite_toSet.biUnion fun i _ ↦ hf i
  choose! f he using fun U (hu : U ∈ B) ↦ iUnion₂_subset (fun i _ ↦ hw i) hu
  refine ⟨(hfin.image f).toFinset, ?_⟩
  intro y hy
  obtain ⟨i, hi, hys⟩ := mem_iUnion₂.mp hy
  obtain ⟨U, hu, hyu⟩ := hc i hys
  have hm : U ∈ B := mem_iUnion₂.mpr ⟨i, hi, hu⟩
  exact mem_iUnion₂.mpr ⟨f U, (hfin.image f).mem_toFinset.mpr (mem_image_of_mem f hm),
    by rw [he U hm]; exact hyu⟩

private theorem capture {s : Set X} (h : Pick s) (m : ℕ)
    (U : Set (Set X)) (hu : Legal .omega U) :
    ∃ F ⊆ U, F.Finite ∧ Catches m ∅ s F := by
  obtain ⟨W, ⟨_, F, hf, hfin, hc⟩, hs⟩ := finite_piece h hu m
  exact ⟨F, hf, hfin, fun t ht hm ↦ hc t ht (hm.trans hs)⟩

/-- The finite selections only require the inning number and the current cover. -/
theorem markovOmega_of_sigmaRelative [h : SigmaRelative X] : Wins .omega .fin .current X := by
  classical
  obtain ⟨s, he, hs⟩ := h.out
  obtain ⟨g, hg⟩ := exists_surjective_nat (Finset ℕ × ℕ)
  choose! F hf hfin hc using fun n ↦ capture (pick_piece hs (g n).1) (g n).2
  refine ⟨fun U n ↦ F n (U n), fun U V n hn ↦ congrArg (F n) (hn n rfl), ?_⟩
  intro U hu
  refine ⟨fun n ↦ ⟨hf n _ (hu n), hfin n _ (hu n)⟩, ?_⟩
  intro A hA
  change A.Finite at hA
  choose i hi using fun x : X ↦ mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ n, s n)
  obtain ⟨n, hn⟩ := hg ((hA.image i).toFinset, hA.toFinset.card)
  have ht := hc n _ (hu n)
  rw [hn] at ht
  obtain ⟨u, hm, hsub⟩ := ht hA.toFinset le_rfl (by
    rw [hA.coe_toFinset]
    intro x hx
    exact mem_iUnion₂.mpr ⟨i x, (hA.image i).mem_toFinset.mpr (mem_image_of_mem i hx), hi x⟩)
  rw [empty_union, hA.coe_toFinset] at hsub
  exact ⟨u, mem_iUnion.mpr ⟨n, hm⟩, hsub⟩

/-- Finite choices from ω-covers suffice on a countable union of relatively compact sets. -/
theorem omega_of_sigmaRelative [SigmaRelative X] : Wins .omega .fin .sequence X :=
  markovOmega_of_sigmaRelative.strategic.selection

/-- On anticompact spaces the same Markov rule handles compact targets. -/
theorem markovK_of_anticompact_relative [ha : AnticompactSpace X] [SigmaRelative X] :
    Wins .compact .fin .current X :=
  (ForbiddenTriples.anticompact_games X ha _ _).mp markovOmega_of_sigmaRelative

end TopologyByExample.CoverGames

namespace TopologyByExample.CompactTests

variable {X : Type*} [TopologicalSpace X]

/-- The saturations of the testing stages form a cofinal sequence of compact sets. -/
theorem hemicompact_of_kOmega [h : KOmega false X] : Hemicompact X := by
  obtain ⟨K, hm, hk, _, hu, ht⟩ := h.out
  refine ⟨fun n ↦ saturation (K n), fun n ↦ IsCompact.saturation (hk n), ?_⟩
  intro A ha
  by_contra! hn
  choose x hx he using fun n ↦ not_subset.mp (hn n)
  let C (n : ℕ) := ⋃ i ≥ n, closure ({x i} : Set X)
  have escape {i n : ℕ} (hi : n ≤ i) (z : K n) : z.val ∉ closure ({x i} : Set X) :=
    fun hz ↦ he i (mem_saturation_iff.mpr ⟨z.val, hm hi z.property, hz⟩)
  have hclosed (n : ℕ) : IsClosed (C n) := by
    apply ht
    intro m
    have htr : (Subtype.val : K m → X) ⁻¹' C n =
        (Subtype.val : K m → X) ⁻¹' (⋃ i ∈ Ico n m, closure ({x i} : Set X)) := by
      ext z
      simp only [mem_preimage, C, mem_iUnion, exists_prop, mem_Ico]
      exact ⟨fun ⟨i, hi, hz⟩ ↦ ⟨i, ⟨hi, lt_of_not_ge fun le ↦ escape le z hz⟩, hz⟩,
        fun ⟨i, hi, hz⟩ ↦ ⟨i, hi.1, hz⟩⟩
    rw [htr]
    exact ((finite_Ico n m).isClosed_biUnion fun _ _ ↦ isClosed_closure).preimage
      continuous_subtypeVal
  have hcov : A ⊆ ⋃ n, (C n)ᶜ := by
    intro z _
    obtain ⟨n, hz⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ z : z ∈ ⋃ n, K n)
    refine mem_iUnion.mpr ⟨n, fun hc ↦ ?_⟩
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hc
    exact escape hi ⟨z, hz⟩ hi'
  obtain ⟨F, hf⟩ := ha.elim_finite_subcover _ (fun n ↦ (hclosed n).isOpen_compl) hcov
  let N := F.sup id
  obtain ⟨n, hn, hn'⟩ := mem_iUnion₂.mp (hf (hx N))
  exact hn' (mem_iUnion₂.mpr ⟨N, Finset.le_sup (f := id) hn, subset_closure rfl⟩)

end TopologyByExample.CompactTests

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {k : Kind} {m : Memory}

private def expand (U : Set (Set X)) : Set (Set X) :=
  {v | ∃ A ⊆ U, A.Finite ∧ ⋃₀ A = v}

private theorem expand_legal {U : Set (Set X)} (h : Legal .point U)
    (he : univ ∉ expand U) : Legal k (expand U) := by
  refine ⟨⟨_, ∅, empty_subset _, finite_empty, rfl⟩, ?_, fun _ ↦ he, ?_⟩
  · rintro _ ⟨A, ha, _, rfl⟩
    exact isOpen_sUnion fun u hu ↦ h.2.1 u (ha hu)
  intro s hs
  have hc : IsCompact s := by
    cases k with
    | point => obtain ⟨_, rfl⟩ := hs; exact isCompact_singleton
    | omega => exact Set.Finite.isCompact hs
    | compact => exact hs
  have hsub : s ⊆ ⋃ u ∈ U, id u := by
    intro x _
    obtain ⟨u, hu, hx⟩ := h.2.2.2 _ ⟨x, rfl⟩
    exact mem_iUnion₂.mpr ⟨u, hu, hx (mem_singleton _)⟩
  obtain ⟨A, ha, hf, ht⟩ := hc.elim_finite_subcover_image (c := id) h.2.1 hsub
  exact ⟨_, ⟨A, ha, hf, rfl⟩, by simpa only [sUnion_eq_biUnion, id_eq] using ht⟩

/-- Passing to finite unions turns a finite-selection win for compact or finite
targets into one for points, with the same information about earlier moves. -/
theorem Wins.point_finite (h : Wins k .fin m X) : Wins .point .fin m X := by
  classical
  obtain ⟨F, hg, hw⟩ := h.out
  let D := if he : ∃ A : Set (Set X), Legal k A then he.choose else ∅
  let W (U : Set (Set X)) := if univ ∈ expand U then D else expand U
  let G (U : ℕ → Set (Set X)) (n : ℕ) :=
    if univ ∈ expand (U n) then {univ} else F (W ∘ U) n
  have sees (n : ℕ) : m.sees n n := by cases m <;> simp [Memory.sees]
  have aux (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .point (U n)) (n : ℕ) :
      G U n ⊆ expand (U n) ∧ (G U n).Finite := by
    by_cases he : univ ∈ expand (U n)
    · simp only [G, ite_eq_left he]
      exact ⟨singleton_subset_iff.mpr he, finite_singleton _⟩
    have hd : Legal k D := by
      have hex : ∃ A : Set (Set X), Legal k A := ⟨_, expand_legal (hu n) he⟩
      unfold D
      rw [dite_eq_left hex]
      exact hex.choose_spec
    have hh (i : ℕ) : Legal k (W (U i)) := by
      unfold W
      split
      · exact hd
      · exact expand_legal (hu i) (by assumption)
    have hf := (hw (W ∘ U) hh).1 n
    simp only [Function.comp_apply, W, ite_eq_right he] at hf
    simp only [G, ite_eq_right he]
    exact hf
  choose! P hp hfin heq using fun U v (hv : v ∈ expand (X := X) U) ↦
    (show ∃ A ⊆ U, A.Finite ∧ ⋃₀ A = v from hv)
  refine ⟨fun U n ↦ ⋃ v ∈ G U n, P (U n) v, ?_, ?_⟩
  · intro U V n huv
    have hfg := hg (W ∘ U) (W ∘ V) n fun i hi ↦ congrArg W (huv i hi)
    simp only [G, huv n (sees n), hfg]
  intro U hu
  refine ⟨fun n ↦ ⟨iUnion₂_subset fun v hv ↦ hp _ v ((aux U hu n).1 hv),
    (aux U hu n).2.biUnion fun v hv ↦ hfin _ v ((aux U hu n).1 hv)⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  have hx : ∃ n, ∃ v ∈ G U n, x ∈ v := by
    by_cases hes : ∃ n, univ ∈ expand (U n)
    · obtain ⟨n, hn⟩ := hes
      exact ⟨n, univ, by simp [G, hn], trivial⟩
    push Not at hes
    have hh (i : ℕ) : Legal k (W (U i)) := by
      rw [show W (U i) = expand (U i) from ite_eq_right (hes i)]
      exact expand_legal (hu i) (hes i)
    have ht : k.target {x} := by
      cases k
      · exact ⟨x, rfl⟩
      · exact finite_singleton x
      · exact isCompact_singleton
    obtain ⟨v, hv, hsub⟩ := (hw (W ∘ U) hh).2 _ ht
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact ⟨n, v, by simpa only [G, ite_eq_right (hes n)] using hn, hsub (mem_singleton _)⟩
  obtain ⟨n, v, hv, hx⟩ := hx
  rw [← heq _ _ ((aux U hu n).1 hv)] at hx
  obtain ⟨u, hm, hxu⟩ := hx
  exact ⟨u, mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨v, hv, hm⟩⟩, singleton_subset_iff.mpr hxu⟩

end TopologyByExample.CoverGames

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.FewMapsConsequences
section _Consolidated_007

/-!
# Restrictions on spaces with countably many continuous self-maps

A real-valued function on such a space admits a translate avoiding all integers.
Taking floors gives a locally constant map, which necessarily has finite range.

When the space fails T₁, every open set gives a distinct two-valued map.
An infinite strictly increasing chain of open sets would give either a discrete
sequence or a chain for the specialisation preorder, leading in both cases to
uncountably many continuous self-maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CountableEndomorphisms

variable [h : CountableEndomorphisms X]

private theorem no_injection (f : Set ℕ → C(X, X)) (hf : Function.Injective f) : False := by
  have := h.out
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C(X, X)
  exact Function.cantor_injective (e ∘ f) (he.comp hf)

private theorem finite_range_int (u : X → ℤ) (hu : Continuous u) : (range u).Finite := by
  classical
  by_contra hinf
  let e : ℕ ↪ range u := (show (range u).Infinite from hinf).natEmbedding _
  obtain ⟨a, b, hab⟩ : ∃ a b, u a ≠ u b := by
    obtain ⟨a, ha⟩ := (e 0).property
    obtain ⟨b, hb⟩ := (e 1).property
    exact ⟨a, b, fun he ↦ Nat.zero_ne_one (e.injective (Subtype.ext
      (ha.symm.trans (he.trans hb))))⟩
  let v : Set ℕ → range u → X := fun S z ↦ if z ∈ e '' S then a else b
  let f : Set ℕ → C(X, X) := fun S ↦
    ⟨v S ∘ rangeFactorization u, continuous_of_discreteTopology.comp hu.rangeFactorization⟩
  apply no_injection f
  intro S T he
  ext n
  obtain ⟨x, hx⟩ := rangeFactorization_surjective (e n)
  have hh : v S (rangeFactorization u x) = v T (rangeFactorization u x) :=
    DFunLike.congr_fun he x
  have hne : a ≠ b := fun e ↦ hab (congrArg u e)
  simp only [hx, v, e.injective.mem_set_image] at hh
  split_ifs at hh <;> simp_all

/-- After a translation avoiding the integers the floor function is continuous.
Its range bounds the original real function on both sides. -/
theorem pseudocompact : PseudocompactSpace X := by
  have : Countable X := countable_of_countableEndomorphisms
  constructor
  intro f
  obtain ⟨c, _, hc⟩ := not_subset.mp (fun h' ↦ not_countable_univ
    ((countable_range (fun z : X × ℤ ↦ f z.1 - z.2)).mono h'))
  let g : X → ℝ := fun x ↦ f x - c
  have hg : Continuous g := f.continuous.sub continuous_const
  let u : X → ℤ := fun x ↦ ⌊g x⌋
  have lo (x : X) : (u x : ℝ) < g x := by
    refine (Int.floor_le _).lt_of_ne fun he ↦ hc ⟨(x, u x), ?_⟩
    change f x - u x = c
    rw [he]
    simp [g]
  have hu : Continuous u := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply (show ContinuousAt (fun _ ↦ u x) x from continuousAt_const).congr_of_eventuallyEq
    filter_upwards [(hg.tendsto x) (Ioo_mem_nhds (lo x) (Int.lt_floor_add_one _))] with y hy
    exact Int.floor_eq_iff.mpr ⟨hy.1.le, hy.2⟩
  have hf := (finite_range_int u hu).image (fun z : ℤ ↦ (z : ℝ))
  obtain ⟨m, hm⟩ := hf.bddAbove
  obtain ⟨n, hn⟩ := hf.bddBelow
  constructor
  · refine ⟨m + 1 + c, ?_⟩
    rintro _ ⟨x, rfl⟩
    have ha : (u x : ℝ) ≤ m := hm (mem_image_of_mem _ (mem_range_self x))
    exact (sub_le_iff_le_add.mp ((Int.lt_floor_add_one (g x)).le.trans
      (add_le_add_left ha 1)))
  refine ⟨n + c, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact le_sub_iff_add_le.mp ((hn (mem_image_of_mem _ (mem_range_self x))).trans (lo x).le)

private theorem no_chain (x : ℕ → X) (hs : ∀ i j, i < j → x i ⤳ x j)
    (hn : ∀ i j, i < j → ¬ x j ⤳ x i) : False := by
  classical
  let P := fun y : X ↦ ∃ n : ℕ, ¬ x (n + 1) ⤳ y
  let : Nonempty X := ⟨x 0⟩
  let a := Classical.epsilon fun y ↦ ¬P y
  let idx : Set ℕ → ℕ → ℕ := fun S n ↦ if n ∈ S then 2*n else 2*n+1
  have hidx (S : Set ℕ) : StrictMono (idx S) := by
    intro i j h
    unfold idx
    split_ifs <;> omega
  let f : Set ℕ → X → X := fun S y ↦ if h : P y then x (idx S (Nat.find h)) else a
  have hc (S : Set ℕ) : Continuous (f S) := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    change f S y ∈ U at hy
    by_cases h : P y
    · rw [show f S y = _ from dite_eq_left h] at hy
      have hm : y ∈ (closure {x (Nat.find h + 1)})ᶜ :=
        fun he ↦ Nat.find_spec h (specializes_iff_mem_closure.mpr he)
      filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hm] with z hz
      have hz' : ¬ x (Nat.find h + 1) ⤳ z :=
        fun he ↦ hz (specializes_iff_mem_closure.mp he)
      have hp : P z := ⟨Nat.find h, hz'⟩
      rw [mem_preimage, show f S z = _ from dite_eq_left hp]
      rcases (Nat.find_min' hp hz').lt_or_eq with hl | he
      · exact (hs _ _ (hidx S hl)).mem_open hu hy
      exact he.symm ▸ hy
    rw [show f S y = _ from dite_eq_right h] at hy
    have ha : ¬P a := Classical.epsilon_spec (show ∃ z, ¬P z from ⟨y, h⟩)
    apply mem_of_superset univ_mem
    intro z _
    rw [mem_preimage]
    unfold f
    split
    · rename_i hz
      let k := idx S (Nat.find hz)
      have hka : x (k + 1) ⤳ a := by_contra fun h' ↦ ha ⟨k, h'⟩
      exact ((hs _ _ (Nat.lt_succ_self k)).trans hka).mem_open hu hy
    exact hy
  have hfx (S : Set ℕ) (n : ℕ) : f S (x n) = x (idx S n) := by
    have hp : P (x n) := ⟨n, hn _ _ (Nat.lt_succ_self _)⟩
    have he : Nat.find hp = n := by
      refine le_antisymm (Nat.find_min' hp (hn _ _ (Nat.lt_succ_self n))) ?_
      by_contra! hl
      apply Nat.find_spec hp
      rcases Nat.succ_le_iff.mpr hl |>.lt_or_eq with hl' | he
      · exact hs _ _ hl'
      rw [Nat.succ_eq_add_one] at he
      rw [he]
    simp [f, hp, he]
  have inj : Function.Injective x := by
    intro i j he
    rcases lt_trichotomy i j with hl | he' | hl
    · exact (hn i j hl (he ▸ specializes_rfl)).elim
    · exact he'
    exact (hn j i hl (he ▸ specializes_rfl)).elim
  apply no_injection (fun S ↦ ⟨f S, hc S⟩)
  intro S T he
  ext n
  have he' : f S (x n) = f T (x n) := DFunLike.congr_fun he (x n)
  rw [hfx, hfx] at he'
  have eq := inj he'
  unfold idx at eq
  split_ifs at eq <;> grind

/-- If T₁ fails, an infinite increasing sequence of opens would give either
a discrete sequence or a forbidden chain for the specialisation preorder. -/
theorem noetherian (ht : ¬ T1Space X) : NoetherianSpace X := by
  classical
  rw [t1Space_iff_specializes_imp_eq] at ht
  push Not at ht
  obtain ⟨a, b, hab, hne⟩ := ht
  apply wellFounded_iff_isEmpty_descending_chain.mpr
  constructor
  rintro ⟨U, hu⟩
  have hm : StrictMono U := strictMono_nat_of_lt_succ hu
  choose x hx hx' using fun n ↦
    not_subset.mp (show ¬ (U (n+1) : Set X) ⊆ U n from (hm (Nat.lt_succ_self n)).not_ge)
  have hn (i j : ℕ) (hij : i < j) : ¬ x j ⤳ x i :=
    fun he ↦ hx' j (he.mem_open (U j).isOpen (hm.monotone hij (hx i)))
  let : IsTrans X Specializes := ⟨fun _ _ _ ↦ Specializes.trans⟩
  obtain ⟨g, hs | hs⟩ := exists_increasing_or_nonincreasing_subseq Specializes x
  · exact no_chain (x ∘ g) hs (fun _ _ h ↦ hn _ _ (g.strictMono h))
  let V := fun n ↦ (U (g n + 1) : Set X) \ ⋃ j ∈ Iio n, closure {x (g j)}
  have ho (n) : IsOpen (V n) :=
    (U _).isOpen.sdiff ((finite_Iio n).isClosed_biUnion (fun _ _ ↦ isClosed_closure))
  have hv (i j) : x (g i) ∈ V j ↔ i = j := by
    constructor
    · intro h
      rcases lt_trichotomy i j with hl | he | hl
      · exact (h.2 (mem_iUnion₂.mpr ⟨i, hl, subset_closure (mem_singleton _)⟩)).elim
      · exact he
      exact (hx' _ (hm.monotone (g.strictMono hl) h.1)).elim
    rintro rfl
    refine ⟨hx _, ?_⟩
    intro h
    obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp h
    exact hs _ _ hj (specializes_iff_mem_closure.mpr he)
  let W := fun S : Set ℕ ↦ ⋃ j ∈ S, V j
  have hw (S) : IsOpen (W S) := isOpen_biUnion fun j _ ↦ ho j
  let f := fun S ↦ (W S).piecewise (fun _ ↦ a) (fun _ ↦ b)
  have hf (S) : Continuous (f S) :=
    (hw S).continuous_piecewise_of_specializes continuous_const continuous_const (fun _ ↦ hab)
  apply no_injection (fun S ↦ ⟨f S, hf S⟩)
  intro S T he
  ext n
  have he' : f S (x (g n)) = f T (x (g n)) := DFunLike.congr_fun he _
  simp [f, piecewise, W, hv] at he'
  split_ifs at he' <;> grind

/-- The T₁ branch is countable, and the other branch is compact. -/
theorem metacompact : MetacompactSpace X := by
  by_cases ht : T1Space X
  · have : Countable X := countable_of_countableEndomorphisms
    exact metacompactSpace_of_countable_of_t1Space
  have : NoetherianSpace X := noetherian ht
  have : ParacompactSpace X := paracompactSpace_of_compactSpace
  infer_instance

/-- Two indistinguishable points would allow arbitrary binary choices. -/
theorem t0_of_infinite [Infinite X] : T0Space X := by
  classical
  rw [t0Space_iff_not_inseparable]
  intro a b hne hab
  let e : ℕ ↪ X := Infinite.natEmbedding X
  let f : Set ℕ → X → X := fun S z ↦ if z ∈ e '' S then a else b
  have hf (S) : Continuous (f S) := by
    refine (continuous_congr_of_inseparable (g := fun _ ↦ b) ?_).mpr continuous_const
    intro x
    unfold f
    split
    · exact hab
    exact Inseparable.rfl
  apply no_injection (fun S ↦ ⟨f S, hf S⟩)
  intro S T he
  ext n
  have he' : f S (e n) = f T (e n) := DFunLike.congr_fun he _
  simp only [f, e.injective.mem_set_image] at he'
  split_ifs at he' <;> grind

end CountableEndomorphisms

/-- At a generic point a refinement of order one must contain the entire space. -/
theorem ultraconnected_of_generic_subpara [h : HasGenericPoint X] [s : SubparacompactSpace X] :
    UltraconnectedSpace X := by
  obtain ⟨p, hp⟩ := h.out
  constructor
  intro a b
  by_contra hne
  let U : Set (Set X) := {(closure {a})ᶜ, (closure {b})ᶜ}
  have hc : ⋃₀ U = univ := by
    simp [U, ← compl_inter, not_nonempty_iff_eq_empty.mp hne]
  obtain ⟨V, hv, hs⟩ := s.refineCover U (by
    rintro u (rfl | hu)
    · exact isClosed_closure.isOpen_compl
    · rw [mem_singleton_iff.mp hu]
      exact isClosed_closure.isOpen_compl) hc
  obtain ⟨n, hn⟩ := hs p
  have pick (x : X) : ∃ v ∈ V n, x ∈ v := mem_sUnion.mp (by rw [(hv n).cover]; trivial)
  obtain ⟨A, ha, ha'⟩ := pick a
  obtain ⟨B, hb, hb'⟩ := pick b
  have he : A = B := hn ⟨ha, (hp a).mem_open ((hv n).isOpen _ ha) ha'⟩
    ⟨hb, (hp b).mem_open ((hv n).isOpen _ hb) hb'⟩
  obtain ⟨u, hu, hsub⟩ := (hv n).refines _ ha
  rcases hu with rfl | hu
  · exact hsub ha' (subset_closure (mem_singleton _))
  rw [mem_singleton_iff.mp hu, he] at hsub
  exact hsub hb' (subset_closure (mem_singleton _))

/-- The added point is a cut point whenever its removal leaves a disconnected space. -/
theorem ClosedExtension.cut_of_disconnected (h : ¬ PreconnectedSpace X) :
    HasCutPoint (ClosedExtension X) := by
  refine { exists_point := ⟨point, ?_⟩ }
  rwa [← range_some, ← image_univ, isEmbedding_some.isInducing.isPreconnected_image,
    preconnectedSpace_iff_univ.symm]

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.HarvestedImplications
section _Consolidated_008

/-!
# Property implications from cardinal inequalities and open-problem solutions

The cardinal bounds are specialised to countability hypotheses. The remaining theorems
expose the general implications proved in the imported subject modules, retaining the
original proofs and their authorship there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.HarvestedImplications

open Cardinals OpenProblems.Solutions

variable {X : Type*} [TopologicalSpace X]

/-- A countable space has a base of cardinality at most the continuum. -/
theorem weightAtMostContinuum_of_countable [Countable X] : WeightAtMostContinuum X :=
  weight_le_continuum_iff.mp
    (weight_le_continuum_of_card_le_aleph0 (card_eq_aleph0_iff.mpr inferInstance).le)

/-- The Hajnal–Juhász inequality for first-countable ccc Hausdorff spaces. -/
theorem cardinal_le_continuum_of_ccc_firstCountable [T2Space X] [FirstCountableTopology X]
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : #X ≤ 𝔠 :=
  card_le_continuum_iff.mp
    (card_le_continuum_of_cellularity_le_aleph0_of_character_le_aleph0
      (cellularity_eq_aleph0_iff.mpr h).le (character_eq_aleph0_iff.mpr inferInstance).le)

/-- Strong local homogeneity suffices for countable dense homogeneity in complete metrics. -/
theorem cdh_of_completelyMetrizable_stronglyLocallyHomogeneous
    [IsCompletelyMetrizableSpace X] [StronglyLocallyHomogeneousSpace X] :
    CountableDenseHomogeneousSpace X :=
  StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous

/-- A scattered T₁ space is sober. -/
theorem sober_of_t1_scattered [T1Space X] [ScatteredSpace X] : SoberSpace X :=
  Sweep29BSober.soberSpace_of_scatteredSpace

/-- Open homeomorphism orbits in a scattered space imply discreteness. -/
theorem discrete_of_scattered_openOrbits [ScatteredSpace X] [OpenOrbitsSpace X] :
    DiscreteTopology X :=
  TbeOp5591.discrete_of_scattered_open_orbits

/-- Components give a countable base under separability. -/
theorem secondCountable_of_locallyConnected_zeroDimensional_separable
    [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [SeparableSpace X] :
    SecondCountableTopology X :=
  Sweep30E2Wedges.secondCountableTopology_of_locallyConnected_zeroDimensional_separable

/-- Components give a countable base under the Lindelöf hypothesis. -/
theorem secondCountable_of_locallyConnected_zeroDimensional_lindelof
    [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    SecondCountableTopology X :=
  Sweep30E2Wedges.secondCountableTopology_of_locallyConnected_zeroDimensional_lindelof

/-- A countable core-compact space carrying the Scott topology is second countable. -/
theorem secondCountable_of_countable_coreCompact_scott [Countable X] [CoreCompactSpace X]
    [ScottTopologySpace X] : SecondCountableTopology X :=
  TbeOp5139.secondCountableTopology_of_countable_of_coreCompact_of_scott

/-- Every first-countable Noetherian d-space is countable. -/
theorem countable_of_noetherian_dSpace_firstCountable [NoetherianSpace X] [DSpace X]
    [FirstCountableTopology X] : Countable X :=
  TbeOp5147.countable_of_noetherian_of_dSpace_of_firstCountable

/-- On a scattered T₁ P-space, the compact-open homeomorphism group is topological. -/
theorem compactOpenHomeoGroup_of_t1_pSpace_scattered [T1Space X] [PSpace X] [ScatteredSpace X] :
    CompactOpenHomeoGroup X :=
  TbeOp5661.compact_open

/-- Compact subsets of first-countable well-filtered coherent T₁ spaces are closed. -/
theorem kc_of_t1_wellFiltered_coherent_firstCountable [T1Space X] [WellFilteredSpace X]
    [CoherentSpace X] [FirstCountableTopology X] : KCSpace X :=
  TbeOp5145.kcSpace_of_t1_wellFiltered_coherent_firstCountable

end TopologyByExample.HarvestedImplications

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.HereditarySeparability
section _Consolidated_009

/-!
# Hereditary separability from closed and compact pieces

In a space of countable tightness, a subspace is separable as soon as its closure is.
Hence such a space is hereditarily separable once all its closed subspaces are separable.
A space covered by countably many hereditarily separable subspaces is hereditarily
separable.

A countably compact perfectly normal space is first countable, so it has countable
tightness. These facts give two reductions, with no separation axiom:

* a countably compact perfectly normal space which is not hereditarily separable has a
  closed nonseparable subspace;
* a σ-compact perfectly normal space which is not hereditarily separable has a compact
  nonseparable subspace.

## Main statements

* `separableSpace_of_separableSpace_closure`, `hereditarilySeparableSpace_of_iUnion`.
* `exists_isClosed_not_separableSpace`: the countably compact reduction.
* `exists_isCompact_not_separableSpace`: the σ-compact reduction.

The proof of separability from a separable closure generalizes
`PerfectNormal.separable_of_closure` from `PerfectNormal.Reductions` to arbitrary universes.
That proof was written by Codex (OpenAI's AI model) under the direction of Lucas Wiman.
Claude (Anthropic's AI model) adapted it and wrote the remaining proofs under the
direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A subset containing a countable set whose closure contains it is separable as a
subspace. -/
theorem separableSpace_coe_of_subset_closure {S D : Set X} (hD : D.Countable) (hDS : D ⊆ S)
    (hS : S ⊆ closure D) : SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, fun x ↦ ?_⟩⟩
  rw [closure_subtype, Subtype.image_preimage_val, inter_eq_right.mpr hDS]
  exact hS x.property

/-- In a space of countable tightness, a set with separable closure is separable. -/
theorem separableSpace_of_separableSpace_closure [CountablyTightSpace X] (A : Set X)
    [SeparableSpace (closure A)] : SeparableSpace A := by
  obtain ⟨D, hDc, hDA, hD⟩ := exists_countable_dense_subset (closure A)
  choose C hCA hCc hmem using fun d : D ↦ CountablyTightSpace.out A d.val (hDA d.property)
  have : Countable D := hDc.to_subtype
  have hDT : D ⊆ closure (⋃ d : D, C d) := fun d hd ↦
    closure_mono (subset_iUnion C ⟨d, hd⟩) (hmem ⟨d, hd⟩)
  exact separableSpace_coe_of_subset_closure (countable_iUnion hCc) (iUnion_subset hCA)
    (subset_closure.trans (hD.trans (closure_minimal hDT isClosed_closure)))

/-- A space of countable tightness whose closed subspaces are separable is hereditarily
separable. -/
theorem hereditarilySeparableSpace_of_separableSpace_closure [CountablyTightSpace X]
    (h : ∀ A : Set X, SeparableSpace (closure A)) : HereditarilySeparableSpace X :=
  ⟨fun A ↦ have := h A; separableSpace_of_separableSpace_closure A⟩

/-- A space covered by countably many hereditarily separable subspaces is hereditarily
separable. -/
theorem hereditarilySeparableSpace_of_iUnion {ι : Type*} [Countable ι] {K : ι → Set X}
    (hK : ⋃ i, K i = univ) (h : ∀ i, HereditarilySeparableSpace (K i)) :
    HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  have key (i : ι) : ∃ D : Set X, D.Countable ∧ D ⊆ S ∧ S ∩ K i ⊆ closure D := by
    have := (h i).out (Subtype.val ⁻¹' S)
    obtain ⟨t, htc, hts, htd⟩ := exists_countable_dense_subset (Subtype.val ⁻¹' S : Set (K i))
    refine ⟨Subtype.val '' t, htc.image _, ?_, ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact hts hy
    · rintro x ⟨hxS, hxK⟩
      exact closure_subtype.mp (htd (show (⟨x, hxK⟩ : K i) ∈ Subtype.val ⁻¹' S from hxS))
  choose D hDc hDS hD using key
  refine separableSpace_coe_of_subset_closure (countable_iUnion hDc) (iUnion_subset hDS)
    fun x hx ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hK ▸ mem_univ x : x ∈ ⋃ i, K i)
  exact closure_mono (subset_iUnion D i) (hD i ⟨hx, hi⟩)

/-- A countably compact perfectly normal space has countable tightness. -/
theorem countablyTightSpace_of_countablyCompactSpace_of_perfectlyNormalSpace
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] : CountablyTightSpace X :=
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  CompactHausdorff.sequential_countablyTight

/-- A countably compact perfectly normal space which is not hereditarily separable has a
closed nonseparable subspace. -/
theorem exists_isClosed_not_separableSpace [CountablyCompactSpace X] [PerfectlyNormalSpace X]
    (h : ¬HereditarilySeparableSpace X) : ∃ C : Set X, IsClosed C ∧ ¬SeparableSpace C := by
  have := countablyTightSpace_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  by_contra hc
  push Not at hc
  exact h (hereditarilySeparableSpace_of_separableSpace_closure fun A ↦ hc _ isClosed_closure)

/-- If every compact subspace of a perfectly normal space is separable, then every compact
subspace is hereditarily separable. -/
theorem hereditarilySeparableSpace_coe_of_isCompact [PerfectlyNormalSpace X] {K : Set X}
    (hK : IsCompact K) (h : ∀ C : Set X, IsCompact C → SeparableSpace C) :
    HereditarilySeparableSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have := countablyTightSpace_of_countablyCompactSpace_of_perfectlyNormalSpace (X := K)
  refine hereditarilySeparableSpace_of_separableSpace_closure fun A ↦ ?_
  have := h _ ((isClosed_closure (s := A)).isCompact.image continuous_subtypeVal)
  let g : closure A → (Subtype.val '' closure A : Set X) :=
    fun y ↦ ⟨y.val.val, y.val, y.property, rfl⟩
  refine separableSpace_of_isInducing_of_surjective (f := g) ?_ ?_
  · refine (IsInducing.of_comp_iff IsInducing.subtypeVal).1 ?_
    exact (IsInducing.subtypeVal.comp IsInducing.subtypeVal :
      IsInducing ((Subtype.val : K → X) ∘ (Subtype.val : closure A → K)))
  · rintro ⟨_, y, hy, rfl⟩
    exact ⟨⟨y, hy⟩, rfl⟩

/-- A σ-compact perfectly normal space whose compact subspaces are separable is
hereditarily separable. -/
theorem hereditarilySeparableSpace_of_sigmaCompactSpace [PerfectlyNormalSpace X]
    [SigmaCompactSpace X] (h : ∀ C : Set X, IsCompact C → SeparableSpace C) :
    HereditarilySeparableSpace X :=
  hereditarilySeparableSpace_of_iUnion (iUnion_compactCovering X) fun n ↦
    hereditarilySeparableSpace_coe_of_isCompact (isCompact_compactCovering X n) h

/-- A σ-compact perfectly normal space which is not hereditarily separable has a compact
nonseparable subspace. -/
theorem exists_isCompact_not_separableSpace [PerfectlyNormalSpace X] [SigmaCompactSpace X]
    (h : ¬HereditarilySeparableSpace X) : ∃ C : Set X, IsCompact C ∧ ¬SeparableSpace C := by
  by_contra hc
  push Not at hc
  exact h (hereditarilySeparableSpace_of_sigmaCompactSpace hc)

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.HewittSequential
section _Consolidated_010

/-!
# Sequentiality through double Jones corkscrews and Hewitt condensations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- In a double Jones space a sequentially closed set is closed on each chart,
and meeting arbitrarily remote levels forces the corresponding end. -/
theorem DoubleJones.Data.sequential {Y : Type*} [TopologicalSpace Y] [SequentialSpace Y]
    (d : DoubleJones.Data Y) : SequentialSpace (DoubleJones.Space d) := by
  refine ⟨fun S hs ↦ ?_⟩
  rw [← isOpen_compl_iff,d.isOpen_iff]
  refine ⟨fun n ↦ ?_,?_,?_⟩
  · rw [preimage_compl]
    exact (hs.preimage (d.continuous_chart n).seqContinuous).isClosed.isOpen_compl
  · intro h
    by_contra! bad
    choose m hm y hy using fun n : ℕ ↦ bad (-(n : ℤ))
    apply h
    refine hs (x := fun n ↦ d.chart (m n) (y n)) (fun n ↦ not_not.mp (hy n)) ?_
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨N,hN⟩ := (d.isOpen_iff.mp ho).2.1 hu
    filter_upwards [eventually_ge_atTop (-N).toNat] with n hn
    exact hN _ ((hm n).trans (by omega)) _
  · intro h
    by_contra! bad
    choose m hm y hy using fun n : ℕ ↦ bad (n : ℤ)
    apply h
    refine hs (x := fun n ↦ d.chart (m n) (y n)) (fun n ↦ not_not.mp (hy n)) ?_
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨N,hN⟩ := (d.isOpen_iff.mp ho).2.2 hu
    filter_upwards [eventually_ge_atTop N.toNat] with n hn
    exact hN _ (le_trans (by omega) (hm n)) _

/-- Tests on compact subsets suffice in a sequential space. -/
theorem kcSpace_onePoint_of_sequential {X : Type*} [TopologicalSpace X] [SequentialSpace X]
    [KCSpace X] : KCSpace (OnePoint X) :=
  kcSpace_onePoint_of_compactlyGeneratedSpace

namespace HewittBaseCondensation

/-- The final topology is determined by sequential spaces. -/
theorem sequential_condensed {B : Type} [TopologicalSpace B] [SequentialSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} :
    SequentialSpace (Condensed B attach) := by
  have := DoubleJones.Data.sequential BernsteinNiemytzkiCorkscrew.gluing
  refine ⟨fun S hs ↦ HewittBaseCondensation.isClosed_iff.mpr ⟨?_,fun i ↦ ?_⟩⟩
  · exact (hs.preimage continuous_base.seqContinuous).isClosed
  · exact (hs.preimage (continuous_copy i).seqContinuous).isClosed

/-- The condensation over the comb is sequential. -/
theorem sequential_comb : SequentialSpace HewittCondensedComb := sequential_condensed

/-- The condensation over the uniform-height cone is sequential. -/
theorem sequential_cone : SequentialSpace HewittCondensedBernsteinCone := by
  have : FirstCountableTopology (UniformCone BernsteinPlane.carrier) :=
    UniformCone.firstCountableTopology_iff.mpr inferInstance
  exact sequential_condensed

end HewittBaseCondensation

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.K3Pairs
section _Consolidated_011

/-!
# Compact Hausdorff subspace tests

Compact Hausdorff images suffice when the target is weak Hausdorff.
Local Hausdorffness suffices after restricting each compact Hausdorff
test map near individual points of its domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace CompactTests

/-- Singleton traces are closed in all Hausdorff subspaces. -/
theorem t1_of_three [h : KThree X] : T1Space X := by
  constructor
  intro x
  apply h.out
  intro K _ _
  by_cases hx : x ∈ K
  · rw [show (Subtype.val : K → X) ⁻¹' {x} = {⟨x, hx⟩} by ext; simp [Subtype.ext_iff]]
    exact isClosed_singleton
  · rw [show (Subtype.val : K → X) ⁻¹' {x} = ∅ by
      ext y
      exact iff_false_intro fun he ↦ hx ((show y.val = x from he) ▸ y.property)]
    exact isClosed_empty

/-- The compact Hausdorff tests in a cofinite space are finite. -/
theorem finite_of_three_cofinite [h : KThree X] [HasCofiniteTopology X] : Finite X := by
  have hc (A : Set X) : IsClosed A := by
    apply h.out
    intro K _ _
    have : HasCofiniteTopology K := HasCofiniteTopology.of_embedding IsEmbedding.subtypeVal
    have : Finite K := by
      by_contra he
      have := HasCofiniteTopology.hyperconnected he
      have : Subsingleton K := subsingleton_of_preirreducibleSpace_of_t2Space
      exact he inferInstance
    exact (toFinite _).isClosed
  by_contra he
  have := HasCofiniteTopology.hyperconnected he
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun x ↦
    isClosed_compl_iff.mp (hc _)
  have : Subsingleton X := subsingleton_of_preirreducibleSpace_of_t2Space
  exact he inferInstance

/-- Images of compact Hausdorff spaces in weak Hausdorff spaces are Hausdorff. -/
theorem hausdorff_image [WeakHausdorffSpace X] {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] {f : Y → X} (hf : Continuous f) : T2Space (range f) := by
  have : WeakHausdorffSpace (X × X) := weakHausdorff_prod
  let g : range f × range f → X × X := fun p ↦ (p.1.val, p.2.val)
  have hg : Continuous g := continuous_subtypeVal.comp continuous_fst |>.prodMk
    (continuous_subtypeVal.comp continuous_snd)
  have he : diagonal (range f) = g ⁻¹' range (fun y ↦ (f y, f y)) := by
    ext p
    constructor
    · intro h
      obtain ⟨y, hy⟩ := p.1.property
      exact ⟨y, Prod.ext hy (hy.trans (congrArg Subtype.val (show p.1 = p.2 from h)))⟩
    · rintro ⟨y, hy⟩
      exact Subtype.ext ((congrArg Prod.fst hy).symm.trans (congrArg Prod.snd hy))
  rw [t2_iff_isClosed_diagonal, he]
  exact (WeakHausdorffSpace.isClosed_range (hf.prodMk hf)).preimage hg

/-- A weak Hausdorff space generated by compact Hausdorff maps is generated by their images. -/
theorem three_of_cgwh (h : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) : KThree X := by
  obtain ⟨_, _⟩ := h
  constructor
  intro A ha
  apply CompactlyGeneratedSpace.isClosed'
  intro K _ _ _ f hf
  exact (ha _ (isCompact_range hf) (hausdorff_image hf)).preimage hf.rangeFactorization

/-- Compact test maps can be cut down to compact neighbourhoods with Hausdorff image. -/
theorem three_of_locallyHausdorff [CompactlyGeneratedSpace X] [h : LocallyHausdorffSpace X] :
    KThree X := by
  constructor
  intro A ha
  apply CompactlyGeneratedSpace.isClosed'
  intro K _ _ _ f hf
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro k hk
  obtain ⟨U, hu, ht⟩ := h.out (f k)
  obtain ⟨C, hck, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds k _
    (hf.continuousAt.preimage_mem_nhds hu)
  have ht' : T2Space (f '' C) := (IsEmbedding.inclusion (image_subset_iff.mpr hs)).t2Space
  obtain ⟨B, hb, he⟩ := isClosed_induced_iff.mp (ha _ (hc.image hf) ht')
  have hm (y : K) (hy : y ∈ C) : f y ∈ B ↔ f y ∈ A := by
    exact Set.ext_iff.mp he ⟨f y, mem_image_of_mem _ hy⟩
  have hn : f k ∈ Bᶜ := fun he ↦ hk ((hm k (mem_of_mem_nhds hck)).mp he)
  exact mem_of_superset (inter_mem hck ((hb.isOpen_compl.preimage hf).mem_nhds hn))
    fun y hy hy' ↦ hy.2 ((hm y hy.1).mpr hy')

end CompactTests

/-- A countable set in a sequentially discrete space is radially closed. -/
theorem countableSetsClosed_of_pseudo [h : RadialMore.Pseudo X] [d : SequentiallyDiscreteSpace X] :
    CountableSetsClosed X := by
  refine ⟨fun A ha ↦ h.out _ (RadialMore.countable_closed ha ?_)⟩
  intro f x hf ht
  obtain ⟨n, hn⟩ := (d.eventually_eq_of_tendsto f x ht).exists
  exact hn ▸ hf n

/-- If all countable sets are closed a countable dense subset must be the entire space. -/
theorem countable_of_separable_countableSetsClosed [SeparableSpace X] [h : CountableSetsClosed X] :
    Countable X := by
  obtain ⟨D, hd, hc⟩ := exists_countable_dense X
  have he : D = univ := (h.out D hd).closure_eq.symm.trans hc.closure_eq
  exact countable_univ_iff.mp (he ▸ hd)

/-- An infinite compact set would contain a closed infinite discrete subspace. -/
theorem anticompact_of_countableSetsClosed [h : CountableSetsClosed X] : AnticompactSpace X := by
  exact ⟨fun _ hk ↦ CountableSetsClosed.finite hk.isCountablyCompact⟩

private theorem compact_limit [CechCompleteSpace X] (x : X) :
    ∃ F : ℕ → Set X, (∀ n, F n ∈ 𝓝 x) ∧ (∀ n, IsClosed (F n)) ∧
      ∀ D : Set X, (∀ n, (D \ F n).Finite) → IsCompact ((⋂ n, F n) ∪ D) := by
  have := CechCompleteSpace.t35 (X := X)
  obtain ⟨U, hu, hc⟩ := CechCompleteSpace.covers (X := X)
  choose F hf hfc hsub using fun n ↦ exists_mem_nhds_isClosed_subset (hu n x)
  refine ⟨F, hf, hfc, fun D hd ↦ isCompact_iff_ultrafilter_le_nhds'.mpr ?_⟩
  intro g hg
  rcases g.le_cofinite_or_eq_pure with h | ⟨y, rfl⟩
  · have hm (n : ℕ) : F n ∈ g := by
      have hm' : (D \ F n)ᶜ ∈ (g : Filter X) := h (hd n).compl_mem_cofinite
      exact mem_of_superset (inter_mem hg hm') fun y hy ↦
        hy.1.elim (fun he ↦ mem_iInter.mp he n) fun he ↦ by_contra fun hn ↦ hy.2 ⟨he, hn⟩
    obtain ⟨y, hy⟩ := hc g fun n ↦ ⟨x, mem_of_superset (hm n) (hsub n)⟩
    exact ⟨y, Or.inl (mem_iInter.mpr fun n ↦ (hfc n).mem_of_tendsto
      (show Tendsto id (g : Filter X) (𝓝 y) from hy) (hm n)), hy⟩
  · exact ⟨y, hg, pure_le_nhds _⟩

/-- A complete sequence of covers supplies compact sets detecting each nonclosed set. -/
theorem CompactTests.three_of_cech [CechCompleteSpace X] : CompactTests.KThree X := by
  have := CechCompleteSpace.t35 (X := X)
  constructor
  intro A ha
  have hcl (K : Set X) (hk : IsCompact K) : IsCompact (A ∩ K) := by
    obtain ⟨C, hc, he⟩ := isClosed_induced_iff.mp (ha K hk inferInstance)
    have heq : A ∩ K = C ∩ K := by
      ext y
      exact ⟨fun h ↦ ⟨(Set.ext_iff.mp he ⟨y, h.2⟩).mpr h.1, h.2⟩,
        fun h ↦ ⟨(Set.ext_iff.mp he ⟨y, h.2⟩).mp h.1, h.2⟩⟩
    rw [heq]
    exact hk.inter_left hc
  apply isClosed_of_closure_subset
  intro x hx
  by_contra hn
  obtain ⟨F, hf, ho, hK⟩ := compact_limit x
  let K := ⋂ n, F n
  have hk : IsCompact K := by simpa [K] using hK ∅ (fun _ ↦ finite_empty.subset sdiff_subset)
  have hw : (A ∩ K)ᶜ ∈ 𝓝 x :=
    (hcl K hk).isClosed.isOpen_compl.mem_nhds fun h ↦ hn h.1
  obtain ⟨W, hxw, hwc, hws⟩ := exists_mem_nhds_isClosed_subset hw
  have hex (n : ℕ) : ∃ a ∈ A, a ∈ W ∧ ∀ i ≤ n, a ∈ F i := by
    have hfn : (⋂ i ∈ Iic n, F i) ∈ 𝓝 x :=
      (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hf i
    obtain ⟨a, ⟨ha', hs⟩, hA⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hxw hfn)
    exact ⟨a, hA, ha', fun i hi ↦ mem_iInter₂.mp hs i hi⟩
  choose a ha' hw' hs using hex
  have hc : IsCompact (K ∪ range a) := by
    apply hK
    intro n
    apply ((finite_Iio n).image a).subset
    rintro y ⟨⟨m, rfl⟩, hm⟩
    exact ⟨m, lt_of_not_ge fun h ↦ hm (hs m n h), rfl⟩
  have hc' := (hcl _ hc).inter_right hwc
  obtain ⟨y, ⟨⟨hy, -⟩, hy'⟩, hyK⟩ := hc'.inter_iInter_nonempty F ho fun t ↦ by
    let n := t.sup id
    exact ⟨a n, ⟨⟨ha' n, Or.inr (mem_range_self n)⟩, hw' n⟩,
      mem_iInter₂.mpr fun i hi ↦ hs n i (Finset.le_sup (f := id) hi)⟩
  exact hws hy' ⟨hy, hyK⟩

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.LutzerGDeltaDiagonal
section _Consolidated_012

/-!
# Linearly ordered spaces with a `Gδ` diagonal are metrizable

Lutzer's theorem: a linearly ordered space with a `Gδ` diagonal is
metrizable.

Write the diagonal as a decreasing intersection of open sets `Wₙ` of the square. For each point
`y` and each `n` choose a convex neighbourhood `Cₙ(y)` of `y` with `Cₙ(y) × Cₙ(y) ⊆ Wₙ`; the
interiors of these sets form a development. Indeed, if the `n`-th star of `x` were never inside a
neighbourhood `U` of `x`, it would contain points `zₙ ∉ U`, say infinitely many below `x`. With
`(c, x] ⊆ U`, each such `zₙ` lies at or below `c`, so by convexity `c ∈ Cₙ(yₙ)` together with `x`,
and `(x, c) ∈ Wₙ` for infinitely many, hence all, `n`; so `c = x`, a contradiction.

A linearly ordered space is monotonically normal, hence collectionwise normal, and a
collectionwise normal developable `T₁` space is metrizable by Bing's theorem.

The declarations are in the namespace `TopologyByExample.LutzerGDeltaDiagonal`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.LutzerGDeltaDiagonal

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- A linearly ordered space whose diagonal is the intersection of a decreasing sequence of open
sets is developable. -/
theorem developable (W : ℕ → Set (X × X)) (hWo : ∀ n, IsOpen (W n)) (hW : Antitone W)
    (hdiag : ∀ n (y : X), (y, y) ∈ W n) (heq : ∀ x y : X, (∀ n, (x, y) ∈ W n) → x = y) :
    Develop.Developable X := by
  have hex : ∀ n (y : X), ∃ C : Set X, C ∈ 𝓝 y ∧ OrdConnected C ∧ C ×ˢ C ⊆ W n := by
    intro n y
    obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 ((hWo n).mem_nhds (hdiag n y))
    refine ⟨ordConnectedComponent (u ∩ v) y, ordConnectedComponent_mem_nhds.2 (inter_mem hu hv),
      inferInstance, ?_⟩
    exact (Set.prod_mono (ordConnectedComponent_subset.trans inter_subset_left)
      (ordConnectedComponent_subset.trans inter_subset_right)).trans huv
  choose C hCn hCc hCW using hex
  refine ⟨⟨fun n y ↦ interior (C n y), fun n y ↦ ⟨isOpen_interior,
    mem_interior_iff_mem_nhds.2 (hCn n y)⟩, fun x U hU ↦ ?_⟩⟩
  by_contra hno
  push Not at hno
  choose y hxy hsub using hno
  choose z hzC hzU using fun n ↦ not_subset.1 (hsub n)
  have hxC (n : ℕ) : x ∈ C n (y n) := interior_subset (hxy n)
  have hzC' (n : ℕ) : z n ∈ C n (y n) := interior_subset (hzC n)
  have hzx (n : ℕ) : z n ≠ x := fun h ↦ hzU n (h ▸ mem_of_mem_nhds hU)
  -- a point `c ≠ x` lying in infinitely many of the sets `C n (y n)` with `x` gives a contradiction
  have key (c : X) (hc : c ≠ x) (hfreq : ∃ᶠ n in atTop, c ∈ C n (y n)) : False := by
    refine hc (heq x c fun m ↦ ?_).symm
    obtain ⟨n, hnm, hn⟩ := hfreq.forall_exists_of_atTop m
    exact hW hnm (hCW n (y n) ⟨hxC n, hn⟩)
  by_cases hbelow : ∃ᶠ n in atTop, z n < x
  · obtain ⟨n0, -, hn0⟩ := hbelow.forall_exists_of_atTop 0
    obtain ⟨c, hcx, hcU⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨z n0, hn0⟩
    refine key c hcx.ne (hbelow.mono fun n hn ↦ ?_)
    have hzc : z n ≤ c := not_lt.1 fun h ↦ hzU n (hcU ⟨h, hn.le⟩)
    exact (hCc n (y n)).out (hzC' n) (hxC n) ⟨hzc, hcx.le⟩
  · have habove : ∃ᶠ n in atTop, x < z n := by
      refine (not_frequently.1 hbelow).frequently.mono fun n hn ↦ ?_
      exact lt_of_le_of_ne (not_lt.1 hn) (hzx n).symm
    obtain ⟨n0, -, hn0⟩ := habove.forall_exists_of_atTop 0
    obtain ⟨c, hxc, hcU⟩ := exists_Ico_subset_of_mem_nhds hU ⟨z n0, hn0⟩
    refine key c hxc.ne' (habove.mono fun n hn ↦ ?_)
    have hzc : c ≤ z n := not_lt.1 fun h ↦ hzU n (hcU ⟨hn.le, h⟩)
    exact (hCc n (y n)).out (hxC n) (hzC' n) ⟨hxc.le, hzc⟩

/-- A linearly ordered space with a `Gδ` diagonal is metrizable. -/
theorem metrizableSpace (h : IsGδ (diagonal X)) : TopologicalSpace.MetrizableSpace X := by
  obtain ⟨W, hWo, hWeq⟩ := isGδ_iff_eq_iInter_nat.1 h
  let W' : ℕ → Set (X × X) := fun n ↦ ⋂ k ∈ Finset.range (n + 1), W k
  have hdev : Develop.Developable X := by
    refine developable W' (fun n ↦ isOpen_biInter_finset fun k _ ↦ hWo k)
      (fun m n hmn ↦ biInter_subset_biInter_left fun k hk ↦ ?_) (fun n y ↦ ?_) (fun x y hxy ↦ ?_)
    · simp only [Finset.coe_range, mem_Iio] at hk ⊢
      omega
    · have : (y, y) ∈ ⋂ n, W n := hWeq ▸ rfl
      exact mem_iInter₂.2 fun k _ ↦ mem_iInter.1 this k
    · have : (x, y) ∈ ⋂ n, W n := mem_iInter.2 fun k ↦
        mem_iInter₂.1 (hxy k) k (Finset.self_mem_range_succ k)
      rw [← hWeq] at this
      exact this
  have : GeneralizedOrderedSpace X :=
    generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
  have : MonotonicallyNormalSpace X := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  exact metrizable_of_collectionwise_developable

end TopologyByExample.LutzerGDeltaDiagonal

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.MultipleLimits
section _Consolidated_013

/-!
# Sequences with two limits in chains, extensions and doubled spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace MultipleLimits

variable {X Y : Type*} [TopologicalSpace X]

/-- An injective sequence in a common cofinite trace converges to both points. -/
theorem cofinite_trace [Infinite Y] (f : Y → X) {a b : X} (hne : a ≠ b)
    (ha : ∀ U : Set X, IsOpen U → a ∈ U → (f ⁻¹' U)ᶜ.Finite)
    (hb : ∀ U : Set X, IsOpen U → b ∈ U → (f ⁻¹' U)ᶜ.Finite) :
    ¬ UniqueSequentialLimitsSpace X := by
  intro h
  let e := Infinite.natEmbedding Y
  have ht := e.injective.tendsto_cofinite
  rw [Nat.cofinite_eq_atTop] at ht
  apply hne
  apply h.eq_of_tendsto (u := f ∘ e)
  · exact tendsto_nhds.mpr fun U ho hu ↦ ht (show f ⁻¹' U ∈ cofinite from ha U ho hu)
  · exact tendsto_nhds.mpr fun U ho hu ↦ ht (show f ⁻¹' U ∈ cofinite from hb U ho hu)

open CofiniteChain in
/-- Two points in a single cofinite link have common convergent sequences. -/
theorem chain (α : Type*) [Infinite α] : ¬ UniqueSequentialLimitsSpace (CofiniteChain α) := by
  obtain ⟨x,y,hxy⟩ := exists_pair_ne α
  exact cofinite_trace (link 0) (show link 0 x ≠ link 0 y from fun h ↦ hxy (link.inj h).2)
    (fun _ ho hu ↦ (CofiniteChain.isOpen_iff.mp ho).2 0 x hu)
    (fun _ ho hu ↦ (CofiniteChain.isOpen_iff.mp ho).2 0 y hu)

open CofiniteWithDiscreteTail in
/-- Distinct points of the tail are limits of a sequence on the cofinite line. -/
theorem tail : ¬ UniqueSequentialLimitsSpace CofiniteWithDiscreteTail := by
  apply cofinite_trace inl (inr_injective.ne (show (0 : ℕ) ≠ 1 by decide))
  all_goals
    exact fun U ho hu ↦ (CofiniteWithDiscreteTail.isOpen_iff.mp ho).resolve_left
      (Set.Nonempty.ne_empty ⟨_,hu⟩)

open Spaces.NovakCofiniteExtension in
/-- The extra summand supplies a sequence converging to every point. -/
theorem novak : ¬ UniqueSequentialLimitsSpace Space := by
  obtain ⟨a,b,h⟩ := exists_pair_ne A
  apply cofinite_trace (extra (X := NovakSpace.Carrier))
    (show extra a ≠ extra b from fun eq ↦ h (Sum.inr.inj eq))
  all_goals exact fun U ho hu ↦ ho.2 ⟨_,hu⟩

open Spaces.SparseGapGrid in
/-- A horizontal ray converges both to its starting point and to a predecessor. -/
theorem grid : ¬ UniqueSequentialLimitsSpace Spaces.SparseGapGrid.X := by
  let p : Spaces.SparseGapGrid.X := ⟨⟨0,0⟩⟩
  let q : Spaces.SparseGapGrid.X := ⟨⟨1,0⟩⟩
  have ht (x : Spaces.SparseGapGrid.X) (h : x.val ≤ q.val) :
      Tendsto (fun n : ℕ ↦ shift q n 0) atTop (𝓝 x) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    filter_upwards [Spaces.SparseGapGrid.isOpen_iff.mp ho x hu q h] with n hn
    exact hn.1
  intro h
  have he := h.eq_of_tendsto (ht p ⟨by decide, Or.inl rfl⟩) (ht q le_rfl)
  exact absurd (congrArg (fun x ↦ x.val.i) he) (by decide : (0 : ℤ) ≠ 1)

/-- A punctured neighbourhood in one copy also forced at another point. -/
theorem puncture [TopologicalSpace Y] (f : Y → X) (c : Y) {b : X} (hne : f c ≠ b)
    {u : ℕ → Y} (ht : Tendsto u atTop (𝓝[≠] c))
    (ha : ∀ U : Set X, IsOpen U → IsOpen (f ⁻¹' U))
    (hb : ∀ U : Set X, IsOpen U → b ∈ U →
      ∃ W : Set Y, IsOpen W ∧ c ∈ W ∧ ∀ y ∈ W, y ≠ c → f y ∈ U) :
    ¬ UniqueSequentialLimitsSpace X := by
  intro h
  apply hne
  apply h.eq_of_tendsto (u := f ∘ u)
  · exact ((continuous_def.mpr ha).tendsto c).comp (ht.mono_right nhdsWithin_le_nhds)
  · refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨W,hw,hc,hsub⟩ := hb U ho hu
    filter_upwards [ht (inter_mem_nhdsWithin _ (hw.mem_nhds hc))] with n hn
    exact hsub _ hn.2 hn.1

private theorem cantor_seq : ∃ u : ℕ → ℕ → Bool,
    Tendsto u atTop (𝓝[≠] (fun _ : ℕ ↦ false)) := by
  refine ⟨fun n i ↦ decide (n = i),tendsto_nhdsWithin_iff.mpr ⟨tendsto_pi_nhds.mpr ?_,?_⟩⟩
  · intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with n hn
    simp [hn.ne']
  · filter_upwards with n hn
    have he := congrFun (show (fun i ↦ decide (n = i)) = (fun _ ↦ false) from hn) n
    simp at he

open DispersionCantorChain in
/-- Points of layer zero converge to points of both layers zero and one. -/
theorem dispersion : ¬ UniqueSequentialLimitsSpace DispersionCantorChain := by
  let c : ℕ → Bool := fun _ ↦ false
  obtain ⟨u,ht⟩ := cantor_seq
  refine puncture (layer 0) c (b := layer 1 c) (by simp) ht
    (fun _ ho ↦ (DispersionCantorChain.isOpen_iff.mp ho).1 0) fun _ ho hu ↦ ?_
  obtain ⟨W,hw,hc,hh⟩ := (DispersionCantorChain.isOpen_iff.mp ho).2.2 0 c hu
  exact ⟨W,hw,hc,fun y hy h ↦ (hh y hy h).1⟩

open UltrafilterCantorChain in
/-- Points of layer one converge to points of both layers one and zero. -/
theorem ultra : ¬ UniqueSequentialLimitsSpace UltrafilterCantorChain := by
  let c : ℕ → Bool := fun _ ↦ false
  obtain ⟨u,ht⟩ := cantor_seq
  refine puncture (layer 1) c (b := layer 0 c) (by simp) ht
    (fun _ ho ↦ (UltrafilterCantorChain.isOpen_iff.mp ho).2.2.1 1) fun _ ho hu ↦ ?_
  exact ((UltrafilterCantorChain.isOpen_iff.mp ho).2.2.2.1 c hu).2

open T1NonLocallyConnectedBiconnected T1NonLocallyConnectedBiconnected.UltrafilterDoubleSpace

private theorem doubled [TopologicalSpace Y] {u : ℕ → Y} {y : Y} (ht : Tendsto u atTop (𝓝[≠] y)) :
    ¬ UniqueSequentialLimitsSpace (UltrafilterDoubleSpace Y) := by
  refine puncture base y (b := dup y) (by simp) ht
    (fun _ ho ↦ (UltrafilterDoubleSpace.isOpen_iff.mp ho).2.1) fun _ ho hu ↦ ?_
  obtain ⟨W,hw,hc,hh⟩ := ((UltrafilterDoubleSpace.isOpen_iff.mp ho).2.2 y hu).2
  exact ⟨W,hw,hc,fun _ hx h ↦ hh ⟨hx,h⟩⟩

/-- Both copies of zero are limits in the doubled rationals. -/
theorem rationals : ¬ UniqueSequentialLimitsSpace UltrafilterDoubledRationals := by
  obtain ⟨u,ht⟩ := Filter.exists_seq_tendsto (𝓝[≠] (0 : ℚ))
  exact doubled ht

/-- Fix a point of Rudin's space and use a punctured rational sequence. -/
theorem rudin : ¬ UniqueSequentialLimitsSpace UltrafilterDoubledRudinRationals := by
  obtain ⟨u,ht⟩ := Filter.exists_seq_tendsto (𝓝[≠] (0 : ℚ))
  obtain ⟨x⟩ := (inferInstance : Nonempty RudinDowker.Space)
  refine doubled (u := fun n ↦ (x,u n)) (y := (x,0)) (tendsto_nhdsWithin_iff.mpr ⟨?_,?_⟩)
  · exact tendsto_const_nhds.prodMk_nhds (ht.mono_right nhdsWithin_le_nhds)
  · filter_upwards [(tendsto_nhdsWithin_iff.mp ht).2] with n hn he
    exact hn (congrArg Prod.snd he)

end MultipleLimits

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.NetworkPairs
section _Consolidated_014

/-!
# Networks and refinements of open covers

Countable networks and k-networks let us thin out ω-covers and k-covers.
Products preserve σ-locally finite networks, giving a Gδ diagonal in
regular Hausdorff spaces with such a network.

For subparacompactness we turn locally finite disjoint closed families
refining an open cover into open refinements of order one along each family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace NetworkPairs

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

open CoverGames

private theorem thin (k : Kind) (N : Set (Set X)) (hc : N.Countable)
    (h : ∀ K : Set X, k.target K → ∀ U : Set X, IsOpen U → K ⊆ U →
      ∃ F ⊆ N, F.Finite ∧ K ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U) : CountableSubcover k X := by
  constructor
  intro U hu
  let A := {F : Set (Set X) | (F.Finite ∧ F ⊆ N) ∧ ∃ u ∈ U, ⋃₀ F ⊆ u}
  have : Countable A := (countable_ofPred_finite_subset hc).mono (fun _ hf ↦ hf.1)
  choose V hv hs using fun F : A ↦ F.property.2
  refine ⟨range V, range_subset_iff.mpr hv, countable_range _, ?_⟩
  intro K hk
  obtain ⟨u, hU, hK⟩ := hu.2.2.2 _ hk
  obtain ⟨F, hF, hf, hKF, hFu⟩ := h K hk u (hu.2.1 u hU) hK
  let a : A := ⟨F, ⟨hf, hF⟩, u, hU, hFu⟩
  exact ⟨_, mem_range_self a, hKF.trans (hs a)⟩

/-- Finite unions of network members suffice for finite subsets. -/
theorem omegaLindelof [CountableNetwork X] : CountableSubcover .omega X := by
  obtain ⟨N, hc, h⟩ := CountableNetwork.out (X := X)
  apply thin .omega N hc
  intro K hk U ho hs
  have : Finite K := hk
  choose V hv hx hu using fun x : K ↦ h x.val U ho (hs x.property)
  refine ⟨range V, range_subset_iff.mpr hv, finite_range _, fun x hK ↦ ?_,
    sUnion_subset (forall_mem_range.mpr hu)⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self _, hx ⟨x, hK⟩⟩

/-- A countable k-network supplies a countable subcover for each k-cover. -/
theorem kLindelof [CountableKNetwork X] : CountableSubcover .compact X := by
  obtain ⟨N, hc, h⟩ := CountableKNetwork.out (X := X)
  exact thin .compact N hc h

/-- Products of two σ-locally finite networks are σ-locally finite networks. -/
theorem prod [SigmaLocallyFiniteNetwork X] [SigmaLocallyFiniteNetwork Y] :
    SigmaLocallyFiniteNetwork (X × Y) := by
  obtain ⟨B, hB, hb⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  obtain ⟨C, hC, hc⟩ := SigmaLocallyFiniteNetwork.out (X := Y)
  let R (i j : ℕ) (p : B i × C j) := (p.1 : Set X) ×ˢ (p.2 : Set Y)
  refine ⟨fun n ↦ range (R n.unpair.1 n.unpair.2), ?_, ?_⟩
  · rintro ⟨x, y⟩ U ho hu
    obtain ⟨V, W, hv, hw, hx, hy, hs⟩ := isOpen_prod_iff.mp ho x y hu
    obtain ⟨b, hbi, hxb, hbv⟩ := hB x V hv hx
    obtain ⟨c, hcj, hyc, hcw⟩ := hC y W hw hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hbi
    obtain ⟨j, hj⟩ := mem_iUnion.mp hcj
    refine ⟨b ×ˢ c, mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩, ⟨hxb, hyc⟩,
      (prod_mono hbv hcw).trans hs⟩
    rw [Nat.unpair_pair]
    exact ⟨(⟨b, hi⟩, ⟨c, hj⟩), rfl⟩
  intro n
  apply LocallyFinite.on_range
  rintro ⟨x, y⟩
  obtain ⟨V, hv, hfv⟩ := hb n.unpair.1 x
  obtain ⟨W, hw, hfw⟩ := hc n.unpair.2 y
  refine ⟨V ×ˢ W, prod_mem_nhds hv hw, (hfv.prod hfw).subset ?_⟩
  rintro p ⟨z, hz, hzu⟩
  exact ⟨⟨z.1, hz.1, hzu.1⟩, ⟨z.2, hz.2, hzu.2⟩⟩

/-- Apply perfectness of the square to the closed diagonal. -/
theorem diagonal [RegularSpace X] [T2Space X] [SigmaLocallyFiniteNetwork X] :
    IsGδ (Set.diagonal X) := by
  have : SigmaLocallyFiniteNetwork (X × X) := prod
  have : GDeltaSpace (X × X) := GDeltaSpace.of_network
  exact GDeltaSpace.out isClosed_diagonal

/-- A locally finite disjoint family of closed sets carried by an open cover
gives an open refinement of order one at every point of the family. -/
theorem isolate {ι : Type*} {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) (F : ι → Set X) (hf : ∀ i, IsClosed (F i))
    (hl : LocallyFinite F) (hd : Pairwise (fun i j ↦ Disjoint (F i) (F j)))
    (hs : ∀ i, ∃ u ∈ U, F i ⊆ u) :
    ∃ V, OpenRefinement U V ∧ ∀ x ∈ ⋃ i, F i, {v ∈ V | x ∈ v}.Subsingleton := by
  choose A ha hfa using hs
  let W := fun i ↦ A i \ ⋃ j : {j // j ≠ i}, F j
  let V := range W ∪ range (fun u : U ↦ u.val \ ⋃ i, F i)
  have hw (i) (x) (hx : x ∈ F i) : x ∈ W i := by
    refine ⟨hfa i hx, ?_⟩
    intro h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact disjoint_left.mp (hd j.property) hj hx
  refine ⟨V, ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (⟨i, rfl⟩ | ⟨u, rfl⟩)
    · exact (ho _ (ha i)).sdiff ((hl.comp_injective Subtype.val_injective).isClosed_iUnion
        fun _ ↦ hf _)
    exact (ho _ u.property).sdiff (hl.isClosed_iUnion hf)
  · apply eq_univ_of_forall
    intro x
    by_cases h : x ∈ ⋃ i, F i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp h
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self i), hw i x hi⟩
    obtain ⟨u, hu, hx⟩ := Refinements.member hc x
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self (⟨u, hu⟩ : U)), hx, h⟩
  · rintro _ (⟨i, rfl⟩ | ⟨u, rfl⟩)
    · exact ⟨_, ha i, sdiff_subset⟩
    exact ⟨_, u.property, sdiff_subset⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  have hw' (v : Set X) (h : v ∈ V) (hv : x ∈ v) : v = W i := by
    rcases h with ⟨j, rfl⟩ | ⟨u, rfl⟩
    · by_cases he : i = j
      · rw [he]
      exact (hv.2 (mem_iUnion.mpr ⟨⟨i, he⟩, hi⟩)).elim
    exact (hv.2 (mem_iUnion.mpr ⟨i, hi⟩)).elim
  exact fun _ h _ k ↦ (hw' _ h.1 h.2).trans (hw' _ k.1 k.2).symm

/-- A locally finite family can be covered by countably many stages of order one
if the members are Fσ and the unions of earlier members are Gδ. -/
theorem separate_layer {ι : Type*} {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) (L : ι → Set X) (hl : LocallyFinite L)
    (hs : ∀ i, ∃ u ∈ U, L i ⊆ u)
    (hL : ∀ i, IsGδ (L i)ᶜ)
    (hu : ∀ i : ι, IsGδ (⋃ j : {j : ι // WellOrderingRel j i}, L j.val)) :
    ∃ V : ℕ → Set (Set X), (∀ n, OpenRefinement U (V n)) ∧
      ∀ x ∈ ⋃ i, L i, ∃ n, {v ∈ V n | x ∈ v}.Subsingleton := by
  let D := fun i ↦ L i \ ⋃ j : {j : ι // WellOrderingRel j i}, L j.val
  have hg (i) : IsGδ (D i)ᶜ := by
    rw [show (D i)ᶜ = (L i)ᶜ ∪ ⋃ j : {j : ι // WellOrderingRel j i}, L j.val by
      simp [D, sdiff_eq]]
    exact (hL i).union (hu i)
  choose W hw he using fun i ↦ isGδ_iff_eq_iInter_nat.mp (hg i)
  let F (n : ℕ) (i) := (W i n)ᶜ
  have hF (i) : D i = ⋃ n, F n i := by
    simpa [F] using congrArg (fun s : Set X ↦ sᶜ) (he i)
  have sub (n i) : F n i ⊆ D i := by rw [hF]; exact subset_iUnion (fun k ↦ F k i) n
  have pair (n) : Pairwise (fun i j ↦ Disjoint (F n i) (F n j)) := by
    intro i j hne
    apply disjoint_left.mpr
    intro x hx hy
    have hi := sub n i hx
    have hj := sub n j hy
    rcases trichotomous_of WellOrderingRel i j with h | h | h
    · exact hj.2 (mem_iUnion.mpr ⟨⟨i, h⟩, hi.1⟩)
    · exact hne h
    exact hi.2 (mem_iUnion.mpr ⟨⟨j, h⟩, hj.1⟩)
  have sub' (n i) : F n i ⊆ L i := (sub n i).trans sdiff_subset
  choose V hv hp using fun n ↦ isolate ho hc (F n) (fun i ↦ (hw i n).isClosed_compl)
    (hl.subset (sub' n)) (pair n) (fun i ↦ (hs i).imp fun _ h ↦ ⟨h.1, (sub' n i).trans h.2⟩)
  refine ⟨V, hv, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hmin⟩ := (WellOrderingRel.isWellOrder (α := ι)).wf.has_min
    {i | x ∈ L i} (mem_iUnion.mp hx)
  have hd : x ∈ D i := by
    refine ⟨hi, ?_⟩
    intro h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact hmin j.val hj j.property
  obtain ⟨n, hn⟩ := mem_iUnion.mp ((hF i) ▸ hd)
  exact ⟨n, hp n x (mem_iUnion.mpr ⟨i, hn⟩)⟩

/-- Close the network sets, refining a cover layer by layer. -/
theorem subpara_network [RegularSpace X] [SigmaLocallyFiniteNetwork X] :
    SubparacompactSpace X := by
  constructor
  intro U ho hc
  have : GDeltaSpace X := GDeltaSpace.of_network
  obtain ⟨N, hN, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let I (n : ℕ) := {a : N n // ∃ u ∈ U, closure (a : Set X) ⊆ u}
  let L (n : ℕ) (i : I n) := closure (i.val.val)
  have lf (n) : LocallyFinite (L n) := (hl n).closure.comp_injective Subtype.val_injective
  choose V hv hp using fun n ↦ separate_layer ho hc (L n) (lf n) (fun i ↦ i.property)
    (fun _ ↦ isClosed_closure.isOpen_compl.isGδ)
    (fun _ ↦ GDeltaSpace.out (((lf n).comp_injective Subtype.val_injective).isClosed_iUnion
      (fun _ ↦ isClosed_closure)))
  refine ⟨fun k ↦ V k.unpair.1 k.unpair.2, fun _ ↦ hv _ _, ?_⟩
  intro x
  obtain ⟨u, hu, hx⟩ := Refinements.member hc x
  obtain ⟨B, hb, hbc, hbu⟩ := exists_mem_nhds_isClosed_subset ((ho u hu).mem_nhds hx)
  obtain ⟨a, ha, hxa, hab⟩ := hN x _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hb)
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  let i : I n := ⟨⟨a, hn⟩, u, hu, (closure_minimal (hab.trans interior_subset) hbc).trans hbu⟩
  obtain ⟨m, hm⟩ := hp n x (mem_iUnion.mpr ⟨i, subset_closure hxa⟩)
  exact ⟨Nat.pair n m, by simpa using hm⟩

/-- A subordinate partition of unity provides a locally finite cover by cozero sets. -/
theorem subpara_normal [NormalSpace X] [ParacompactSpace X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨f, hf⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ
    (fun i : U ↦ i.val) (fun i ↦ ho _ i.property) (by simpa [sUnion_eq_iUnion] using hc.ge)
  obtain ⟨V, hv, hp⟩ := separate_layer ho hc (fun i ↦ Function.support (f i)) f.locallyFinite
    (fun i ↦ ⟨i.val, i.property, subset_closure.trans (hf i)⟩)
    (fun i ↦ by
      rw [show (Function.support (f i))ᶜ = f i ⁻¹' {0} by ext; simp]
      exact (isClosed_singleton (x := (0 : ℝ))).isGδ.preimage (f i).continuous)
    (fun _ ↦ (isOpen_iUnion fun _ ↦ (f _).continuous.isOpen_support).isGδ)
  refine ⟨V, hv, fun x ↦ hp x ?_⟩
  obtain ⟨i, hi⟩ := f.exists_pos (mem_univ x)
  exact mem_iUnion.mpr ⟨i, hi.ne'⟩

private theorem development [Develop.Developable X] : Nonempty (Development X) := by
  obtain ⟨V, hv, hs⟩ := Develop.Developable.out (X := X)
  refine ⟨⟨fun n ↦ range (V n), fun n ↦ forall_mem_range.mpr fun x ↦ (hv n x).1,
    fun n ↦ eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, (hv n x).2⟩,
    fun x U ho hx ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := hs x U (ho.mem_nhds hx)
  exact ⟨n, forall_mem_range.mpr hn⟩

/-- A development supplies countably many discrete closed families for any cover. -/
theorem subpara_developable [Develop.Developable X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨D⟩ := development (X := X)
  obtain ⟨F, hf, hd, hs, he⟩ := D.exists_discrete_closed_refinement (fun u : U ↦ u.val)
    (fun u ↦ ho _ u.property) (fun x ↦ by
      obtain ⟨u, hu, hx⟩ := Refinements.member hc x
      exact ⟨⟨u, hu⟩, hx⟩)
  choose V hv hp using fun n ↦ isolate ho hc (F n) (hf n) (hd n).locallyFinite
    (hd n).pairwiseDisjoint fun i ↦ ⟨_, i.property, hs n i⟩
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x)
  exact ⟨n, hp n x hn⟩

/-- Apply discrete closed refinement to the covers of the development itself. -/
theorem network_developable [Develop.Developable X] : SigmaLocallyFiniteNetwork X := by
  obtain ⟨D⟩ := development (X := X)
  choose F hf hd hs he using fun n ↦ D.exists_discrete_closed_refinement
    (fun u : D.cover n ↦ u.val) (fun u ↦ D.isOpen n _ u.property) (fun x ↦ by
      obtain ⟨u, hu, hx⟩ := D.exists_mem n x
      exact ⟨⟨u, hu⟩, hx⟩)
  refine ⟨fun k ↦ range (F k.unpair.1 k.unpair.2), ?_,
    fun k ↦ (hd k.unpair.1 k.unpair.2).locallyFinite.on_range⟩
  intro x U ho hx
  obtain ⟨n, hn⟩ := D.refines x U ho hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp ((he n).symm ▸ mem_univ x)
  obtain ⟨i, hi⟩ := mem_iUnion.mp hm
  refine ⟨_, mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩, hi,
    (hs n m i).trans (hn _ i.property ((hs n m i) hi))⟩
  rw [Nat.unpair_pair]
  exact mem_range_self i

/-- A cover member containing the focal point covers the entire space. -/
theorem ultra_focal [h : HasFocalPoint X] : UltraparacompactSpace X := by
  obtain ⟨p, hp⟩ := h.out
  constructor
  intro U ho hc
  obtain ⟨u, hu, hx⟩ := Refinements.member hc p
  have he : u = univ := eq_univ_of_forall fun x ↦ (hp x).mem_open (ho _ hu) hx
  subst u
  refine ⟨fun _ ↦ {univ}, fun _ ↦ ⟨?_, by simp, ?_⟩, fun _ ↦ ?_⟩
  · simp
  · exact fun v _ ↦ ⟨_, hu, subset_univ v⟩
  exact fun _ h _ k ↦ (mem_singleton_iff.mp h.1).trans (mem_singleton_iff.mp k.1).symm

open Cardinal in
/-- In a nondiscrete space of at most two points, every neighbourhood of a
nonisolated point contains the entire space. -/
theorem focal_small (hs : ¬ 3 ≤ #X) (hd : ¬ DiscreteTopology X) : HasFocalPoint X := by
  obtain ⟨p, hp⟩ := not_forall.mp (mt discreteTopology_iff_isOpen_singleton.mpr hd)
  refine ⟨p, fun x ↦ specializes_iff_forall_open.mpr ?_⟩
  intro U ho hx
  by_contra hn
  have h : 1 < #U := lt_of_not_ge fun h ↦ hp
    (((mk_le_one_iff_set_subsingleton.mp h).eq_singleton_of_mem hx) ▸ ho)
  apply hs
  apply le_trans _ (mk_subtype_le (· ∈ insert x U))
  rw [mk_insert hn]
  exact (show (3 : Cardinal) = 2 + 1 by norm_num).le.trans
    (add_le_add (two_le_iff_one_lt.mpr h) le_rfl)

/-- In an uncountable cofinite space any countably many nonempty open sets
have a common point. -/
theorem countable_cofinite [hc : HasCofiniteTopology X] [hs : SubparacompactSpace X] :
    Countable X := by
  by_contra h
  have : Uncountable X := ⟨h⟩
  have : T1Space X := HasCofiniteTopology.t1
  obtain ⟨p, q, hpq⟩ := exists_pair_ne X
  apply not_subpara_of_common_point hpq _ hs
  intro A B ha hb
  have aux {x : X} {s : Set X} (h : s ∈ 𝓝 x) : sᶜ.Countable := by
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
    exact ((hc.out V).mp ho ⟨x, hx⟩).countable.mono (compl_subset_compl.mpr hv)
  have hn : (⋃ n, (A n)ᶜ ∪ (B n)ᶜ).Countable :=
    countable_iUnion fun n ↦ (aux (ha n)).union (aux (hb n))
  obtain ⟨x, _, hx⟩ := not_subset.mp (fun h ↦ not_countable_univ (hn.mono h))
  exact ⟨x, fun n ↦ ⟨by_contra fun ha ↦ hx (mem_iUnion.mpr ⟨n, .inl ha⟩),
    by_contra fun hb ↦ hx (mem_iUnion.mpr ⟨n, .inr hb⟩)⟩⟩

end NetworkPairs

end TopologyByExample

end

end _Consolidated_014
