/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Semicontinuity.Hemicontinuity
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Enlarging upper semicontinuous compact-valued fields

Record all values that a contraction can take on a compact field,
together with its endpoint even at empty fibers. The result is
upper semicontinuous. One can therefore enlarge a given compact
field simultaneously by a locally finite family of such contractions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [TopologicalSpace E]

/-- A continuous family of motions in the ambient space which start
at the identity and end at a single point in each fiber. -/
structure SelectionCone (X E : Type*) [TopologicalSpace X] [TopologicalSpace E] where
  /-- Final point in the fiber over each parameter. -/
  apex : X → E
  /-- The motion at each parameter, starting point and time. -/
  move : X → E → ℝ → E
  /-- Continuity of the final points. -/
  continuous_apex : Continuous apex
  /-- Joint continuity of the motion. -/
  continuous_move : Continuous (fun p : X × E × ℝ ↦ move p.1 p.2.1 p.2.2)
  /-- Initial condition. -/
  start : ∀ x v, move x v 0 = v
  /-- Final condition. -/
  finish : ∀ x v, move x v 1 = apex x

namespace SelectionCone

variable (c : SelectionCone X E) {K : X → Set E}

/-- Points visited during the motion, including the apex. -/
def trace (K : X → Set E) (x : X) : Set E :=
  {c.apex x} ∪ (fun p : E × ℝ ↦ c.move x p.1 p.2) '' (K x ×ˢ Icc (0 : ℝ) 1)

/-- The apex always belongs to the trace, even for an empty input. -/
theorem apex_mem (K : X → Set E) (x) : c.apex x ∈ c.trace K x :=
  Or.inl rfl

/-- Every intermediate point is in the trace. -/
theorem move_mem {x : X} {v : E} {t : ℝ} (hv : v ∈ K x) (ht : t ∈ Icc (0 : ℝ) 1) :
    c.move x v t ∈ c.trace K x :=
  Or.inr ⟨(v, t), ⟨hv, ht⟩, rfl⟩

/-- Compact inputs give compact traces. -/
theorem isCompact_trace {x : X} (hk : IsCompact (K x)) : IsCompact (c.trace K x) :=
  isCompact_singleton.union ((hk.prod isCompact_Icc).image
    (c.continuous_move.comp (continuous_const.prodMk continuous_id)))

/-- The trace of an upper semicontinuous compact-valued field is
upper semicontinuous. -/
theorem upper_trace (hu : UpperHemicontinuous K) (hk : ∀ x, IsCompact (K x)) :
    UpperHemicontinuous (c.trace K) := by
  apply UpperHemicontinuous.of_forall_isOpen
  intro x U ho hs
  let f (p : X × E × ℝ) := c.move p.1 p.2.1 p.2.2
  have h : {x} ×ˢ (K x ×ˢ Icc (0 : ℝ) 1) ⊆ f ⁻¹' U := by
    rintro ⟨_, v, t⟩ ⟨(rfl : _ = x), hv, ht⟩
    exact hs (c.move_mem hv ht)
  obtain ⟨V, W, hv, hw, hx, hkw, hwU⟩ := generalized_tube_lemma isCompact_singleton
    ((hk x).prod isCompact_Icc) (ho.preimage c.continuous_move) h
  obtain ⟨S, T, hS, _, hsK, ht, hst⟩ :=
    generalized_tube_lemma (hk x) isCompact_Icc hw hkw
  filter_upwards [hv.mem_nhds (hx (mem_singleton _)), hu.forall_isOpen x _ hS hsK,
    (ho.preimage c.continuous_apex).mem_nhds (hs (c.apex_mem K x))] with y hy hys hya
  rintro _ (rfl | ⟨⟨v, t⟩, ⟨hv, htt⟩, rfl⟩)
  · exact hya
  · exact hwU (show (y, v, t) ∈ V ×ˢ W from ⟨hy, hst ⟨hys hv, ht htt⟩⟩)

end SelectionCone

