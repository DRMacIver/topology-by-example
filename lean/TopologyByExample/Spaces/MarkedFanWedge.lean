/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanWedge
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.SmallSetLTwo
public import TopologyByExample.Spaces.Strands
public import TopologyByExample.Spaces.ThetaSpace
public import TopologyByExample.Spaces.TinyBundle003
public import TopologyByExample.Spaces.TinyBundle005
public import TopologyByExample.Spaces.TraceCodeSpace
public import TopologyByExample.Spaces.UncountablePetalBouquet
public import TopologyByExample.Theorems.BooleanIncidenceFactor
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.LeafBundle013
public import TopologyByExample.Theorems.LeafBundle014
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# Marked wedges of fans

Attach a sequence of copies of a pointed space. Mark a point away from the
base in each copy and require these marks to tend to the common tip, either
ordinarily or along a free ultrafilter. The former gives sequential spaces
that need not be Fréchet, the latter gives nonsequential spaces. The arm and
separation arguments adapt those for wedges with finite exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.MarkedFanWedge

variable {X : Type} {c : Bool} {x z : X}

/-- Countably many copies based at x, with marked points z. -/
inductive Space (c : Bool) {X : Type} (x z : X)
  /-- The common base point. -/
  | tip
  /-- A point on the indicated copy away from the base point. -/
  | pt (i : ℕ) (y : {t : X // t ≠ x})

open Space

/-- Ordinary convergence for false, convergence along a free ultrafilter for true. -/
def law (c : Bool) : Filter ℕ := if c then hyperfilter ℕ else atTop

private instance : (law c).NeBot := by unfold law; split <;> infer_instance

private theorem neq_index (i : ℕ) : ∀ᶠ j in law c, j ≠ i := by
  have h : law c ≤ atTop := by
    unfold law
    split
    · exact Nat.hyperfilter_le_atTop
    · exact le_rfl
  exact ((eventually_gt_atTop i).mono fun _ h ↦ h.ne').filter_mono h

instance : Inhabited (Space c x z) := ⟨tip⟩

open Classical in
/-- One copy of the original pointed space. -/
def arm (i : ℕ) (y : X) : Space c x z :=
  if h : y = x then tip else pt i ⟨y, h⟩

@[simp] private theorem arm_tip (i : ℕ) : arm i x = (tip : Space c x z) := by simp [arm]

@[simp] private theorem arm_pt (i : ℕ) (y : {t : X // t ≠ x}) :
    arm i y.val = (pt i y : Space c x z) := by simp [arm, y.property]

private def fold : Space c x z → X
  | tip => x
  | pt _ y => y.val

private theorem fold_arm (i : ℕ) (y : X) : fold (arm i y : Space c x z) = y := by
  by_cases h : y = x
  · simp [h, fold]
  exact congrArg fold (arm_pt (c := c) i ⟨y, h⟩)

/-- Every point belongs to some arm. -/
theorem all_arms (p : Space c x z) : ∃ i y, arm i y = p := by
  cases p with
  | tip => exact ⟨0, x, arm_tip _⟩
  | pt i y => exact ⟨i, y.val, arm_pt _ _⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (Space c x z) where
  IsOpen S := (∀ i, IsOpen (arm i ⁻¹' S)) ∧ (tip ∈ S → ∀ᶠ i in law c, arm i z ∈ S)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ mem_univ _⟩
  isOpen_inter _ _ h k := ⟨fun i ↦ (h.1 i).inter (k.1 i), fun ha ↦
    ((h.2 ha.1).and (k.2 ha.2)).mono fun _ h ↦ ⟨h.1,h.2⟩⟩
  isOpen_sUnion S h := by
    constructor
    · intro i
      rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1 i
    · intro ha
      obtain ⟨s, hs, ha⟩ := mem_sUnion.mp ha
      exact ((h s hs).2 ha).mono fun _ hi ↦ mem_sUnion.mpr ⟨s, hs, hi⟩

private theorem op {S : Set (Space c x z)} :
    IsOpen S ↔ (∀ i, IsOpen (arm i ⁻¹' S)) ∧ (tip ∈ S → ∀ᶠ i in law c, arm i z ∈ S) :=
  Iff.rfl

/-- The inclusion of each arm is continuous. -/
theorem cont (i : ℕ) : Continuous (arm i : X → Space c x z) :=
  continuous_def.mpr fun _ h ↦ (op.mp h).1 i

private theorem avoid_tip {S : Set (Space c x z)} (ha : tip ∉ S)
    (ho : ∀ i, IsOpen (arm i ⁻¹' S)) : IsOpen S :=
  op.mpr ⟨ho, fun h ↦ (ha h).elim⟩

private theorem open_arm (i : ℕ) {U : Set X} (hu : IsOpen U) (hx : x ∉ U) :
    IsOpen (arm i '' U : Set (Space c x z)) := by
  have ht (y) (hy : y ∈ U) : y ≠ x := fun h ↦ hx (h ▸ hy)
  refine avoid_tip ?_ fun j ↦ ?_
  · rintro ⟨y, hy, h⟩
    simp [arm, ht y hy] at h
  by_cases h : i = j
  · subst j
    rw [preimage_image_eq _ (Function.LeftInverse.injective
      (fold_arm (c := c) (x := x) (z := z) i))]
    exact hu
  have he : arm j ⁻¹' (arm i '' U : Set (Space c x z)) = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    rintro y ⟨z, hz, he⟩
    by_cases hh : y = x <;> simp [arm, ht z hz, hh, h] at he
  rw [he]
  exact isOpen_empty

private theorem open_pt [T1Space X] (i : ℕ) :
    IsOpenEmbedding (pt i : {t : X // t ≠ x} → Space c x z) := by
  have he : (pt i : {t : X // t ≠ x} → Space c x z) = arm i ∘ Subtype.val :=
    funext fun y ↦ (arm_pt i y).symm
  rw [he]
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨(cont i).comp continuous_subtypeVal,
      (Function.LeftInverse.injective (fold_arm i)).comp Subtype.val_injective, ?_⟩
  intro s hs
  rw [image_comp]
  exact open_arm i (isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal s hs)
    (fun ⟨y, _, h⟩ ↦ y.property h)

private def spread (V : ℕ → Set X) : Set (Space c x z) :=
  insert tip (⋃ i, arm i '' V i)

omit [TopologicalSpace X] in
private theorem trace (V : ℕ → Set X) (hx : ∀ i, x ∈ V i) (i : ℕ) :
    arm i ⁻¹' (spread V : Set (Space c x z)) = V i := by
  ext y
  by_cases h : y = x
  · simp [h, spread, hx]
  refine ⟨fun hy ↦ ?_, fun hy ↦ Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hy⟩)⟩
  rcases hy with h' | h'
  · simp [arm, h] at h'
  obtain ⟨j, z, hz, he⟩ := mem_iUnion.mp h'
  have hzy : z = y := by simpa only [fold_arm] using congrArg fold he
  subst z
  have hji : j = i := by simpa [arm, h] using he
  exact hji ▸ hz

private theorem spread_closed (V : ℕ → Set X) (hx : ∀ i, x ∈ V i) (hv : ∀ i, IsClosed (V i)) :
    IsClosed (spread V : Set (Space c x z)) := by
  refine isOpen_compl_iff.mp (avoid_tip (fun h ↦ h (Or.inl rfl)) fun i ↦ ?_)
  rw [preimage_compl, trace V hx]
  exact (hv i).isOpen_compl

private theorem tip_nhds (V : ℕ → Set X) (hx : ∀ i, V i ∈ 𝓝 x)
    (hv : ∀ᶠ i in law c, V i ∈ 𝓝 z) :
    (spread V : Set (Space c x z)) ∈ 𝓝 tip := by
  let W (i) := interior (V i)
  have hw : ∀ i, x ∈ W i := fun i ↦ mem_interior_iff_mem_nhds.mpr (hx i)
  refine mem_nhds_iff.mpr ⟨spread W, ?_, op.mpr ⟨fun i ↦ ?_, fun _ ↦ ?_⟩, Or.inl rfl⟩
  · exact insert_subset_insert (iUnion_mono fun _ ↦ image_mono interior_subset)
  · rw [trace W hw]
    exact isOpen_interior
  · filter_upwards [hv] with i hi
    exact Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _
      (show z ∈ W i from mem_interior_iff_mem_nhds.mpr hi)⟩)

private theorem retraction (i : ℕ) :
    ∃ f : Space c x z → X, Continuous f ∧ (∀ y, f (arm i y) = y) ∧
      ∀ j, j ≠ i → ∀ y, f (arm j y) = x := by
  classical
  let f : Space c x z → X
    | tip => x
    | pt j y => if j = i then y.val else x
  have ha (y) : f (arm i y) = y := by by_cases h : y = x <;> simp [f, arm, h]
  have hb (j) (hj : j ≠ i) (y) : f (arm j y) = x := by
    by_cases h : y = x <;> simp [f, arm, h, hj]
  refine ⟨f, continuous_def.mpr fun s hs ↦ op.mpr ⟨fun j ↦ ?_, fun h ↦ ?_⟩, ha, hb⟩
  · rw [← preimage_comp]
    by_cases h : j = i
    · subst j
      rw [show f ∘ arm i = id from funext ha]
      exact hs
    rw [show f ∘ arm j = fun _ ↦ x from funext (hb j h)]
    exact hs.preimage continuous_const
  · filter_upwards [neq_index i] with j hji
    exact show f (arm j z) ∈ s by rw [hb j hji]; exact h

instance [T1Space X] : T1Space (Space c x z) := by
  constructor
  rintro (_ | ⟨i, y⟩)
  · refine isOpen_compl_iff.mp (avoid_tip (fun h ↦ h rfl) fun i ↦ ?_)
    have he : arm i ⁻¹' ({tip} : Set (Space c x z)) = {x} := by
      ext t
      by_cases h : t = x <;> simp [arm, h]
    rw [preimage_compl, he]
    exact isClosed_singleton.isOpen_compl
  obtain ⟨f, hf, ha, hb⟩ := retraction (c := c) (x := x) (z := z) i
  have he : f ⁻¹' {y.val} = {pt i y} := by
    ext p
    cases p with
    | tip => simp [show f tip = x by simpa using ha x, y.property.symm]
    | pt j z =>
      by_cases h : j = i
      · subst j
        simp [show f (pt i z) = z.val by simpa using ha z.val, Subtype.val_inj]
      simp [show f (pt j z) = x by simpa using hb j h z.val, y.property.symm, h]
  rw [← he]
  exact isClosed_singleton.preimage hf

instance [T3Space X] : RegularSpace (Space c x z) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset ?_
  intro p s hs
  obtain ⟨U, hU, hu, hp⟩ := mem_nhds_iff.mp hs
  cases p with
  | tip =>
    have chooseV (i : ℕ) : ∃ V ∈ 𝓝 x, IsClosed V ∧ V ⊆ arm i ⁻¹' U ∧
        (arm i z ∈ U → V ∈ 𝓝 z) := by
      obtain ⟨V, hv, hc, hvu⟩ := exists_mem_nhds_isClosed_subset
        (((op.mp hu).1 i).mem_nhds (show x ∈ arm i ⁻¹' U by simpa))
      by_cases hi : arm i z ∈ U
      · obtain ⟨W,hw,hd,hwu⟩ := exists_mem_nhds_isClosed_subset
          (((op.mp hu).1 i).mem_nhds (show z ∈ arm i ⁻¹' U from hi))
        exact ⟨V ∪ W,mem_of_superset hv subset_union_left,hc.union hd,union_subset hvu hwu,
          fun _ ↦ mem_of_superset hw subset_union_right⟩
      exact ⟨V,hv,hc,hvu,fun h ↦ (hi h).elim⟩
    choose V hv hc hvu he using chooseV
    have hall := ((op.mp hu).2 hp).mono fun i h ↦ he i h
    refine ⟨_, tip_nhds V hv hall, spread_closed V (fun i ↦ mem_of_mem_nhds (hv i)) hc, ?_⟩
    exact (insert_subset hp (iUnion_subset fun i ↦ image_subset_iff.mpr (hvu i))).trans hU
  | pt i y =>
    obtain ⟨f, hf, ha, hb⟩ := retraction (c := c) (x := x) (z := z) i
    have hy : y.val ∈ arm i ⁻¹' U := by simpa
    obtain ⟨V, hv, hc, hvu⟩ := exists_mem_nhds_isClosed_subset
      ((((op.mp hu).1 i).sdiff (isClosed_singleton (x := x))).mem_nhds
        (show y.val ∈ _ from ⟨hy, y.property⟩))
    have he : f (pt i y) = y.val := by simpa using ha y.val
    refine ⟨f ⁻¹' V, hf.continuousAt.preimage_mem_nhds (he.symm ▸ hv), hc.preimage hf, ?_⟩
    intro q hq
    have hi := hvu hq
    have eq : arm i (f q) = q := by
      cases q with
      | tip =>
        have : f tip = x := by simpa using ha x
        simp [this]
      | pt j z =>
        by_cases h : j = i
        · subst j
          simp [show f (pt i z) = z.val by simpa using ha z.val]
        exact (hi.2 (by simpa using hb j h z.val)).elim
    exact hU (eq ▸ show arm i (f q) ∈ U from hi.1)

instance [T3Space X] [CompletelyNormalSpace X] : CompletelyNormalSpace (Space c x z) := by
  let f : (Σ _ : ℕ, {y : X // y ≠ x}) → Space c x z := fun p ↦ pt p.1 p.2
  have he : IsOpenEmbedding f := by
    refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr ⟨?_, ?_, ?_⟩
    · exact continuous_def.mpr fun _ h ↦ isOpen_sigma_iff.mpr
        fun i ↦ (open_pt i).continuous.isOpen_preimage _ h
    · rintro ⟨i, q⟩ ⟨j, r⟩ h
      obtain ⟨rfl, rfl⟩ := pt.inj h
      rfl
    · intro S hs
      have heq : f '' S =
          ⋃ i, pt i '' ((fun q ↦ (⟨i, q⟩ : Σ _ : ℕ, {y : X // y ≠ x})) ⁻¹' S) := by
        ext p
        simp [f, Sigma.exists]
      rw [heq]
      exact isOpen_iUnion fun i ↦ (open_pt i).isOpenMap _ (isOpen_sigma_iff.mp hs i)
  refine completelyNormalSpace_of_isOpenEmbedding he (y := tip) ?_
  ext p
  cases p <;> simp [f, Sigma.exists]

/-- Connected arms with a common point have connected union. -/
theorem connected [ConnectedSpace X] : PreconnectedSpace (Space c x z) := by
  have h : (⋃ i : ℕ, range (arm i : X → Space c x z)) = univ := by
    exact eq_univ_of_forall fun p ↦ by
      obtain ⟨i, y, rfl⟩ := all_arms p
      exact mem_iUnion.mpr ⟨i, mem_range_self y⟩
  constructor
  rw [← h]
  exact isPreconnected_iUnion ⟨tip, mem_iInter.mpr fun i ↦ ⟨x, arm_tip i⟩⟩
    fun i ↦ isPreconnected_range (cont i)

/-- A countable union of Lindelöf arms is Lindelöf. -/
theorem lindelofSpace [LindelofSpace X] : LindelofSpace (Space c x z) := by
  have h : (⋃ i : ℕ, range (arm i : X → Space c x z)) = univ := by
    exact eq_univ_of_forall fun p ↦ by
      obtain ⟨i, y, rfl⟩ := all_arms p
      exact mem_iUnion.mpr ⟨i, mem_range_self y⟩
  constructor
  rw [← h]
  exact isLindelof_iUnion fun i ↦ isLindelof_range (cont i)

/-- Each arm is a continuous image of the entire wedge. -/
theorem not_sigmaCompact_of_arm (h : ¬SigmaCompactSpace X) :
    ¬SigmaCompactSpace (Space c x z) := by
  intro H
  let i := 0
  obtain ⟨f, hf, he, _⟩ := retraction (x := x) (z := z) (c := c) i
  have hs : Function.Surjective f := fun y ↦ ⟨_, he y⟩
  have hh := isSigmaCompact_univ.image hf
  rw [image_univ, hs.range_eq] at hh
  exact h ⟨hh⟩

/-- Dispersion at the common point passes from the model arm to the wedge. -/
theorem dispersion [T1Space X] [ConnectedSpace X]
    (hd : IsTotallyDisconnected ({x}ᶜ : Set X)) : HasDispersionPoint (Space c x z) := by
  let : TotallyDisconnectedSpace {t // t ≠ x} := totallyDisconnectedSpace_subtype_iff.mpr hd
  refine { connected with exists_point := ⟨tip, ?_⟩ }
  intro A hs hc
  rcases A.eq_empty_or_nonempty with h|⟨y,hy⟩
  · exact h.symm ▸ subsingleton_empty
  cases y with
  | tip => exact (hs hy rfl).elim
  | pt i t =>
    let L (j : ℕ) := range (pt (c := c) (x := x) (z := z) j)
    have h : A ⊆ L i := by
      refine hc.subset_left_of_subset_union (open_pt i).isOpen_range
        (isOpen_biUnion (s := {j | j ≠ i}) fun j _ ↦ (open_pt j).isOpen_range)
        ?_ ?_ ⟨_,hy,mem_range_self _⟩
      · rw [Set.disjoint_left]
        rintro _ ⟨u,rfl⟩ hz
        obtain ⟨j,hj,v,e⟩ := mem_iUnion₂.mp hz
        exact hj (pt.inj e).1
      · rintro (⟨⟩ | ⟨j,z⟩) hz
        · exact (hs hz rfl).elim
        by_cases h : j = i
        · subst j; exact Or.inl (mem_range_self _)
        exact Or.inr (mem_iUnion₂.mpr ⟨j,h,mem_range_self z⟩)
    have he := image_preimage_eq_of_subset h
    have hp := (open_pt i).isInducing.isPreconnected_image.mp (he.symm ▸ hc)
    exact he ▸ hp.subsingleton.image _

private def mark (i : ℕ) : Space c x z := arm i z

private theorem tendsto_mark : Tendsto (mark (x := x) (z := z)) (law c)
    (𝓝 (tip : Space c x z)) :=
  tendsto_nhds.mpr fun _ h hp ↦ (op.mp h).2 hp

private theorem tip_closure {A : Set (Space c x z)} (h : tip ∈ closure A)
    (hn : tip ∉ A) (hx : ∀ i, x ∉ closure (arm i ⁻¹' A)) :
    ∃ᶠ i in law c, z ∈ closure (arm i ⁻¹' A) := by
  intro he
  let V (i) := (closure (arm i ⁻¹' A))ᶜ
  have hv (i) : V i ∈ 𝓝 x := isClosed_closure.isOpen_compl.mem_nhds (hx i)
  have hw : ∀ᶠ i in law c, V i ∈ 𝓝 z :=
    he.mono fun _ hi ↦ isClosed_closure.isOpen_compl.mem_nhds hi
  obtain ⟨p,hp,hA⟩ := mem_closure_iff_nhds.mp h _ (tip_nhds V hv hw)
  rcases hp with rfl|hp
  · exact hn hA
  obtain ⟨i,r,hr,rfl⟩ := mem_iUnion.mp hp
  exact hr (subset_closure hA)

/-- Countable tightness passes from the arms to a marked wedge. -/
theorem countablyTight [T1Space X] [CountablyTightSpace X] :
    CountablyTightSpace (Space c x z) := by
  constructor
  rintro A (_|⟨i,q⟩) h
  · by_cases hn : tip ∈ A
    · exact ⟨{tip}, singleton_subset_iff.mpr hn, countable_singleton _, subset_closure rfl⟩
    by_cases hx : ∃ i, x ∈ closure (arm i ⁻¹' A)
    · obtain ⟨i,hi⟩ := hx
      obtain ⟨B,hB,hc,hb⟩ := CountablyTightSpace.out _ _ hi
      refine ⟨arm i '' B, image_subset_iff.mpr hB, hc.image _, ?_⟩
      simpa using image_closure_subset_closure_image (cont (c := c) (x := x) (z := z) i)
        (mem_image_of_mem _ hb)
    have ht := tip_closure h hn (not_exists.mp hx)
    have aux (i) : ∃ B ⊆ arm i ⁻¹' A, B.Countable ∧
        (z ∈ closure (arm i ⁻¹' A) → z ∈ closure B) := by
      by_cases hi : z ∈ closure (arm i ⁻¹' A)
      · obtain ⟨B,hB,hc,hb⟩ := CountablyTightSpace.out _ _ hi
        exact ⟨B,hB,hc,fun _ ↦ hb⟩
      exact ⟨∅,empty_subset _,countable_empty,fun h ↦ (hi h).elim⟩
    choose B hB hc hb using aux
    let D : Set (Space c x z) := ⋃ i, arm i '' B i
    refine ⟨D,iUnion_subset fun i ↦ image_subset_iff.mpr (hB i),
      countable_iUnion fun i ↦ (hc i).image _,?_⟩
    by_contra hp
    obtain ⟨i,hi,hm⟩ := (ht.and_eventually
      (tendsto_mark.eventually (isClosed_closure.isOpen_compl.eventually_mem hp))).exists
    exact hm (closure_mono (subset_iUnion (fun i ↦ arm i '' B i) i)
      (image_closure_subset_closure_image (cont i) (mem_image_of_mem _ (hb i hi))))
  · have h' : q ∈ closure (pt i ⁻¹' A) := by
      rw [← (open_pt i).isOpenMap.preimage_closure_eq_closure_preimage (open_pt i).continuous]
      exact h
    have hy : q.val ∈ closure (arm i ⁻¹' A) :=
      closure_mono (show Subtype.val '' (pt i ⁻¹' A) ⊆ arm i ⁻¹' A from by
        rintro _ ⟨r,hr,rfl⟩
        simpa using hr)
        (image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem _ h'))
    obtain ⟨B,hB,hc,hb⟩ := CountablyTightSpace.out _ _ hy
    refine ⟨arm i '' B,image_subset_iff.mpr hB,hc.image _,?_⟩
    simpa using image_closure_subset_closure_image (cont (c := c) (x := x) (z := z) i)
      (mem_image_of_mem _ hb)

/-- With ordinary convergence of the marks, sequential arms give a sequential wedge. -/
theorem sequential [SequentialSpace X] : SequentialSpace (Space false x z) := by
  constructor
  intro A hA
  refine isOpen_compl_iff.mp (op.mpr ⟨fun i ↦ ?_,fun h ↦ ?_⟩)
  · rw [preimage_compl]
    exact (hA.preimage (cont i).seqContinuous).isClosed.isOpen_compl
  · by_contra hh
    have hm : ∃ᶠ i in atTop, (mark i : Space false x z) ∈ A := by
      exact hh
    obtain ⟨f,ht,hf⟩ := subseq_forall_of_frequently
      (x := mark (x := x) (z := z) (c := false)) (p := fun w ↦ w ∈ A) tendsto_mark hm
    exact h (hA hf ht)

private theorem avoid_marks [T1Space X] (hz : z ≠ x) {S : Set ℕ} (hs : S ∈ law c) :
    IsOpen ((mark '' Sᶜ : Set (Space c x z))ᶜ) := by
  refine op.mpr ⟨fun i ↦ ?_,fun _ ↦ ?_⟩
  · have he : arm i ⁻¹' (mark '' Sᶜ : Set (Space c x z)) =
        {y | i ∉ S} ∩ {z} := by
      ext y
      by_cases hy : y = x
      · simp [mark,arm,hy,hz,hz.symm]
      · simp [mark,arm,hy,hz,eq_comm]
    rw [preimage_compl,he]
    exact (isClosed_const.inter isClosed_singleton).isOpen_compl
  · filter_upwards [hs] with i hi
    rintro ⟨j,hj,e⟩
    have h : j = i := by simpa [mark,arm,hz] using e
    exact hj (h.symm ▸ hi)

/-- With a free ultrafilter the marked points accumulate at the tip, but
the marked set is sequentially closed. -/
theorem not_sequential [T1Space X] (hz : z ≠ x) : ¬SequentialSpace (Space true x z) := by
  intro h
  let M := range (mark (c := true) (x := x) (z := z))
  have hne : tip ∉ M := by simp [M,mark,arm,hz]
  have hc : IsSeqClosed M := by
    intro u p hu ht
    choose a ha using hu
    cases p with
    | tip =>
      apply (ThetaSpace.not_tendsto_hyperfilter a ?_).elim
      refine tendsto_def.mpr fun S hS ↦ ?_
      have ho := avoid_marks (c := true) hz (S := S) hS
      have hh := ho.mem_nhds (show tip ∈ _ from fun h ↦ hne (image_subset_range _ _ h))
      filter_upwards [ht hh] with n hn
      by_contra hn'
      exact hn ⟨a n,hn',ha n⟩
    | pt i y =>
      obtain ⟨f,hf,hg,hk⟩ := retraction (x := x) (z := z) (c := true) i
      have he : f (pt i y) = y.val := by simpa using hg y.val
      have hy : f (pt i y) ∈ ({x,z} : Set X) := by
        apply ((finite_singleton z).insert x).isClosed.mem_of_tendsto ((hf.tendsto _).comp ht)
        filter_upwards with n
        rw [Function.comp_apply, ← ha n]
        unfold mark
        by_cases e : a n = i
        · rw [e,hg]; exact Or.inr rfl
        · rw [hk _ e]; exact Or.inl rfl
      rw [he] at hy
      have ey : y.val = z := hy.resolve_left y.property
      exact ⟨i,by rw [mark,← ey,arm_pt]⟩
  exact hne (hc.isClosed.mem_of_tendsto tendsto_mark (Eventually.of_forall mem_range_self))

/-- When the marked point is nonisolated, the tip can lie in a closure
without being a limit of any sequence from the set. -/
theorem not_frechet [T3Space X] (hz : z ≠ x) (hn : ¬ IsOpen ({z} : Set X)) :
    ¬FrechetUrysohnSpace (Space c x z) := by
  intro h
  obtain ⟨K,hK,hc,hx⟩ := exists_mem_nhds_isClosed_subset (isOpen_ne.mem_nhds hz)
  let B := K \ {z}
  have hb : z ∈ closure B := by
    apply mem_closure_iff_nhds.mpr
    intro W hW
    by_contra he
    apply hn
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro _ rfl
    exact mem_of_superset (inter_mem hW hK) fun y hy ↦ by
      by_contra hn'
      exact he ⟨y,hy.1,hy.2,hn'⟩
  let A : Set (Space c x z) := fold ⁻¹' B
  have hh : tip ∈ closure A := by
    refine isClosed_closure.mem_of_tendsto tendsto_mark (Eventually.of_forall fun i ↦ ?_)
    refine closure_mono (show arm i '' B ⊆ A from image_subset_iff.mpr ?_)
      (image_closure_subset_closure_image (cont i) (mem_image_of_mem _ hb))
    intro y hy
    rwa [mem_preimage,mem_preimage,fold_arm]
  obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp hh
  have hn' : tip ∉ A := fun ha ↦ hx ha.1 rfl
  have hm (i : ℕ) : (mark i : Space c x z) ∉ A := by
    simp [A,B,mark,fold_arm]
  have fin (i) : (arm i ⁻¹' range u).Finite := by
    obtain ⟨f,hf,hg,_⟩ := retraction (c := c) (x := x) (z := z) i
    have he : f tip = x := by simpa using hg x
    have hlim : Tendsto (f ∘ u) atTop (𝓝 x) := by
      simpa only [he] using (hf.tendsto _).comp ht
    obtain ⟨N,hN⟩ := eventually_atTop.mp (hlim.eventually
      (hc.isOpen_compl.eventually_mem (show x ∉ K from fun h ↦ hx h rfl)))
    refine ((finite_lt_nat N).image (f ∘ u)).subset ?_
    rintro y ⟨n,e⟩
    have e' : f (u n) = y := by rw [e,hg]
    refine ⟨n,show n < N from lt_of_not_ge fun hn ↦ ?_,e'⟩
    have hy : y ∈ K := by
      have hh : fold (u n) ∈ B := hu n
      rw [e,fold_arm] at hh
      exact hh.1
    exact hN n hn (show f (u n) ∈ K from e' ▸ hy)
  have hclosed : IsClosed (range u) := by
    refine isOpen_compl_iff.mp (op.mpr ⟨fun i ↦ ?_,fun _ ↦ ?_⟩)
    · rw [preimage_compl]
      exact (fin i).isClosed.isOpen_compl
    · exact Eventually.of_forall fun i ⟨n,e⟩ ↦ hm i (show arm i z ∈ A by rw [← e]; exact hu n)
  exact hn' (range_subset_iff.mpr hu
    (hclosed.mem_of_tendsto ht (Eventually.of_forall mem_range_self)))

/-- Each arm carries its original topology. -/
theorem embedding (i : ℕ) : IsEmbedding (arm i : X → Space c x z) := by
  obtain ⟨f,hf,ha,_⟩ := retraction (c := c) (x := x) (z := z) i
  exact .of_leftInverse ha hf (cont i)

omit [TopologicalSpace X] in
/-- Countably many copies preserve infinite cardinality. -/
theorem card [Infinite X] : #(Space c x z) = #X := by
  apply le_antisymm
  · have hs : Function.Surjective (fun p : ℕ × X ↦ (arm p.1 p.2 : Space c x z)) := by
      intro p
      obtain ⟨i,y,rfl⟩ := all_arms p
      exact ⟨(i,y),rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    rw [mk_prod, lift_id, lift_id,mk_nat]
    exact (mul_eq_right (aleph0_le_mk X) (aleph0_le_mk X) aleph0_ne_zero).le
  · exact mk_le_of_injective (Function.LeftInverse.injective
      (fold_arm (c := c) (x := x) (z := z) 0))

/-- Second category survives removal of a nonisolated tip in any one arm. -/
theorem secondCategory [T1Space X] (hx : ¬IsOpen ({x} : Set X))
    (h : ¬IsMeagre (univ : Set X)) : ¬IsMeagre (univ : Set (Space c x z)) := by
  intro hm
  have he := open_pt (x := x) (z := z) (c := c) 0
  have hp : IsMeagre (univ : Set ↥({x}ᶜ : Set X)) :=
    hm.preimage_of_isOpenMap he.continuous he.isOpenMap
  have h1 : IsMeagre ({x}ᶜ : Set X) := by
    have he : IsInducing (Subtype.val : ({x}ᶜ : Set X) → X) := IsInducing.subtypeVal
    simpa only [image_univ, Subtype.range_coe] using he.isMeagre_image hp
  have h0 : IsNowhereDense ({x} : Set X) := by
    rw [isClosed_singleton.isNowhereDense_iff]
    apply eq_empty_iff_forall_notMem.mpr
    intro y hy
    have e : y = x := interior_subset hy
    subst y
    exact hx (isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact mem_interior_iff_mem_nhds.mp hy))
  exact h (by simpa using h0.isMeagre.union h1)

namespace Fans

open KnasterKuratowski

variable {I : Type}

/-- A cofinite wedge with an extra fan. -/
abbrev Base (I : Type) := FanWedge.Wedge (Option I) false

/-- Fix a dispersion point in the base. -/
def center (I : Type) : Base I :=
  (FanWedge.hasDispersionPoint (I := Option I) (c := false)).exists_point.choose

instance base_nontrivial : Nontrivial (Base I) := by
  let := FanWedge.nontrivial
  obtain ⟨u,hu⟩ := exists_ne apexPt
  exact ⟨ExceptionWedge.Space.tip,ExceptionWedge.Space.pt none ⟨u,hu⟩,by simp⟩

private instance base_connected : ConnectedSpace (Base I) :=
  { FanWedge.hasDispersionPoint with toNonempty := inferInstance }

private instance base_FU : FrechetUrysohnSpace (Base I) := ExceptionWedge.frechetUrysohnSpace

private theorem no_isolated (u : Base I) : ¬IsOpen ({u} : Set (Base I)) := by
  intro h
  have he := IsClopen.eq_univ ⟨isClosed_singleton,h⟩ (singleton_nonempty _)
  obtain ⟨y,hy⟩ := exists_ne u
  exact hy (show y ∈ ({u} : Set (Base I)) by rw [he]; trivial)

/-- Mark a point different from the dispersion point. -/
def label (I : Type) : Base I := (exists_ne (center I)).choose

private theorem ne : label I ≠ center I := (exists_ne (center I)).choose_spec

/-- The marked wedge of cofinite fan wedges. -/
abbrev Wedge (I : Type) (c : Bool) := Space c (center I) (label I)

/-- The identified dispersion points disperse the resulting space. -/
theorem hasDispersionPoint : HasDispersionPoint (Wedge I c) :=
  dispersion (FanWedge.hasDispersionPoint (I := Option I) (c := false)).exists_point.choose_spec

/-- The fan wedges are Lindelöf. -/
theorem lindelofSpace : LindelofSpace (Wedge I c) := by
  let : LindelofSpace (Base I) := ExceptionWedge.lindelofSpace
  exact MarkedFanWedge.lindelofSpace

/-- The punctured base has second category. -/
theorem secondCategory : ¬IsMeagre (univ : Set (Wedge I c)) :=
  MarkedFanWedge.secondCategory (no_isolated _) FanWedge.secondCategory

/-- No countable compact cover exists. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace (Wedge I c) :=
  not_sigmaCompact_of_arm FanWedge.not_sigmaCompact

/-- Taking countable witnesses in each base gives countable tightness. -/
theorem countablyTight : CountablyTightSpace (Wedge I c) := by
  let : CountablyTightSpace (Base I) := CompactHausdorff.sequential_countablyTight
  exact MarkedFanWedge.countablyTight

/-- Ordinary convergence of marks gives a sequential space. -/
theorem sequential : SequentialSpace (Wedge I false) := MarkedFanWedge.sequential

/-- The ultrafilter version fails sequentiality. -/
theorem not_sequential : ¬SequentialSpace (Wedge I true) := MarkedFanWedge.not_sequential ne

/-- Neither version is Fréchet. -/
theorem not_frechet : ¬FrechetUrysohnSpace (Wedge I c) :=
  MarkedFanWedge.not_frechet ne (no_isolated _)

/-- A subspace already violates perfect normality. -/
theorem not_perfectlyNormal [Uncountable I] : ¬PerfectlyNormalSpace (Wedge I c) := by
  let := FanWedge.nontrivial
  let : Uncountable (Option I) := (Option.some_injective I).uncountable
  intro h
  exact ExceptionWedge.not_perfectlyNormal
    (embedding (x := center I) (z := label I) (c := c) 0).isInducing.perfectlyNormalSpace

/-- A retraction onto a single copy witnesses failure of the countable chain condition. -/
theorem not_ccc [Uncountable I] :
    ¬∀ S : Set (Set (Wedge I c)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let := FanWedge.nontrivial
  let : Uncountable (Option I) := (Option.some_injective I).uncountable
  obtain ⟨f,hf,ha,_⟩ := retraction (x := center I) (z := label I) (c := c) 0
  exact fun h ↦ ExceptionWedge.not_ccc (ccc_of_continuous_surjective hf (fun y ↦ ⟨_,ha y⟩) h)

/-- One arm contains nontrivial convergent sequences. -/
theorem not_sequentiallyDiscrete : ¬SequentiallyDiscreteSpace (Wedge I c) := by
  intro h
  have hd : SequentiallyDiscreteSpace (Base I) := by
    constructor
    intro u y hu
    have he := embedding (x := center I) (z := label I) (c := c) 0
    filter_upwards [h.eventually_eq_of_tendsto _ _
      ((he.continuous.tendsto y).comp hu)] with n hn using he.injective hn
  let := FanWedge.nontrivial
  let := FanWedge.connectedFan
  exact ExceptionWedge.not_sequentiallyDiscrete hd

/-- The size of the marked wedge is that of the original index set. -/
theorem cardinality [Infinite I] (h : 𝔠 ≤ #I) : #(Wedge I c) = #I := by
  have hi : #(Option I) = #I := by rw [mk_option,add_one_eq (aleph0_le_mk I)]
  have he : #(Base I) = #I := (FanWedge.cardinality (h.trans_eq hi.symm)).trans hi
  let : Infinite (Base I) := aleph0_le_mk_iff.mp ((aleph0_le_mk I).trans_eq he.symm)
  exact card.trans he

end Fans
end TopologyByExample.MarkedFanWedge
