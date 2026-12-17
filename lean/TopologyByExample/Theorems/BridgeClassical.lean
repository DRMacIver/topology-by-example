/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.SparseTwin025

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

variable {B : Type*} [TopologicalSpace B]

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
    let f : BiconnectedBridge.Ord → range (mark (B := B)) := fun x ↦ ⟨mark x, mem_range_self x⟩
    have hf : Function.Injective f := fun _ _ h ↦ hi (congrArg Subtype.val h)
    simpa only [Cardinal.lift_continuum, Cardinal.lift_uzero] using
      (Cardinal.lift_le.mpr ordinary_large).trans (Cardinal.lift_mk_le'.mpr ⟨⟨f, hf⟩⟩)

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

private theorem tight_pull {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [h : CountablyTightSpace Y] {A : Set X} {f : Y → X} (hf : Continuous f) :
    IsClosed (f ⁻¹' {y | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}) := by
  apply isClosed_of_closure_subset
  intro y hy
  obtain ⟨T,ht,hc,hcl⟩ := h.out _ _ hy
  have : Countable T := hc.to_subtype
  choose C hs hn hd using fun t : T ↦
    (show ∃ C ⊆ A, C.Countable ∧ f t ∈ closure C from ht t.property)
  refine ⟨⋃ t, C t,iUnion_subset hs,countable_iUnion hn,?_⟩
  change y ∈ f ⁻¹' closure (⋃ t, C t)
  exact closure_minimal (fun t ht' ↦
    closure_mono (subset_iUnion C ⟨t,ht'⟩) (hd ⟨t,ht'⟩)) (isClosed_closure.preimage hf) hcl

omit [T1Space B] [Nonempty B] in
/-- The bridge tree over a countably tight starting space is countably tight. -/
theorem tight [CountablyTightSpace B] : CountablyTightSpace (BiconnectedBridgeTree B) := by
  refine ⟨fun A x hx ↦ ?_⟩
  let D := {y : BiconnectedBridgeTree B | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  have hA : A ⊆ D := fun y hy ↦
    ⟨{y},singleton_subset_iff.mpr hy,countable_singleton _,subset_closure rfl⟩
  let := tight_bridge
  exact closure_minimal hA
    (isClosed_iff.mpr ⟨tight_pull continuous_base, fun w ↦ tight_pull (continuous_copy w)⟩) hx

omit [T1Space B] [Nonempty B] in
/-- A first-countable starting space suffices for countable tightness. -/
theorem tight_of_first [FirstCountableTopology B] :
    CountablyTightSpace (BiconnectedBridgeTree B) := by
  let : CountablyTightSpace B := CompactHausdorff.sequential_countablyTight
  exact tight

end TopologyByExample.BiconnectedBridgeTree
