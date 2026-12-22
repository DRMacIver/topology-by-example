/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalBouquet
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatCantorIndiscrete
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PositiveDispersionCantor
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.LambdaProfile
public import TopologyByExample.Spaces.LeafBundle008
public import TopologyByExample.Spaces.LeafBundle010
public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Spaces.LeafBundle014
public import TopologyByExample.Spaces.SparseTwin029
public import TopologyByExample.Spaces.TinyBundle005
public import TopologyByExample.Spaces.TinyBundle006
public import TopologyByExample.Spaces.TinyBundle012
public import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Wedges with finite or countable exceptions

Identify the base points of many copies of a pointed space, requiring a neighbourhood
of the common point to contain all but finitely or countably many entire copies.
In the cofinite case a sequence on distinct copies converges to the tip. With countable
exceptions no countable family of copies suffices to witness the accumulation of a
fixed nonbase point repeated on all copies. Open neighbourhoods can be shrunk independently
in the exceptional copies. Complete normality therefore follows from the one-point criterion.
Folding all copies onto the original space gives an open map, preserving meagreness under
inverse image. Connected and path connected open neighbourhoods at the base point give
corresponding neighbourhoods at the common point by taking their union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.ExceptionWedge

/-- A filter specifying which collections of whole arms suffice at the tip.
Every individual arm can be omitted from such a collection. -/
structure Policy (I : Type) where
  /-- The sets of indices of whole arms. -/
  filter : Filter I
  /-- Each arm admits individual control. -/
  avoid : ∀ i, ∀ᶠ j in filter, j ≠ i

instance {I : Type} : Coe Bool (Policy I) where
  coe c := ⟨RationalBouquet.large I c, fun i ↦ by
    cases c
    · exact eventually_cofinite_ne i
    exact mem_cocountable.mpr (by simp)⟩

variable {X I : Type} {c : Policy I} {x : X}

