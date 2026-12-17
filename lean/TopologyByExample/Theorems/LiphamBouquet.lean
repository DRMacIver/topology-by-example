/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HewittTPDCondensation
public import TopologyByExample.Theorems.LeafBundle014
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.TinyBundle070
public import TopologyByExample.Theorems.TinyBundle071
public import TopologyByExample.Theorems.TinyBundle072
public import TopologyByExample.Theorems.PortAdjunctionCover
public import TopologyByExample.Theorems.UniformBridgeProfile
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Operators.Sum

/-!
# Replacing a port in a Lipham space

All nontrivial connected sets in the model must meet pairwise at ports
other than the one being replaced. The projection has totally disconnected
fibres and is one-to-one at the remaining ports. Each model copy persists
as a retract, preserving obstructions to countable dispersion and tightness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Function TopologicalSpace Cardinal

namespace TopologyByExample.PortBouquet

variable {Y : Type} {P : Set Y} (B : Type*) (p : P)
  [TopologicalSpace B] [TopologicalSpace Y]

/-- Each copy is a section of the projection. -/
theorem embedding (b : B) : IsEmbedding (copy B p b) :=
  .of_leftInverse (project_copy B p b) (continuous_project B p) (PortAdjunction.continuous_copy b)

/-- The projection sees exactly the union of the traces on all the copies. -/
theorem open_project [Nonempty B] : IsOpenMap (project B p) := by
  intro s hs
  have he : project B p '' s = ⋃ b, copy B p b ⁻¹' s := by
    ext y
    constructor
    · rintro ⟨w,hw,rfl⟩
      obtain ⟨b,z,rfl⟩ := exists_copy B p w
      rw [project_copy]
      exact mem_iUnion.mpr ⟨b,hw⟩
    intro h
    obtain ⟨b,hb⟩ := mem_iUnion.mp h
    exact ⟨_,hb,project_copy B p b y⟩
  rw [he]
  exact isOpen_iUnion fun b ↦ hs.preimage (PortAdjunction.continuous_copy b)

/-- A meagre model gives a meagre bouquet, even with uncountably many copies. -/
theorem meagre [Nonempty B] (h : IsMeagre (univ : Set Y)) :
    IsMeagre (univ : Set (Space B p)) := by
  simpa only [preimage_univ] using h.preimage_of_isOpenMap
    (continuous_project B p) (open_project B p)

/-- No finite-deletion assumption is needed when the model already
has no countable dispersion set. -/
theorem biconnected [Nonempty B] [TotallyDisconnectedSpace B] [PreconnectedSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) (q : Other p)
    (hi : ∀ A D : Set Y, IsPreconnected A → IsPreconnected D →
      ¬A.Subsingleton → ¬D.Subsingleton → (A ∩ D ∩ (P \ {p.val})).Nonempty) :
    BiconnectedSpace (Space B p) := by
  have hcov : (univ : Set (Space B p)) = ⋃ b, range (copy B p b) :=
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨b,y,rfl⟩ := exists_copy B p x
      exact mem_iUnion.mpr ⟨b,mem_range_self _⟩).symm
  let : PreconnectedSpace (Space B p) := by
    constructor
    rw [hcov]
    exact isPreconnected_iUnion ⟨shared B p q,mem_iInter.mpr fun b ↦ ⟨_,copy_shared B p b q⟩⟩
      (fun b ↦ isPreconnected_range (PortAdjunction.continuous_copy b))
  refine biconnectedSpace_of_core_intersection (continuous_project B p)
    (isTotallyDisconnected_fiber B p hP) _ ?_ hi
  rintro y ⟨hy,hne⟩ a ha b hb
  let z : Other p := ⟨⟨y,hy⟩,fun e ↦ hne (congrArg Subtype.val e)⟩
  exact (eq_shared_of_project_eq B p z ha).trans (eq_shared_of_project_eq B p z hb).symm

