/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LiphamBouquet
public import TopologyByExample.Theorems.BridgePort
public import TopologyByExample.Operators.ApexWedgeCover

/-!
# Adding an open Baire subspace to a bridge tree

Choose a closed discrete set of marks in the punctured fan meeting every
nonempty clopen set. Attach a fresh fan along the corresponding marks on
a row of the tree. Folding it onto that row preserves the large intersection
property of the apexes, while the fresh fan is open away from its marks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter Function
namespace TopologyByExample.FanDecoration
open BiconnectedBridge KnasterKuratowski ApexWedge LiphamBouquet

theorem rim_count : rim.Countable := by
  have h : (fun z : Z ↦ z.val.1) '' rim ⊆ endpoints := by
    rintro _ ⟨z, hz, rfl⟩
    exact z.property.2.2.mpr ⟨0, Rat.cast_zero.trans (show z.val.2 = 0 from hz).symm⟩
  refine countable_of_injective_of_countable_image ?_ (countable_endpoints.mono h)
  intro z hz y hy he
  exact Subtype.ext (Prod.ext he ((show z.val.2 = 0 from hz).trans (show y.val.2 = 0 from hy).symm))

/-- Number the feet injectively. -/
def code : ↥rim ↪ ℕ :=
  letI : Countable ↥rim := rim_count.to_subtype
  ⟨_, (Countable.exists_injective_nat ↥rim).choose_spec⟩

/-- The lower height bound for each mark. -/
def bound (n : ℕ) : ℝ := max (1 / 4) (1 / 2 - 1 / (n + 1 : ℝ))

theorem selectPoint (x : ↥rim) :
    ∃ z : Z, z.val.1 = x.val.val.1 ∧ bound (code x) < z.val.2 := by
  have h : bound (code x) < 1 / 2 := max_lt (by norm_num) (sub_lt_self _ (by positivity))
  obtain ⟨t,ht,hl,hu,_⟩ := exists_height_gt (x.val.val.1 ∈ endpoints) h one_pos
  have hp : 1 / 4 < t := lt_of_le_of_lt (le_max_left _ _) hl
  exact ⟨⟨(x.val.val.1,t),x.val.property.1,⟨by linarith,hu⟩,ht.symm⟩,rfl,hl⟩

/-- Mark a high point on each endpoint leg. -/
def mark (x : ↥rim) : Z := (selectPoint x).choose

private theorem local_marks : LocallyFinite fun x ↦ ({mark x} : Set Z) := by
  intro z
  obtain ⟨a,hz,ha⟩ := exists_between (snd_lt_of_mem_params z.property)
  have ht : Tendsto (fun n : ℕ ↦ 1 / 2 - 1 / (n + 1 : ℝ)) atTop (𝓝 (1 / 2)) := by
    simpa using (tendsto_const_nhds (x := (1 / 2 : ℝ))).sub
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  obtain ⟨N,hN⟩ := eventually_atTop.mp (ht.eventually (lt_mem_nhds ha))
  have hc : Continuous (fun y : Z ↦ y.val.2) := continuous_subtypeVal.snd
  refine ⟨_,(isOpen_lt hc (continuous_const (y := a))).mem_nhds hz,
    ((finite_Iio N).preimage code.injective.injOn).subset ?_⟩
  rintro x ⟨y,rfl,hy⟩
  by_contra hn
  have hb := (selectPoint x).choose_spec.2
  exact (show (mark x).val.2 < a from hy).not_ge
    ((hN (code x) (le_of_not_gt hn)).le.trans ((le_max_right (1 / 4) _).trans hb.le))

/-- Include the point used to attach a row to an apex. -/
def marks : Set Z := insert q (range mark)