/-- Take the union of upper semicontinuous fields on the members
of a locally finite closed family containing the given point. -/
theorem upperHemicontinuous_locallyFinite_union {ι : Type*} {V : ι → Set X}
    (hf : LocallyFinite V) (hcl : ∀ i, IsClosed (V i)) {F : ι → X → Set E}
    (hu : ∀ i, UpperHemicontinuous (F i)) :
    UpperHemicontinuous (fun x ↦ ⋃ i ∈ {j | x ∈ V j}, F i x) := by
  apply UpperHemicontinuous.of_forall_isOpen
  intro x U ho hs
  have h : ∀ᶠ y in 𝓝 x, ∀ i ∈ {j | x ∈ V j}, F i y ⊆ U :=
    (hf.point_finite x).eventually_all.mpr fun i hi ↦ (hu i).forall_isOpen x U ho
      (fun _ hv ↦ hs (mem_iUnion₂.mpr ⟨i, hi, hv⟩))
  filter_upwards [h, hf.eventually_subset hcl x] with y hy hy'
  exact iUnion₂_subset fun i hi ↦ hy i (hy' hi)

/-- Every upper semicontinuous compact-valued subfield, allowing empty
fibers, can be contracted locally inside the given field by a continuous
motion defined on the ambient space. -/
def HasLocalSelectionCones (G : X → Set E) : Prop :=
  ∀ K : X → Set E, UpperHemicontinuous K → (∀ x, IsCompact (K x)) → (∀ x, K x ⊆ G x) →
    ∀ x, ∃ c : SelectionCone X E, ∀ᶠ y in 𝓝 x, c.trace K y ⊆ G y

/-- Enlarge an upper semicontinuous compact-valued field by a family
of cones, one on each member of an open cover. -/
theorem HasLocalSelectionCones.enlarge [ParacompactSpace X] [T2Space X]
    {G : X → Set E} (h : HasLocalSelectionCones G)
    {K : X → Set E} (hu : UpperHemicontinuous K) (hk : ∀ x, IsCompact (K x))
    (hs : ∀ x, K x ⊆ G x) :
    ∃ L : X → Set E, UpperHemicontinuous L ∧ (∀ x, IsCompact (L x)) ∧
      (∀ x, L x ⊆ G x) ∧ (∀ x, K x ⊆ L x) ∧
      ∃ (U : X → Set X) (c : X → SelectionCone X E),
        (∀ i, IsOpen (U i)) ∧ (⋃ i, U i = univ) ∧ ∀ i, ∀ x ∈ U i, (c i).trace K x ⊆ L x := by
  choose c hc using h K hu hk hs
  choose W hw hwopen hx using fun x ↦ mem_nhds_iff.mp (hc x)
  obtain ⟨V, hv, hV, hf, hVw⟩ := precise_refinement W hwopen
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hx x⟩)
  obtain ⟨U, hU, ho, hUv⟩ := exists_iUnion_eq_closure_subset hv hf.point_finite hV
  let D (i : X) := closure (U i)
  have hd : LocallyFinite D := hf.subset hUv
  let L (x : X) := K x ∪ ⋃ i ∈ {j | x ∈ D j}, (c i).trace K x
  refine ⟨L, hu.union (upperHemicontinuous_locallyFinite_union hd
    (fun _ ↦ isClosed_closure) (fun i ↦ (c i).upper_trace hu hk)), fun x ↦ ?_,
    fun x ↦ ?_, fun _ ↦ subset_union_left, U, c, ho, hU, fun i x hix v hv ↦ ?_⟩
  · exact (hk x).union ((hd.point_finite x).isCompact_biUnion fun i _ ↦
      (c i).isCompact_trace (hk x))
  · exact union_subset (hs x) (iUnion₂_subset fun i hi ↦ hw i (hVw i (hUv i hi)))
  · exact Or.inr (mem_iUnion₂.mpr ⟨i, subset_closure hix, hv⟩)

end TopologyByExample.Banach