/-- Every countable dispersion set restricts to one on each model copy. -/
theorem noCountable [Nonempty B] (h : ¬HasCountableDispersionSet Y) :
    ¬HasCountableDispersionSet (Space B p) := by
  intro hd
  obtain ⟨D,hc,ht⟩ := hd.exists_set
  let b := Classical.arbitrary B
  have he := embedding B p b
  apply h
  refine ⟨copy B p b ⁻¹' D,hc.preimage he.injective,?_⟩
  intro C hs hC x hx y hy
  apply he.injective
  exact ht _ (image_subset_iff.mpr hs) (hC.image _ he.continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

/-- A nontrivial convergent sequence survives inclusion of any copy. -/
theorem notSD [Nonempty B] (h : ¬SequentiallyDiscreteSpace Y) :
    ¬SequentiallyDiscreteSpace (Space B p) := by
  intro hd
  have he := embedding B p (Classical.arbitrary B)
  apply h
  refine ⟨fun u x hu ↦ ?_⟩
  exact (hd.eventually_eq_of_tendsto _ _ ((he.continuous.tendsto x).comp hu)).mono
    fun _ e ↦ he.injective e

omit [TopologicalSpace B] [TopologicalSpace Y] in
/-- The points have a pair of coordinates, unique away from the shared ports. -/
theorem size [Nonempty B] (h : #Y = 𝔠) : #(Space B p) = max #B 𝔠 := by
  apply le_antisymm
  · have hs : Surjective (fun a : B × Y ↦ copy B p a.1 a.2) := by
      intro x
      obtain ⟨b,y,rfl⟩ := exists_copy B p x
      exact ⟨(b,y),rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    simp only [mk_prod,lift_uzero,h,lift_continuum]
    exact (mul_le_mul' (le_max_left _ _) (le_max_right _ _)).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans (le_max_right _ _)))
  · refine max_le (mk_le_of_injective (f := base B p) ?_)
      ?_
    · exact fun _ _ e ↦ Sum.inl.inj (PortAdjunction.spine.inj e)
    simpa [h] using lift_mk_le_lift_mk_of_injective (injective_copy B p (Classical.arbitrary B))

end TopologyByExample.PortBouquet

namespace TopologyByExample.LiphamBouquet
open PortBouquet UniformUltrafilterOmegaOne
local notation "I" => UniformUltrafilterOmegaOne

/-- A closed discrete family of ports meeting each nontrivial connected set
on a large set of indices. -/
structure IndexedFrame {J : Type} (U : Ultrafilter J) (Y : Type) [TopologicalSpace Y] where
  /-- The common ports. -/
  a : J → Y
  /-- No single port is essential. -/
  free : ∀ j, {j} ∉ U
  /-- Different indices mark different points. -/
  inj : Injective a
  /-- Every subset of ports is closed. -/
  closed : ∀ s ⊆ range a, IsClosed s
  /-- Each nontrivial connected subset contains a large set of ports. -/
  large : ∀ {C : Set Y}, IsPreconnected C → ¬C.Subsingleton → {i | a i ∈ C} ∈ U

/-- The frame with uncountably many ports. -/
abbrev Frame (Y : Type) [TopologicalSpace Y] := IndexedFrame ultra Y

/-- Fix one index to replace. -/
def index {J : Type} (U : Ultrafilter J) : J := (U.nonempty_of_mem Filter.univ_mem).choose

/-- Distinguished port of the uniform frame. -/
abbrev idx : I := index ultra

variable {J : Type} {U : Ultrafilter J}
variable {Y : Type} [TopologicalSpace Y] (F : IndexedFrame U Y) (B : Type*)

/-- The port to be replaced. -/
def port : range F.a := ⟨F.a (index U),mem_range_self _⟩

/-- Replace one port by the label space. -/
abbrev Over := PortBouquet.Space B (port F)

variable [TopologicalSpace B]

theorem t1 [T1Space B] [T1Space Y] : T1Space (Over F B) :=
  PortAdjunction.t1Space F.closed

theorem normal [NormalSpace B] [CompletelyNormalSpace Y] : NormalSpace (Over F B) := by
  let : NormalSpace (B ⊕ Other (port F)) := normalSpace_sum_iff.mpr ⟨inferInstance,inferInstance⟩
  exact PortAdjunction.normalSpace F.closed

theorem complete [CompletelyNormalSpace Y] :
    CompletelyNormalSpace B ↔ CompletelyNormalSpace (Over F B) := by
  constructor
  · intro h
    let : CompletelyNormalSpace (B ⊕ Other (port F)) :=
      completelyNormalSpace_sum_iff.mpr ⟨h,inferInstance⟩
    exact PortAdjunction.completelyNormalSpace F.closed
  intro h
  exact (isClosedEmbedding_base B (port F) F.closed).isInducing.completelyNormalSpace

theorem perfect [PerfectlyNormalSpace Y] :
    PerfectlyNormalSpace B ↔ PerfectlyNormalSpace (Over F B) := by
  constructor
  · intro h
    let : PerfectlyNormalSpace (B ⊕ Other (port F)) :=
      perfectlyNormalSpace_sum_iff.mpr ⟨h,inferInstance⟩
    exact PortAdjunction.perfectlyNormalSpace F.closed
  intro h
  exact (isClosedEmbedding_base B (port F) F.closed).isInducing.perfectlyNormalSpace

theorem para [T2Space Y] [CompletelyNormalSpace Y] [ParacompactSpace Y]
    [NormalSpace B] [ParacompactSpace B] : ParacompactSpace (Over F B) := by
  let : NormalSpace (B ⊕ Other (port F)) := normalSpace_sum_iff.mpr ⟨inferInstance,inferInstance⟩
  let : ParacompactSpace (B ⊕ Other (port F)) :=
    paracompactSpace_sum_iff.mpr ⟨inferInstance,paracompactSpace_of_pseudoMetrizableSpace⟩
  exact PortAdjunction.paracompactSpace F.closed

theorem bic [Nonempty B] [TotallyDisconnectedSpace B] [PreconnectedSpace Y] :
    BiconnectedSpace (Over F B) := by
  have hn : {i | i ≠ index U} ∈ U := Ultrafilter.compl_mem_iff_notMem.mpr (F.free _)
  have ne (i : J) (h : i ≠ index U) : F.a i ≠ (port F).val := fun e ↦ h (F.inj e)
  obtain ⟨j,hj⟩ := U.nonempty_of_mem hn
  let q : Other (port F) := ⟨⟨_,mem_range_self j⟩,fun e ↦ ne j hj (congrArg Subtype.val e)⟩
  apply PortBouquet.biconnected B (port F) F.closed q
  intro A D hA hD ha hd
  obtain ⟨i,hi,h₁,h₂⟩ := U.nonempty_of_mem
    (U.inter_mem hn (U.inter_mem (F.large hA ha) (F.large hD hd)))
  exact ⟨F.a i,⟨h₁,h₂⟩,mem_range_self _,ne i hi⟩

/-- Deleting all the remaining shared ports disperses the bouquet. -/
theorem countableDispersion [Countable J] [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (Over F B) := by
  let p := port F
  let : Countable (range F.a) := (countable_range F.a).to_subtype
  have hinj : Injective (fun z : Other p ↦ z.point) := by
    rintro ⟨x,_⟩ ⟨y,_⟩ (h : x = y)
    subst y
    rfl
  let : Countable (Other p) := hinj.countable
  refine ⟨range (shared B p),countable_range _,?_⟩
  intro C hs hc
  have hsub : (project B p '' C).Subsingleton := by
    by_contra hn
    have h := F.large (hc.image _ (continuous_project B p).continuousOn) hn
    have he : {i | i ≠ index U} ∈ U := Ultrafilter.compl_mem_iff_notMem.mpr (F.free _)
    obtain ⟨i,hi,x,hx,hp⟩ := U.nonempty_of_mem (U.inter_mem he h)
    let z : Other p := ⟨⟨_,mem_range_self i⟩,fun e ↦ hi (F.inj (congrArg Subtype.val e))⟩
    exact hs hx ⟨z,(eq_shared_of_project_eq B p z hp).symm⟩
  intro x hx y hy
  exact isTotallyDisconnected_fiber B p F.closed (project B p x) C
    (fun _ hz ↦ hsub (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)) hc hx hy

theorem not_lindelof (F : Frame Y) (B : Type*) [TopologicalSpace B] [Nonempty B] :
    ¬LindelofSpace (Over F B) := by
  intro h
  have : LindelofSpace Y := LindelofSpace.of_continuous_surjective
    (continuous_project B (port F)) (fun y ↦ ⟨_,project_copy B (port F) (Classical.arbitrary B) y⟩)
  have hd : IsDiscrete (range F.a) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun s hs ↦ ⟨s,F.closed _ hs,inter_eq_left.mpr hs⟩
  have hc := (F.closed _ Subset.rfl).isLindelof.countable_of_isDiscrete hd
  exact notMem_ultra_of_countable (by simpa using hc.preimage F.inj) Filter.univ_mem

/-- The ports of the uniform tree are its apexes. -/
def uniform : Frame UniformBridgeTree where
  free i := notMem_ultra_of_countable (countable_singleton i)
  a := UniformBridgeTree.apex
  inj := UniformBridgeTree.apex_injective
  closed _ := UniformBridgeTree.closed_subset_apex
  large := UniformBridgeTree.large_apex

/-- The uniform bridge bouquet. -/
abbrev Tree := Over uniform B

theorem notTight [Nonempty B] : ¬CountablyTightSpace (Tree B) :=
  MediumCluster10.not_countablyTightSpace_of_isEmbedding
    (embedding B (port uniform) (Classical.arbitrary B)) UniformBridgeTree.not_countablyTightSpace

end TopologyByExample.LiphamBouquet
