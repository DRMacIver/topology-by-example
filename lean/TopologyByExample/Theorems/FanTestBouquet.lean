/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanDecoration
public import TopologyByExample.Spaces.FanTestTree
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.LeafBundle002
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.TinyBundle060
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.StoneCechButterflyCH
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers

/-!
# Fan test bouquets

Use the fan test tree as the model for port replacement. Sequentiality
can be tested on the individual pieces, as can the closedness of the set
of all points in the closure of a countable subset of a fixed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter Function TopologicalSpace Cardinal

namespace TopologyByExample.LiphamBouquet
open PortBouquet FanDecoration

variable {J : Type} {U : Ultrafilter J}
variable {Y : Type} [TopologicalSpace Y] (F : IndexedFrame U Y) (B : Type*) [TopologicalSpace B]

theorem sequential [SequentialSpace Y] : SequentialSpace B ↔ SequentialSpace (Over F B) := by
  constructor
  · intro h
    let : SequentialSpace (B ⊕ Other (port F)) :=
      CompactHausdorff.sum_sequential_iff.mpr ⟨h,inferInstance⟩
    refine ⟨fun s hs ↦ PortAdjunction.isClosed_iff.mpr ⟨?_,fun b ↦ ?_⟩⟩
    · exact (hs.preimage PortAdjunction.continuous_spine.seqContinuous).isClosed
    exact (hs.preimage (PortAdjunction.continuous_copy b).seqContinuous).isClosed
  intro h
  exact PointExtension.sequential_closed (isClosedEmbedding_base B (port F) F.closed)

theorem tight [SequentialSpace Y] [CountablyTightSpace B] : CountablyTightSpace (Over F B) := by
  let : CountablyTightSpace Y := CompactHausdorff.sequential_countablyTight
  let : CountablyTightSpace (Other (port F)) := CompactHausdorff.sequential_countablyTight
  let : CountablyTightSpace (B ⊕ Other (port F)) :=
    CompactHausdorff.countablyTightSpace_sum_iff.mpr ⟨inferInstance,inferInstance⟩
  refine ⟨fun A x hx ↦ ?_⟩
  let S : Set (Over F B) := {y | ∃ C ⊆ A, C.Countable ∧ y ∈ closure C}
  have hc : IsClosed S := PortAdjunction.isClosed_iff.mpr
    ⟨BiconnectedBridgeTree.tightPreimage A _ PortAdjunction.continuous_spine,
    fun b ↦ BiconnectedBridgeTree.tightPreimage A _ (PortAdjunction.continuous_copy b)⟩
  have hs : A ⊆ S := fun y hy ↦
    ⟨{y},singleton_subset_iff.mpr hy,countable_singleton y,subset_closure rfl⟩
  exact closure_minimal hs hc hx

instance decoratedSequential [SequentialSpace Y] (R : Row F) :
    SequentialSpace (FanDecoration.Space R) where
  isClosed_of_seq s hs := by
    rw [← isOpen_compl_iff,ApexWedge.open_iff,preimage_compl,preimage_compl]
    exact ⟨(hs.preimage ApexWedge.continuous_left.seqContinuous).isClosed.isOpen_compl,
      (hs.preimage ApexWedge.continuous_right.seqContinuous).isClosed.isOpen_compl⟩

open FanTests FanTests.Tree SequentialBridge BiconnectedBridge