theorem closed_marks (s : Set Z) (hs : s ⊆ marks) : IsClosed s := by
  have he : s = (s ∩ {q}) ∪ ⋃ x : ↥(mark ⁻¹' s), {mark x.val} := by
    ext z
    constructor
    · intro h
      rcases hs h with rfl | ⟨x,rfl⟩
      · exact Or.inl ⟨h,rfl⟩
      exact Or.inr (mem_iUnion.mpr ⟨⟨x,h⟩,rfl⟩)
    rintro (h | h)
    · exact h.1
    obtain ⟨x,rfl⟩ := mem_iUnion.mp h
    exact x.property
  rw [he]
  exact (subsingleton_singleton.anti inter_subset_right).isClosed.union
    ((local_marks.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_singleton)

theorem hits {V : Set Z} (hv : IsClopen V) (hn : V.Nonempty) : (V ∩ marks).Nonempty := by
  obtain ⟨x,hx,hr⟩ := clopen_hits_rim hv hn
  let a : ↥rim := ⟨x,hr⟩
  exact ⟨mark a,mem_of_isClopen hv (selectPoint a).choose_spec.1.symm hx,Or.inr (mem_range_self _)⟩

theorem foot : p ∉ marks := by
  rintro (h | ⟨x,h⟩)
  · exact p_ne_q h
  have ht : 1 / 4 < (mark x).val.2 :=
    lt_of_le_of_lt (le_max_left _ _) (selectPoint x).choose_spec.2
  rw [h] at ht
  exact (by norm_num : ¬ (1 / 4 : ℝ) < 0) ht

variable {J : Type} {U : Ultrafilter J}
variable {Y : Type} [TopologicalSpace Y]

/-- A row must avoid the ports away from the marks. -/
structure Row (F : IndexedFrame U Y) where
  /-- The original fan. -/
  f : Z → Y
  /-- The map of the fan into the tree is continuous. -/
  cont : Continuous f
  /-- Each point has at most one preimage in this row. -/
  inj : Injective f
  /-- Only marked points can meet the ports. -/
  avoid : ∀ z, f z ∈ range F.a → z ∈ marks
  /-- The images of the marks form a closed discrete set. -/
  closed : ∀ s ⊆ marks, IsClosed (f '' s)

variable {F : IndexedFrame U Y} (R : Row F)

/-- Attach a second copy of the row along the marks. -/
abbrev Space := ApexWedge (R.f ∘ (Subtype.val : ↥marks → Z)) Subtype.val

theorem leftClosed : IsClosedEmbedding (left : Y → Space R) :=
  closed_left Subtype.val_injective fun _ ↦ closed_marks _ (fun _ ⟨z,_,e⟩ ↦ e ▸ z.property)

theorem rightClosed : IsClosedEmbedding (right : Z → Space R) := by
  apply closed_right (R.inj.comp Subtype.val_injective) Subtype.val_injective
  intro s
  rw [image_comp]
  exact R.closed _ (fun _ ⟨z,_,e⟩ ↦ e ▸ z.property)

instance [PerfectlyNormalSpace Y] : PerfectlyNormalSpace (Space R) := by
  apply ApexWedge.perfectlyNormal (R.inj.comp Subtype.val_injective) Subtype.val_injective
  · intro s
    rw [image_comp]
    exact R.closed _ (fun _ ⟨z,_,e⟩ ↦ e ▸ z.property)
  exact fun _ ↦ closed_marks _ (fun _ ⟨z,_,e⟩ ↦ e ▸ z.property)

instance [ParacompactSpace Y] : ParacompactSpace (Space R) := by
  let : ParacompactSpace Z := paracompactSpace_of_pseudoMetrizableSpace
  apply ApexWedge.paracompact (R.inj.comp Subtype.val_injective) Subtype.val_injective
  · intro s
    rw [image_comp]
    exact R.closed _ (fun _ ⟨z,_,e⟩ ↦ e ▸ z.property)
  exact fun _ ↦ closed_marks _ (fun _ ⟨z,_,e⟩ ↦ e ▸ z.property)

instance [T1Space Y] : T1Space (Space R) where
  t1 x := by
    cases x with
    | left y => simpa using (leftClosed R).isClosedMap {y} isClosed_singleton
    | extra z hz =>
      have h : (right z : Space R) = extra z hz := by rw [right,dite_eq_right hz]
      simpa only [image_singleton,h] using (rightClosed R).isClosedMap {z} isClosed_singleton

private theorem meets {U : Set (Space R)} (ho : IsClopen U) (hn : U.Nonempty) :
    (left ⁻¹' U).Nonempty := by
  obtain ⟨x,hx⟩ := hn
  rcases (show x ∈ (range left ∪ range right : Set (Space R)) by rw [cover]; trivial)
    with ⟨y,rfl⟩ | ⟨z,rfl⟩
  · exact ⟨y,hx⟩
  obtain ⟨w,hw,hm⟩ := hits (ho.preimage continuous_right) ⟨z,hx⟩
  rw [mem_preimage,glue Subtype.val_injective (⟨w,hm⟩ : ↥marks)] at hw
  exact ⟨_,hw⟩

instance [PreconnectedSpace Y] : PreconnectedSpace (Space R) := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  by_contra! h
  obtain ⟨y,hy⟩ := meets R hu.compl (Set.nonempty_compl.mpr h.2)
  exact hy (show y ∈ left ⁻¹' U by
    rw [(hu.preimage continuous_left).eq_univ (meets R hu h.1)]; trivial)

/-- Fold the second copy back onto its original row. -/
def fold : Space R → Y
  | .left y => y
  | .extra z _ => R.f z

theorem fold_right (z : Z) : fold R (right z) = R.f z := by
  rw [right]
  split
  · rename_i h
    exact congrArg R.f h.choose_spec
  rfl

theorem continuous_fold : Continuous (fold R) := by
  apply continuous_def.mpr
  intro s hs
  exact ⟨hs, by
    rw [← preimage_comp, show fold R ∘ right = R.f from funext (fold_right R)]
    exact hs.preimage R.cont⟩

/-- The same ports witness the large intersection property after attachment. -/
def frame [T1Space Y] : IndexedFrame U (Space R) where
  free := F.free
  a := left ∘ F.a
  inj := (leftClosed R).injective.comp F.inj
  closed s hs := by
    rw [← image_preimage_eq_of_subset (hs.trans (range_comp_subset_range _ _))]
    apply (leftClosed R).isClosedMap
    apply F.closed
    rintro y hy
    obtain ⟨i,hi⟩ := hs hy
    exact ⟨i,left.inj hi⟩
  large := by
    intro C hc hn
    have hns : ¬(fold R '' C).Subsingleton := by
      intro h
      obtain ⟨x,hx⟩ := Set.ne_empty_iff_nonempty.mp (show C ≠ ∅ from
        fun e ↦ hn (e.symm ▸ subsingleton_empty))
      have hfin : C.Finite := by
        have hsub : C ⊆ insert (left (fold R x)) (right '' (R.f ⁻¹' {fold R x})) := by
          intro y hy
          have he := h (mem_image_of_mem _ hy) (mem_image_of_mem _ hx)
          cases y with
          | left y => exact Or.inl (congrArg left he)
          | extra z hz => exact Or.inr ⟨z,he,by rw [right,dite_eq_right hz]⟩
        exact (((subsingleton_singleton.preimage R.inj).finite.image _).insert _).subset hsub
      exact hn (hc.isDiscrete_iff_subsingleton.mp hfin.isDiscrete)
    refine Filter.mem_of_superset (F.large (hc.image _ (continuous_fold R).continuousOn) hns) ?_
    rintro i ⟨(y | ⟨z,hz⟩),hy,e⟩
    · change y = F.a i at e
      exact (show left (F.a i) ∈ C by rw [← e]; exact hy)
    exact (hz ⟨⟨z,R.avoid z ⟨i,e.symm⟩⟩,rfl⟩).elim

/-- The fresh fan off its marks is open. -/
theorem open_right {s : Set Z} (ho : IsOpen s) (hs : s ⊆ marksᶜ) :
    IsOpen ((right : Z → Space R) '' s) := by
  rw [open_iff,preimage_image_eq _ (rightClosed R).injective]
  refine ⟨?_,ho⟩
  convert isOpen_empty (X := Y) using 1
  apply eq_empty_iff_forall_notMem.mpr
  rintro x ⟨z,hz,he⟩
  obtain ⟨i,_,rfl⟩ := (cross Subtype.val_injective _ _).mp he.symm
  exact hs hz i.property

private theorem off_marks {z : Z} (hz : z ∉ marks) :
    (right z : Space R) ∉ range left := by
  rintro ⟨x,hx⟩
  obtain ⟨i,_,rfl⟩ := (cross Subtype.val_injective _ _).mp hx
  exact hz i.property

/-- Any bouquet with a nonempty label space has an open Baire subspace. -/
theorem second [T1Space Y] (B : Type*) [TopologicalSpace B] [Nonempty B] :
    ¬IsMeagre (univ : Set (Over (frame R) B)) := by
  let b := Classical.arbitrary B
  let f : Z → Over (frame R) B := PortBouquet.copy B (port (frame R)) b ∘ right
  have hf : Continuous f := (PortAdjunction.continuous_copy _).comp continuous_right
  let g : ↥(marksᶜ : Set Z) → Over (frame R) B := f ∘ Subtype.val
  have hg : IsOpenMap g := by
    intro U hu
    rw [show g = PortBouquet.copy B (port (frame R)) b ∘ (right ∘ Subtype.val) from rfl,
      image_comp,image_comp]
    apply PortAdjunction.open_copy
    · apply open_right R ((closed_marks _ Subset.rfl).isOpen_compl.isOpenMap_subtypeVal U hu)
      rintro _ ⟨z,_,rfl⟩
      exact z.property
    rintro _ ⟨_,⟨z,_,rfl⟩,rfl⟩ ⟨i,hi⟩
    exact off_marks R z.property ⟨_,hi⟩
  intro h
  have hm := h.preimage_of_isOpenMap (hf.comp continuous_subtypeVal) hg
  rw [preimage_univ] at hm
  have he := IsInducing.subtypeVal.isMeagre_image hm
  rw [image_univ,Subtype.range_coe] at he
  exact not_isMeagre_of_isOpen (closed_marks _ Subset.rfl).isOpen_compl ⟨p,foot⟩ he

open Cardinal in
theorem size (h : #Y = 𝔠) : #(Space R) = 𝔠 := by
  apply le_antisymm
  · have hs : Surjective (Sum.elim left right : Y ⊕ Z → Space R) := by
      intro x
      rcases (show x ∈ (range left ∪ range right : Set (Space R)) by rw [cover]; trivial)
        with ⟨y,rfl⟩ | ⟨z,rfl⟩
      · exact ⟨.inl y,rfl⟩
      exact ⟨.inr z,rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    have hz : #Z = 𝔠 :=
      (mk_congr paramsHomeomorph.symm.toEquiv).trans FanCardinality.punctured
    rw [mk_sum,lift_id,lift_id,h,hz,add_eq_self aleph0_le_continuum]
  exact h.ge.trans (mk_le_of_injective (leftClosed R).injective)

end TopologyByExample.FanDecoration

namespace TopologyByExample.LiphamBouquet
open UniformBridgeTree FanDecoration BiconnectedBridge

/-- A row at the distinguished apex. -/
def chosen : Row uniform where
  f := row (apex idx) idx
  cont := continuous_row _ _
  inj := row_injective _ _
  avoid z h := by
    by_cases hz : z = q
    · exact Or.inl hz
    obtain ⟨i,hi⟩ := h
    rw [row_ne _ _ hz] at hi
    cases hi
  closed s hs := by
    apply UniformBridgeTree.isClosed_iff.mpr
    constructor
    · intro w i
      by_cases he : apex idx = w ∧ idx = i
      · obtain ⟨rfl,rfl⟩ := he
        rw [preimage_image_eq _ (row_injective _ _)]
        exact closed_marks s hs
      apply Set.Subsingleton.isClosed
      apply (show ({q} : Set Z).Subsingleton from subsingleton_singleton).anti
      rintro z ⟨y,_,hy⟩
      by_contra hn
      rw [row_ne _ _ (show z ≠ q from hn)] at hy
      by_cases h : y = q
      · rw [h,row_q] at hy; cases hy
      rw [row_ne _ _ h] at hy
      exact he ⟨(child.inj hy).1,(child.inj hy).2.1⟩
    intro w _
    refine Filter.mem_of_superset (large_ne idx) ?_
    rintro i hi ⟨z,_,hz⟩
    rw [row_ne _ _ p_ne_q] at hz
    by_cases h : z = q
    · rw [h,row_q] at hz; cases hz
    rw [row_ne _ _ h] at hz
    exact hi (child.inj hz).2.1.symm

/-- The uniform tree with a second fan attached along its marks. -/
abbrev Decorated := FanDecoration.Space chosen

/-- The decorated uniform bridge bouquet. -/
abbrev Rich (B : Type*) := Over (frame chosen) B

variable (B : Type*) [TopologicalSpace B] [Nonempty B]

private theorem copyTree : IsEmbedding
    (PortBouquet.copy B (port (frame chosen)) (Classical.arbitrary B) ∘ ApexWedge.left) :=
  (PortBouquet.embedding _ _ _).comp (leftClosed chosen).isEmbedding

theorem richTight : ¬CountablyTightSpace (Rich B) :=
  MediumCluster10.not_countablyTightSpace_of_isEmbedding (copyTree B) not_countablyTightSpace

theorem richSD : ¬SequentiallyDiscreteSpace (Rich B) := by
  intro h
  apply not_sequentiallyDiscreteSpace
  refine ⟨fun u x hu ↦ ?_⟩
  exact (h.eventually_eq_of_tendsto _ _ (((copyTree B).continuous.tendsto x).comp hu)).mono
    fun _ he ↦ (copyTree B).injective he

theorem richCountable : ¬HasCountableDispersionSet (Rich B) := by
  apply PortBouquet.noCountable
  intro h
  obtain ⟨D,hd,ht⟩ := h.exists_set
  have he := leftClosed chosen
  apply not_hasCountableDispersionSet
  refine ⟨ApexWedge.left ⁻¹' D,hd.preimage he.injective,?_⟩
  intro C hs hc x hx y hy
  apply he.injective
  exact ht _ (image_subset_iff.mpr hs) (hc.image _ he.continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

end TopologyByExample.LiphamBouquet