/-- The arms share their base point. The policy controls convergence across arms. -/
inductive Space (I : Type) (c : Policy I) {X : Type} (x : X)
  /-- The identified base point. -/
  | tip
  /-- A point away from the tip. -/
  | pt (i : I) (y : {t : X // t ≠ x})

open Space
open RationalBouquet (large)

instance : Inhabited (Space I c x) := ⟨tip⟩

open Classical in
/-- One copy of the original pointed space. -/
def arm (i : I) (y : X) : Space I c x :=
  if h : y = x then tip else pt i ⟨y, h⟩

@[simp] private theorem arm_tip (i : I) : arm i x = (tip : Space I c x) := by simp [arm]

@[simp] private theorem arm_pt (i : I) (y : {t : X // t ≠ x}) :
    arm i y.val = (pt i y : Space I c x) := by simp [arm, y.property]

private def fold : Space I c x → X
  | tip => x
  | pt _ y => y.val

private theorem fold_arm (i : I) (y : X) : fold (arm i y : Space I c x) = y := by
  by_cases h : y = x
  · simp [h, fold]
  exact congrArg fold (arm_pt (c := c) i ⟨y, h⟩)

private theorem all_arms [Nonempty I] (p : Space I c x) : ∃ i y, arm i y = p := by
  cases p with
  | tip => exact ⟨Classical.arbitrary I, x, arm_tip _⟩
  | pt i y => exact ⟨i, y.val, arm_pt _ _⟩

private theorem countable_compl {c : Bool} {s : Set I} (hs : s ∈ large I c) : sᶜ.Countable := by
  cases c
  · exact (show sᶜ.Finite from hs).countable
  exact mem_cocountable.mp hs

variable [TopologicalSpace X]

instance : TopologicalSpace (Space I c x) where
  IsOpen S := (∀ i, IsOpen (arm i ⁻¹' S)) ∧ (tip ∈ S → ∀ᶠ i in c.filter, ∀ y, arm i y ∈ S)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ Eventually.of_forall fun _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ h k := ⟨fun i ↦ (h.1 i).inter (k.1 i), fun ha ↦
    ((h.2 ha.1).and (k.2 ha.2)).mono fun _ h q ↦ ⟨h.1 q, h.2 q⟩⟩
  isOpen_sUnion S h := by
    constructor
    · intro i
      rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1 i
    · intro ha
      obtain ⟨s, hs, ha⟩ := mem_sUnion.mp ha
      exact ((h s hs).2 ha).mono fun _ hi q ↦ mem_sUnion.mpr ⟨s, hs, hi q⟩

private theorem op {S : Set (Space I c x)} :
    IsOpen S ↔ (∀ i, IsOpen (arm i ⁻¹' S)) ∧ (tip ∈ S → ∀ᶠ i in c.filter, ∀ y, arm i y ∈ S) :=
  Iff.rfl

private theorem cont (i : I) : Continuous (arm i : X → Space I c x) :=
  continuous_def.mpr fun _ h ↦ (op.mp h).1 i

private theorem open_fold [Nonempty I] : IsOpenMap (fold : Space I c x → X) := by
  intro S hs
  have he : fold '' S = ⋃ i : I, arm i ⁻¹' S := by
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩
      obtain ⟨i, t, rfl⟩ := all_arms p
      rw [fold_arm]
      exact mem_iUnion.mpr ⟨i, hp⟩
    · intro h
      obtain ⟨i, hi⟩ := mem_iUnion.mp h
      exact ⟨_, hi, fold_arm i y⟩
  rw [he]
  exact isOpen_iUnion (op.mp hs).1

private theorem avoid_tip {S : Set (Space I c x)} (ha : tip ∉ S)
    (ho : ∀ i, IsOpen (arm i ⁻¹' S)) : IsOpen S :=
  op.mpr ⟨ho, fun h ↦ (ha h).elim⟩

private theorem open_arm (i : I) {U : Set X} (hu : IsOpen U) (hx : x ∉ U) :
    IsOpen (arm i '' U : Set (Space I c x)) := by
  have ht (y) (hy : y ∈ U) : y ≠ x := fun h ↦ hx (h ▸ hy)
  refine avoid_tip ?_ fun j ↦ ?_
  · rintro ⟨y, hy, h⟩
    simp [arm, ht y hy] at h
  by_cases h : i = j
  · subst j
    rw [preimage_image_eq _ (Function.LeftInverse.injective (fold_arm (c := c) (x := x) i))]
    exact hu
  have he : arm j ⁻¹' (arm i '' U : Set (Space I c x)) = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    rintro y ⟨z, hz, he⟩
    by_cases hh : y = x <;> simp [arm, ht z hz, hh, h] at he
  rw [he]
  exact isOpen_empty

private theorem open_pt [T1Space X] (i : I) :
    IsOpenEmbedding (pt i : {t : X // t ≠ x} → Space I c x) := by
  have he : (pt i : {t : X // t ≠ x} → Space I c x) = arm i ∘ Subtype.val :=
    funext fun y ↦ (arm_pt i y).symm
  rw [he]
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨(cont i).comp continuous_subtypeVal,
      (Function.LeftInverse.injective (fold_arm i)).comp Subtype.val_injective, ?_⟩
  intro s hs
  rw [image_comp]
  exact open_arm i (isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal s hs)
    (fun ⟨y, _, h⟩ ↦ y.property h)

private def spread (V : I → Set X) : Set (Space I c x) :=
  insert tip (⋃ i, arm i '' V i)

omit [TopologicalSpace X] in
private theorem trace (V : I → Set X) (hx : ∀ i, x ∈ V i) (i : I) :
    arm i ⁻¹' (spread V : Set (Space I c x)) = V i := by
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

private theorem spread_closed (V : I → Set X) (hx : ∀ i, x ∈ V i) (hv : ∀ i, IsClosed (V i)) :
    IsClosed (spread V : Set (Space I c x)) := by
  refine isOpen_compl_iff.mp (avoid_tip (fun h ↦ h (Or.inl rfl)) fun i ↦ ?_)
  rw [preimage_compl, trace V hx]
  exact (hv i).isOpen_compl

private theorem tip_nhds (V : I → Set X) (hx : ∀ i, V i ∈ 𝓝 x)
    (hv : ∀ᶠ i in c.filter, V i = univ) :
    (spread V : Set (Space I c x)) ∈ 𝓝 tip := by
  let W (i) := interior (V i)
  have hw : ∀ i, x ∈ W i := fun i ↦ mem_interior_iff_mem_nhds.mpr (hx i)
  refine mem_nhds_iff.mpr ⟨spread W, ?_, op.mpr ⟨fun i ↦ ?_, fun _ ↦ ?_⟩, Or.inl rfl⟩
  · exact insert_subset_insert (iUnion_mono fun _ ↦ image_mono interior_subset)
  · rw [trace W hw]
    exact isOpen_interior
  · filter_upwards [hv] with i hi y
    exact Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ (show y ∈ W i by simp [W, hi])⟩)

private theorem retraction (i : I) :
    ∃ f : Space I c x → X, Continuous f ∧ (∀ y, f (arm i y) = y) ∧
      ∀ j, j ≠ i → ∀ y, f (arm j y) = x := by
  classical
  let f : Space I c x → X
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
  · filter_upwards [c.avoid i] with j hji y
    exact show f (arm j y) ∈ s by rw [hb j hji]; exact h

instance [T1Space X] : T1Space (Space I c x) := by
  constructor
  rintro (_ | ⟨i, y⟩)
  · refine isOpen_compl_iff.mp (avoid_tip (fun h ↦ h rfl) fun i ↦ ?_)
    have he : arm i ⁻¹' ({tip} : Set (Space I c x)) = {x} := by
      ext t
      by_cases h : t = x <;> simp [arm, h]
    rw [preimage_compl, he]
    exact isClosed_singleton.isOpen_compl
  obtain ⟨f, hf, ha, hb⟩ := retraction (c := c) (x := x) i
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

instance [T3Space X] : RegularSpace (Space I c x) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset ?_
  intro p s hs
  obtain ⟨U, hU, hu, hp⟩ := mem_nhds_iff.mp hs
  cases p with
  | tip =>
    have chooseV (i : I) : ∃ V ∈ 𝓝 x, IsClosed V ∧ V ⊆ arm i ⁻¹' U ∧
        ((∀ y, arm i y ∈ U) → V = univ) := by
      by_cases hi : ∀ y, arm i y ∈ U
      · exact ⟨univ, univ_mem, isClosed_univ, fun y _ ↦ hi y, fun _ ↦ rfl⟩
      obtain ⟨V, hv, hc, hvu⟩ := exists_mem_nhds_isClosed_subset
        (((op.mp hu).1 i).mem_nhds (show x ∈ arm i ⁻¹' U by simpa))
      exact ⟨V, hv, hc, hvu, fun h ↦ (hi h).elim⟩
    choose V hv hc hvu he using chooseV
    have hall := ((op.mp hu).2 hp).mono fun i h ↦ he i h
    refine ⟨_, tip_nhds V hv hall, spread_closed V (fun i ↦ mem_of_mem_nhds (hv i)) hc, ?_⟩
    exact (insert_subset hp (iUnion_subset fun i ↦ image_subset_iff.mpr (hvu i))).trans hU
  | pt i y =>
    obtain ⟨f, hf, ha, hb⟩ := retraction (c := c) (x := x) i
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

/-- The punctured wedge is a topological sum of punctured arms. -/
theorem punctured [T1Space X] :
    ∃ f : (Σ _ : I, {y : X // y ≠ x}) → Space I c x,
      IsOpenEmbedding f ∧ range f = {tip}ᶜ := by
  let f : (Σ _ : I, {y : X // y ≠ x}) → Space I c x := fun p ↦ pt p.1 p.2
  have he : IsOpenEmbedding f := by
    refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr ⟨?_, ?_, ?_⟩
    · exact continuous_def.mpr fun _ h ↦ isOpen_sigma_iff.mpr
        fun i ↦ (open_pt i).continuous.isOpen_preimage _ h
    · rintro ⟨i, q⟩ ⟨j, r⟩ h
      obtain ⟨rfl, rfl⟩ := pt.inj h
      rfl
    · intro S hs
      have heq : f '' S =
          ⋃ i, pt i '' ((fun q ↦ (⟨i, q⟩ : Σ _ : I, {y : X // y ≠ x})) ⁻¹' S) := by
        ext p
        simp [f, Sigma.exists]
      rw [heq]
      exact isOpen_iUnion fun i ↦ (open_pt i).isOpenMap _ (isOpen_sigma_iff.mp hs i)
  refine ⟨f, he, ?_⟩
  ext p
  cases p <;> simp [f, Sigma.exists]

instance [T3Space X] [CompletelyNormalSpace X] : CompletelyNormalSpace (Space I c x) := by
  obtain ⟨_, he, h⟩ := punctured (c := c) (x := x)
  exact completelyNormalSpace_of_isOpenEmbedding he h

/-- A connected first countable nontrivial arm forces nontrivial convergent sequences. -/
theorem not_sequentiallyDiscrete [Nonempty I] [FirstCountableTopology X] [Nontrivial X]
    [ConnectedSpace X] : ¬SequentiallyDiscreteSpace (Space I c x) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty I›
  have : SequentiallyDiscreteSpace X := by
    constructor
    intro u y hu
    filter_upwards [h.eventually_eq_of_tendsto _ _
      (((cont (x := x) (c := c) i).tendsto y).comp hu)] with n hn
    exact (fold_arm (c := c) (x := x) i (u n)).symm.trans
      ((congrArg fold hn).trans (fold_arm i y))
  have := SequentiallyDiscreteSpace.discreteTopology (X := X)
  exact not_subsingleton X subsingleton_of_preconnected_totallyDisconnected

/-- Connected arms with a common point have connected union. -/
theorem connected [Nonempty I] [ConnectedSpace X] : PreconnectedSpace (Space I c x) := by
  have h : (⋃ i : I, range (arm i : X → Space I c x)) = univ := by
    exact eq_univ_of_forall fun p ↦ by
      obtain ⟨i, y, rfl⟩ := all_arms p
      exact mem_iUnion.mpr ⟨i, mem_range_self y⟩
  constructor
  rw [← h]
  exact isPreconnected_iUnion ⟨tip, mem_iInter.mpr fun i ↦ ⟨x, arm_tip i⟩⟩
    fun i ↦ isPreconnected_range (cont i)

/-- Path connected arms have path connected union. -/
theorem pathConnected [Nonempty I] [PathConnectedSpace X] :
    PathPreconnectedSpace (Space I c x) := by
  have ht (p : Space I c x) : Joined tip p := by
    obtain ⟨i, y, rfl⟩ := all_arms p
    simpa using (PathConnectedSpace.joined x y).map (cont (c := c) (x := x) i)
  exact ⟨fun p q ↦ (ht p).symm.trans (ht q)⟩

/-- Connected components of open sets have open traces on each arm. -/
theorem locallyConnected [ConnectedSpace X] [LocallyConnectedSpace X] :
    LocallyConnectedSpace (Space I c x) := by
  refine locallyConnectedSpace_iff_connectedComponentIn_open.mpr fun U hu p _ ↦
    op.mpr ⟨fun i ↦ isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_, fun h ↦ ?_⟩
  · have hU : y ∈ arm i ⁻¹' U := connectedComponentIn_subset U p (a := arm i y) hy
    refine mem_of_superset (connectedComponentIn_mem_nhds (((op.mp hu).1 i).mem_nhds hU)) ?_
    rw [connectedComponentIn_eq (show arm i y ∈ connectedComponentIn U p from hy)]
    exact image_subset_iff.mp
      ((isPreconnected_connectedComponentIn.image _
        (cont i).continuousOn).subset_connectedComponentIn
        (mem_image_of_mem _ (mem_connectedComponentIn hU))
        (image_subset_iff.mpr (connectedComponentIn_subset _ _)))
  · filter_upwards [(op.mp hu).2 (connectedComponentIn_subset _ _ h)] with i hi y
    rw [connectedComponentIn_eq h]
    exact (isPreconnected_range (cont i)).subset_connectedComponentIn
      ⟨x, arm_tip _⟩ (range_subset_iff.mpr hi) (mem_range_self y)

/-- Path components of open sets have open traces on each arm. -/
theorem locallyPathConnected [PathConnectedSpace X] [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (Space I c x) := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun p U hu ↦
    op.mpr ⟨fun i ↦ isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_, fun h ↦ ?_⟩
  · have hU : y ∈ arm i ⁻¹' U := pathComponentIn_subset (F := U) (x := p) (a := arm i y) hy
    refine mem_of_superset (pathComponentIn_mem_nhds (((op.mp hu).1 i).mem_nhds hU)) ?_
    intro z hz
    exact (show JoinedIn U p (arm i y) from hy).trans
      (((show JoinedIn (arm i ⁻¹' U) y z from hz).map (cont i).continuousOn).mono
        (image_preimage_subset _ _))
  · filter_upwards [(op.mp hu).2 (pathComponentIn_subset h)] with i hi y
    apply JoinedIn.trans (show JoinedIn U p tip from h)
    have hh : JoinedIn U (arm i x) (arm i y) :=
      ((joinedIn_univ.mpr (PathConnectedSpace.joined x y)).map (cont i).continuousOn).mono
        (image_subset_iff.mpr fun z _ ↦ hi z)
    simpa using hh

/-- Retractions onto individual arms separate points and force paths to be constant. -/
theorem totallyPathDisconnected [Nonempty I] [TotallyPathDisconnectedSpace X] :
    TotallyPathDisconnectedSpace (Space I c x) := by
  constructor
  intro p q hpq
  have he (i : I) (z : X) (hz : z ≠ x) (y : Space I c x)
      (h : Joined (arm i z) y) : arm i z = y := by
    obtain ⟨f, hf, ha, hb⟩ := retraction (c := c) (x := x) i
    have hx : z = f y := (ha z).symm.trans
      (TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map hf))
    obtain ⟨j, w, rfl⟩ := all_arms y
    by_cases hji : j = i
    · subst j
      rw [hx, ha]
    exact (hz (hx.trans (hb j hji w))).elim
  cases p with
  | pt i y => simpa using he i y.val y.property q (by simpa)
  | tip =>
    cases q with
    | tip => rfl
    | pt i y => simpa using (he i y.val y.property tip (by simpa using hpq.symm)).symm

/-- Meagre arms give a meagre wedge. -/
theorem meagre [Nonempty I] (hm : IsMeagre (univ : Set X)) :
    IsMeagre (univ : Set (Space I c x)) := by
  obtain ⟨S, hs, hc, hu⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  obtain ⟨A, ha, hxa⟩ := mem_sUnion.mp (hu (mem_univ x))
  let K (B : Set X) : Set (Space I c x) := fold ⁻¹' closure (A ∪ B)
  have hk (B) (hb : B ∈ S) : IsMeagre (K B) := by
    have h1 : IsClosed (K B) := by
      refine isOpen_compl_iff.mp (avoid_tip (fun h ↦ h (subset_closure (Or.inl hxa))) fun i ↦ ?_)
      unfold K
      rw [preimage_compl, ← preimage_comp, show fold ∘ (arm i : X → Space I c x) = id from
        funext (fold_arm i)]
      exact isClosed_closure.isOpen_compl
    apply IsNowhereDense.isMeagre
    rw [h1.isNowhereDense_iff]
    have hsub : fold '' interior (K B) ⊆ interior (closure (A ∪ B)) :=
      interior_maximal (image_subset_iff.mpr interior_subset) (open_fold _ isOpen_interior)
    rw [show interior (closure (A ∪ B)) = ∅ from (hs A ha).union (hs B hb)] at hsub
    exact eq_empty_iff_forall_notMem.mpr fun p hp ↦ hsub (mem_image_of_mem _ hp)
  refine (isMeagre_biUnion hc hk).mono fun p _ ↦ ?_
  obtain ⟨B, hb, hp⟩ := mem_sUnion.mp (hu (mem_univ (fold p)))
  exact mem_biUnion hb (show p ∈ K B from subset_closure (Or.inr hp))


section
variable [Nontrivial X] [T1Space X]

/-- Punctured arms form an uncountable family of disjoint open sets. -/
theorem not_ccc [Uncountable I] :
    ¬∀ S : Set (Set (Space I c x)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  obtain ⟨y, hy⟩ := exists_ne x
  let z : {t // t ≠ x} := ⟨y, hy⟩
  intro h
  have : Nonempty {t // t ≠ x} := ⟨z⟩
  let L (i : I) := range (pt (c := c) (x := x) i)
  have hd : ∀ {i j : I}, i ≠ j → Disjoint (L i) (L j) := by
    rintro i j hn
    exact disjoint_left.mpr fun x ⟨q, hq⟩ ⟨r, hr⟩ ↦ hn (pt.inj (hq.trans hr.symm)).1
  have hc : (range L).Countable := by
    apply h
    · rintro _ ⟨i, rfl⟩
      exact ⟨(open_pt i).isOpen_range, range_nonempty _⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
      exact hd (fun he ↦ hn (congrArg L he))
  have hinj : Function.Injective L := by
    intro i j he
    by_contra hn
    exact disjoint_left.mp (hd hn) (mem_range_self z) (he ▸ mem_range_self _)
  have : Countable (range L) := hc.to_subtype
  exact not_countable (α := I) (Function.Injective.countable
    (show Function.Injective (Set.rangeFactorization L) from
      fun _ _ h ↦ hinj (congrArg Subtype.val h)))

variable {c : Bool}

omit [T1Space X] in
private theorem not_gdelta [Uncountable I] : ¬IsGδ ({tip} : Set (Space I c x)) := by
  obtain ⟨y, hy⟩ := exists_ne x
  let z : {t // t ≠ x} := ⟨y, hy⟩
  intro h
  obtain ⟨U, ho, hu⟩ := h.eq_iInter_nat
  let s (n : ℕ) := {i | ∀ q, arm i q ∈ U n}
  have hs (n : ℕ) : (s n)ᶜ.Countable :=
    countable_compl ((op.mp (ho n)).2 (mem_iInter.mp (hu ▸ mem_singleton _) n))
  have hc := countable_iUnion hs
  obtain ⟨i, hi⟩ := nonempty_compl.mpr (fun h ↦ not_countable_univ (α := I) (h ▸ hc))
  have hh : arm i z.val ∈ ({tip} : Set (Space I c x)) := by
    rw [hu]
    exact mem_iInter.mpr fun n ↦ (show i ∈ s n by
      by_contra hn
      exact hi (mem_iUnion.mpr ⟨n, hn⟩)) z.val
  simp at hh

/-- The tip is a closed singleton which is not a Gδ. -/
theorem not_perfectlyNormal [Uncountable I] : ¬PerfectlyNormalSpace (Space I c x) :=
  fun _ ↦ not_gdelta (x := x) (I := I) (c := c) isClosed_singleton.isGδ

/-- A countable neighbourhood basis at the tip would isolate it by a Gδ. -/
theorem not_firstCountable [Uncountable I] : ¬FirstCountableTopology (Space I c x) :=
  fun _ ↦ not_gdelta (x := x) (I := I) (c := c) (IsGδ.singleton _)
end

/-- A neighbourhood of the tip leaves at most countably many arms to cover. -/
theorem lindelofSpace {c : Bool} [LindelofSpace X] : LindelofSpace (Space I c x) := by
  constructor
  refine isLindelof_iff_countable_subcover.mpr ?_
  intro ι U ho h
  obtain ⟨a, ha⟩ := mem_iUnion.mp (h (mem_univ tip))
  let D := {i | ∀ q, arm i q ∈ U a}ᶜ
  have hd : D.Countable := countable_compl ((op.mp (ho a)).2 ha)
  have hh : IsLindelof (⋃ i ∈ D, range (arm i : X → Space I c x)) :=
    hd.isLindelof_biUnion fun i _ ↦ isLindelof_range (cont i)
  obtain ⟨s, hs, hsub⟩ := hh.elim_countable_subcover U ho (subset_univ _ |>.trans h)
  refine ⟨insert a s, hs.insert _, fun p _ ↦ ?_⟩
  by_cases hp : p ∈ U a
  · exact mem_biUnion (mem_insert _ _) hp
  cases p with
  | tip => exact (hp ha).elim
  | pt i y =>
    have hi : i ∈ D := fun hi ↦ hp (by simpa using hi y.val)
    obtain ⟨b, hb, hbx⟩ := mem_iUnion₂.mp (hsub (mem_biUnion hi ⟨y.val, arm_pt i y⟩))
    exact mem_biUnion (mem_insert_of_mem _ hb) hbx

/-- In the cofinite case compact pieces of all arms together with the tip are compact. -/
theorem sigmaCompactSpace [SigmaCompactSpace X] : SigmaCompactSpace (Space I false x) := by
  classical
  let K (n : ℕ) : Set (Space I false x) := spread fun _ ↦ compactCovering X n
  refine ⟨K, fun n ↦ isCompact_of_finite_subcover ?_, ?_⟩
  · intro ι U ho h
    obtain ⟨a, ha⟩ := mem_iUnion.mp (h (show tip ∈ K n from Or.inl rfl))
    let D := {i | ∀ q, arm i q ∈ U a}ᶜ
    have hd : D.Finite := (op.mp (ho a)).2 ha
    have hh : IsCompact (⋃ i ∈ D, (arm i : X → Space I false x) '' compactCovering X n) :=
      hd.isCompact_biUnion fun i _ ↦ (isCompact_compactCovering X n).image (cont i)
    obtain ⟨s, hs⟩ := hh.elim_finite_subcover U ho (by
      intro p hp
      obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hp
      exact h (Or.inr (mem_iUnion.mpr ⟨i, hi⟩)))
    refine ⟨insert a s, fun p hp ↦ ?_⟩
    by_cases hpa : p ∈ U a
    · exact mem_biUnion (Finset.mem_insert_self _ _) hpa
    rcases hp with rfl | hp
    · exact (hpa ha).elim
    obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.mp hp
    have hi : i ∈ D := fun hi ↦ hpa (hi y)
    obtain ⟨b, hb, hbx⟩ := mem_iUnion₂.mp (hs (mem_biUnion hi (mem_image_of_mem _ hy)))
    exact mem_biUnion (Finset.mem_insert_of_mem hb) hbx
  · refine eq_univ_of_forall ?_
    rintro (_ | ⟨i, y⟩)
    · exact mem_iUnion.mpr ⟨0, Or.inl rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp
      (show y.val ∈ ⋃ n, compactCovering X n by rw [iUnion_compactCovering]; trivial)
    exact mem_iUnion.mpr ⟨n, Or.inr (mem_iUnion.mpr ⟨i, y.val, hn, arm_pt i y⟩)⟩

/-- Each arm is a continuous image of the entire wedge. -/
theorem not_sigmaCompact_of_arm [Nonempty I] (h : ¬SigmaCompactSpace X) :
    ¬SigmaCompactSpace (Space I c x) := by
  intro H
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨f, hf, he, _⟩ := retraction (x := x) (c := c) i
  have hs : Function.Surjective f := fun y ↦ ⟨_, he y⟩
  have hh := isSigmaCompact_univ.image hf
  rw [image_univ, hs.range_eq] at hh
  exact h ⟨hh⟩

/-- In the cofinite case one can use a single arm or visit distinct arms in turn. -/
theorem frechetUrysohnSpace [FirstCountableTopology X] [T1Space X] :
    FrechetUrysohnSpace (Space I false x) := by
  constructor
  rintro S (_ | ⟨i, q⟩) hx
  · by_cases ha : tip ∈ S
    · exact subset_seqClosure ha
    by_cases hb : ∃ i, x ∈ closure (arm i ⁻¹' S)
    · obtain ⟨i, hi⟩ := hb
      obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hi
      refine ⟨arm i ∘ u, hu, ?_⟩
      simpa using (((cont (c := false) (x := x) i).tendsto _).comp ht)
    let D := {i | ∃ q, arm i q ∈ S}
    have hd : D.Infinite := by
      intro h
      let V (i) := (closure (arm i ⁻¹' S))ᶜ
      have hv (i) : V i ∈ 𝓝 x := isClosed_closure.isOpen_compl.mem_nhds fun hi ↦ hb ⟨i, hi⟩
      have he : ∀ᶠ i in large I false, V i = univ := by
        apply (show ∀ᶠ i in cofinite, i ∉ D from mem_cofinite.mpr (by
          change Dᶜᶜ.Finite
          simpa)).mono
        intro i hi
        have h0 : arm i ⁻¹' S = ∅ := eq_empty_iff_forall_notMem.mpr fun y hy ↦ hi ⟨y, hy⟩
        simp [V, h0]
      obtain ⟨p, hp, hs⟩ := mem_closure_iff_nhds.mp hx _ (tip_nhds V hv he)
      rcases hp with rfl | hp
      · exact ha hs
      obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.mp hp
      exact hy (subset_closure hs)
    have : Infinite D := hd.to_subtype
    let e := Infinite.natEmbedding D
    choose r hr using fun n ↦ (show ∃ q, arm (e n).val q ∈ S from (e n).property)
    refine ⟨fun n ↦ arm (e n).val (r n), hr, ?_⟩
    rw [tendsto_nhds]
    intro U hu ha
    have ht := (Subtype.val_injective.comp e.injective).tendsto_cofinite
    rw [Nat.cofinite_eq_atTop] at ht
    exact (ht.eventually ((op.mp hu).2 ha)).mono fun n hn ↦ hn (r n)
  · have h : q ∈ closure (pt i ⁻¹' S) := by
      rw [← (open_pt i).isOpenMap.preimage_closure_eq_closure_preimage (open_pt i).continuous]
      exact hx
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
    exact ⟨pt i ∘ u, hu, ((open_pt i).continuous.tendsto _).comp ht⟩

private theorem avoid [T1Space X] (hle : c.filter ≤ cocountable)
    {s : Set I} (hs : s.Countable) (z : {t // t ≠ x}) :
    ∃ U ∈ 𝓝 (tip : Space I c x), ∀ i ∈ s, pt i z ∉ U := by
  classical
  let V (i) := if i ∈ s then ({z.val}ᶜ : Set X) else univ
  have hv (i) : V i ∈ 𝓝 x := by
    unfold V
    split
    · exact isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm z.property)
    · exact univ_mem
  refine ⟨spread V, tip_nhds _ hv ?_, fun i hi h ↦ ?_⟩
  · apply (show ∀ᶠ i in c.filter, i ∉ s from hle (mem_cocountable.mpr (by
      change sᶜᶜ.Countable
      simpa))).mono
    exact fun i hi ↦ by simp [V, hi]
  · have hz : z.val ∈ arm i ⁻¹' (spread V : Set (Space I c x)) := by simpa using h
    rw [trace V (fun j ↦ mem_of_mem_nhds (hv j))] at hz
    simp [V, hi] at hz

/-- The tip accumulates a transversal, but misses the closure of every countable part. -/
theorem not_tight_of_filter [Nontrivial X] [T1Space X] [c.filter.NeBot]
    (hle : c.filter ≤ cocountable) :
    ¬CountablyTightSpace (Space I c x) := by
  obtain ⟨y, hy⟩ := exists_ne x
  let z : {t // t ≠ x} := ⟨y, hy⟩
  intro h
  let f : I → Space I c x := fun i ↦ pt i z
  have ha : tip ∈ closure (range f) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨i, hi⟩ := ((op.mp ho).2 hu).exists
    exact ⟨f i, by simpa [f] using hi z.val, mem_range_self _⟩
  obtain ⟨S, hs, hc, hcl⟩ := h.out _ _ ha
  have hf : Function.Injective f := fun _ _ he ↦ (pt.inj he).1
  obtain ⟨U, hu, hU⟩ := avoid hle (hc.preimage hf) z
  obtain ⟨p, hp, hps⟩ := mem_closure_iff_nhds.mp hcl _ hu
  obtain ⟨i, rfl⟩ := hs hps
  exact hU i hps hp

/-- The cocountable wedge has uncountable tightness. -/
theorem not_countablyTight [Uncountable I] [Nontrivial X] [T1Space X] :
    ¬CountablyTightSpace (Space I true x) := by
  have : (true : Policy I).filter.NeBot :=
    ⟨fun he ↦ not_countable_univ (α := I) (by
      have hh : (∅ : Set I) ∈ (true : Policy I).filter := by rw [he]; trivial
      simpa using mem_cocountable.mp hh)⟩
  exact not_tight_of_filter le_rfl

private theorem finite_section [T1Space X] (z : {t // t ≠ x})
    {K : Set (Space I true x)} (hk : IsCompact K) :
    {i | pt i z ∈ K}.Finite := by
  let S := {i | pt i z ∈ K}
  by_contra h
  have : Infinite S := (show S.Infinite from h).to_subtype
  let e := Infinite.natEmbedding S
  let g (n : ℕ) := (e n).val
  let f (n : ℕ) : Space I true x := pt (g n) z
  obtain ⟨x, _, hx⟩ := hk.exists_mapClusterPt
    (show map f atTop ≤ 𝓟 K from le_principal_iff.mpr
      (show f ⁻¹' K ∈ atTop from Eventually.of_forall fun n ↦ (e n).property))
  cases x with
  | tip =>
    obtain ⟨U, hu, hU⟩ := avoid (c := (true : Policy I)) le_rfl (countable_range g) z
    obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.mp hx _
      hu).exists
    exact hU _ (mem_range_self n) hn
  | pt i q =>
    have hinj : Function.Injective g := Subtype.val_injective.comp e.injective
    have ht := hinj.tendsto_cofinite
    rw [Nat.cofinite_eq_atTop] at ht
    obtain ⟨n, ⟨r, hr⟩, hn⟩ := ((mapClusterPt_iff_frequently.mp hx _
      ((open_pt i).isOpen_range.mem_nhds (mem_range_self q))).and_eventually
        (ht.eventually (eventually_cofinite_ne i))).exists
    exact hn (pt.inj hr.symm).1

/-- Compact sets miss all but finitely many points on the transversal. -/
theorem not_sigmaCompact [Uncountable I] [T1Space X] [Nontrivial X] :
    ¬SigmaCompactSpace (Space I true x) := by
  obtain ⟨y, hy⟩ := exists_ne x
  let z : {t // t ≠ x} := ⟨y, hy⟩
  rintro ⟨K, hk, he⟩
  apply not_countable_univ (α := I)
  refine (countable_iUnion fun n ↦ (finite_section z (hk n)).countable).mono ?_
  intro i _
  simpa only [mem_iUnion, mem_ofPred_eq] using
    (show pt i z ∈ ⋃ n, K n from he.symm ▸ mem_univ _)

omit [TopologicalSpace X] in
/-- If an arm is no larger than the infinite index set, the wedge has the same cardinality. -/
theorem card {c : Policy I} [Infinite I] [Nontrivial X] (h : #X ≤ #I) : #(Space I c x) = #I := by
  refine le_antisymm ?_ ?_
  · have hs : Function.Surjective (fun p : I × X ↦ (arm p.1 p.2 : Space I c x)) := by
      intro p
      obtain ⟨i, y, rfl⟩ := all_arms p
      exact ⟨(i,y), rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' le_rfl h).trans (Cardinal.mul_eq_self (aleph0_le_mk I)).le
  · obtain ⟨y, hy⟩ := exists_ne x
    exact mk_le_of_injective (f := fun i ↦ (pt i ⟨y, hy⟩ : Space I c x))
      fun _ _ he ↦ (pt.inj he).1


/-- Two connected meagre metric spaces, with and without nonconstant paths. -/
def Petal : Bool → Type
  | false => FiniteSupportSequences
  | true => BernsteinPlane.carrier

instance (b : Bool) : TopologicalSpace (Petal b) := by
  cases b
  · exact inferInstanceAs (TopologicalSpace FiniteSupportSequences)
  · exact inferInstanceAs (TopologicalSpace BernsteinPlane.carrier)

/-- Use the zero sequence or a fixed point of the Bernstein set. -/
def origin : (b : Bool) → Petal b
  | false => (0 : FiniteSupportSequences)
  | true => Classical.arbitrary BernsteinPlane.carrier

variable (b : Bool)

instance : Nontrivial (Petal b) := by
  cases b
  · exact inferInstanceAs (Nontrivial FiniteSupportSequences)
  · change Nontrivial BernsteinPlane.carrier
    rw [← one_lt_iff_nontrivial, BernsteinPlane.cardinal_carrier]
    exact one_lt_aleph0.trans_le aleph0_le_continuum

instance : MetrizableSpace (Petal b) := by
  cases b
  · exact FiniteSupportSequences.metrizableSpace
  · exact inferInstanceAs (MetrizableSpace BernsteinPlane.carrier)

instance : SecondCountableTopology (Petal b) := by
  cases b
  · exact FiniteSupportSequences.secondCountableTopology
  · exact inferInstanceAs (SecondCountableTopology BernsteinPlane.carrier)

instance : PathConnectedSpace (Petal false) := by
  let := FiniteSupportSequences.injectivelyPathConnectedSpace
  exact inferInstanceAs (PathConnectedSpace FiniteSupportSequences)

instance : LocallyPathConnectedSpace (Petal false) := by
  let := FiniteSupportSequences.locallyInjectivelyPathConnectedSpace
  exact inferInstanceAs (LocallyPathConnectedSpace FiniteSupportSequences)

instance : SigmaCompactSpace (Petal false) := FiniteSupportSequences.sigmaCompactSpace

instance : TotallyPathDisconnectedSpace (Petal true) := BernsteinPlane.totally_path_disconnected

instance : ConnectedSpace (Petal b) := by
  cases b
  · infer_instance
  · change ConnectedSpace BernsteinPlane.carrier
    exact { toPreconnectedSpace := inferInstance, toNonempty := inferInstance }

instance : LocallyConnectedSpace (Petal b) := by
  cases b
  · infer_instance
  · exact BernsteinPlane.locallyConnectedSpace

/-- Each arm is meagre and so is the wedge. -/
theorem not_secondCategory {c : Policy I} [Nonempty I] :
    ¬¬IsMeagre (univ : Set (Space I c (origin b))) := by
  apply not_not.mpr
  apply meagre
  cases b
  · exact FiniteSupportSequences.isMeagre_univ
  · exact BernsteinPlane.isMeagre_univ

/-- The Bernstein arm precludes a countable compact cover. -/
theorem bernstein_not_sigmaCompact [Nonempty I] : ¬SigmaCompactSpace (Space I c (origin true)) :=
  not_sigmaCompact_of_arm BernsteinPlane.not_sigmaCompactSpace

/-- At least continuum many arms give a wedge of the same size as its index set. -/
theorem cardinality {c : Policy I} [Infinite I] (h : 𝔠 ≤ #I) : #(Space I c (origin b)) = #I :=
  card (cardinal_mk_le_continuum_of_secondCountable_t0.trans h)

end TopologyByExample.ExceptionWedge