/-- The apexes in the tree of convergence tests. -/
def treeFrame (J : Type) [FanTests.System J] : IndexedFrame (system J) (TreeOf J) where
  free := FanTests.System.free
  a := apex
  inj := injective_apex
  closed s hs := image_preimage_eq_of_subset hs ▸ isClosed_apex (apex ⁻¹' s)
  large := large_apex

/-- The original uniform frame. -/
abbrev tests := treeFrame I

/-- A sequence of shifts converging to the centre. -/
def shifts : Test where
  x := centre
  hx := Or.inl rfl
  u n := ⟨shift (idx.1,n) centre,shift_bad _ _⟩
  ht := tendsto_shift (i := fun n ↦ (idx.1,n)) (fun _ _ h ↦ congrArg Prod.snd h) centre

/-- The first fan of this test carries the additional marks. -/
def firstRow {J : Type} [FanTests.System J] (i₀ : J) (t₀ : TestOf J) :
    Row (treeFrame J) where
  f := arm (apex i₀) t₀ 0
  cont := continuous_arm _ _ _
  inj := by
    intro x y h
    unfold arm at h
    split at h <;> split at h <;> simp_all
  avoid z h := by
    obtain ⟨i,hi⟩ := h
    change apex i = arm _ _ _ z at hi
    unfold arm at hi
    split at hi <;> cases hi
  closed s hs := by
    apply isOpen_compl_iff.mp
    constructor
    · intro w t n
      rw [preimage_compl]
      apply isOpen_compl_iff.mpr
      by_cases h : apex i₀ = w ∧ t₀ = t ∧ 0 = n
      · obtain ⟨rfl,rfl,rfl⟩ := h
        have hinj : Injective (arm (apex i₀) t₀ 0) := by
          intro x y e
          unfold arm at e
          split at e <;> split at e <;> simp_all
        rw [preimage_image_eq _ hinj]
        exact closed_marks _ hs
      apply Set.Subsingleton.isClosed
      apply (show ({q} : Set Z).Subsingleton from subsingleton_singleton).anti
      rintro z ⟨y,_,hy⟩
      by_contra hn
      rw [arm_inner _ _ _ ⟨z,hn⟩] at hy
      by_cases he : y = q
      · rw [he,arm_q] at hy; cases hy
      rw [arm_inner _ _ _ ⟨y,he⟩] at hy
      obtain ⟨h₁,h₂,h₃,_⟩ := TreeOf.inner.inj hy
      exact h ⟨h₁,h₂,h₃⟩
    intro w t _
    filter_upwards [eventually_gt_atTop 0] with n hn
    rintro ⟨z,_,e⟩
    rw [feet_eq] at e
    by_cases he : z = q
    · rw [he,arm_q] at e; cases e
    rw [arm_inner _ _ _ ⟨z,he⟩] at e
    exact hn.ne (TreeOf.inner.inj e).2.2.1

/-- Mark the first shifted fan in the uniform tree. -/
abbrev testRow := firstRow idx shifts

/-- Test bouquets without the added fan. -/
abbrev Plain := Over tests B

/-- Test bouquets with the extra fan. -/
abbrev Extra := Over (frame testRow) B

universe u

/-- A copy of the original tree witnesses four persistent obstructions. -/
theorem obstructions {X : Type u} [TopologicalSpace X] {f : FanTests.Tree → X}
    (he : IsEmbedding f) :
    ¬CardinalityAtMostTwoToContinuum X ∧ ¬HasCountableDispersionSet X ∧
      ¬FrechetUrysohnSpace X ∧ ¬SequentiallyDiscreteSpace X := by
  refine ⟨?_,?_,fun _ ↦ not_frechetUrysohn he.isInducing.frechetUrysohnSpace,?_⟩
  · intro h
    apply large
    have hl := lift_mk_le_lift_mk_of_injective he.injective
    change #X ≤ 2 ^ 𝔠 at h
    change #FanTests.Tree ≤ 2 ^ 𝔠
    have hle := hl.trans (lift_le.mpr h)
    apply Cardinal.lift_le.{u,0}.mp
    simpa only [lift_power, lift_continuum, lift_ofNat] using hle
  · rintro ⟨D,hc,ht⟩
    apply not_hasCountableDispersionSet
    refine ⟨f ⁻¹' D,hc.preimage he.injective,?_⟩
    intro C hs hC x hx y hy
    exact he.injective (ht _ (image_subset_iff.mpr hs) (hC.image _ he.continuous.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  · intro h
    have ht := tendsto_feet (apex idx) shifts
    obtain ⟨n,hn⟩ := (h.eventually_eq_of_tendsto _ _ ((he.continuous.tendsto _).comp ht)).exists
    have heq := he.injective hn
    rw [feet_eq,show shifts.x = centre from rfl,point_centre] at heq
    cases heq

variable [Nonempty B]

theorem plainProfile :
    ¬CardinalityAtMostTwoToContinuum (Plain B) ∧ ¬HasCountableDispersionSet (Plain B) ∧
      ¬FrechetUrysohnSpace (Plain B) ∧ ¬SequentiallyDiscreteSpace (Plain B) :=
  obstructions (PortBouquet.embedding B (port tests) (Classical.arbitrary B))

theorem extraProfile :
    ¬CardinalityAtMostTwoToContinuum (Extra B) ∧ ¬HasCountableDispersionSet (Extra B) ∧
      ¬FrechetUrysohnSpace (Extra B) ∧ ¬SequentiallyDiscreteSpace (Extra B) :=
  obstructions ((PortBouquet.embedding B (port (frame testRow)) (Classical.arbitrary B)).comp
    (leftClosed testRow).isEmbedding)

/-- In a homogeneous bouquet an open sequential piece supplies a sequential
neighbourhood at every point, forcing the label space to be sequential. -/
theorem homogeneous_labels [HomogeneousSpace (Plain B)] : SequentialSpace B := by
  apply (sequential tests B).mpr
  let b := Classical.arbitrary B
  let f := PortBouquet.copy B (port tests) b
  have hf : Continuous f := PortAdjunction.continuous_copy b
  let z := feet (apex idx) shifts 0
  have hz : z ∉ range tests.a := by
    rintro ⟨i,h⟩
    change apex i = feet (apex idx) shifts 0 at h
    rw [feet_eq] at h
    cases h
  constructor
  intro S hs
  rw [← isOpen_compl_iff]
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  obtain ⟨e,he⟩ := HomogeneousSpace.out (f z) x
  let U := (e ∘ f) ⁻¹' Sᶜ \ range tests.a
  have ho : IsOpen U := by
    unfold U
    rw [preimage_compl]
    exact (hs.preimage (e.continuous.comp hf).seqContinuous).isClosed.isOpen_compl.sdiff
      (tests.closed _ Subset.rfl)
  have hfo : IsOpen (f '' U) := PortAdjunction.open_copy b ho (fun _ h ↦ h.2)
  have hzo : z ∈ U := ⟨by rwa [mem_preimage,comp_apply,he],hz⟩
  refine mem_of_superset ((e.isOpenMap _ hfo).mem_nhds ⟨_,mem_image_of_mem f hzo,he⟩) ?_
  rintro _ ⟨_,⟨y,hy,rfl⟩,rfl⟩
  exact hy.1

end TopologyByExample.LiphamBouquet
