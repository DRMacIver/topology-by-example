/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.CWFirstHomology
public import TopologyByExample.Slices.Dispersion.BridgeLocal
import all TopologyByExample.Slices.Dispersion.BridgeLocal
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Direct wedges at points with a contractible neighbourhood

The designated neighbourhoods of the two marked points form an open
neighbourhood of the glue. Their contractions paste because each fixes
the marked point throughout. This supplies the same hypothesis for the
next gluing and settles semilocal contractibility at the glue.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.PilotDirect

open WedgeAt ContinuousMap LocalHomotopy

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}
  {A : Set X} {B : Set Y}

/-- The marked point has an open neighbourhood contracting onto it while
fixing it throughout. -/
abbrev Good (x : X) : Prop :=
  ∃ A : Set X, IsOpen A ∧ ∃ hx : x ∈ A, Nonempty (PointedContraction (⟨x, hx⟩ : A))

/-- A contraction of the entire factor supplies the required neighbourhood. -/
theorem good_of_contraction
    (H : (ContinuousMap.const X x).HomotopyRel (ContinuousMap.id X) {x}) : Good x := by
  refine ⟨univ, isOpen_univ, mem_univ _, ⟨?_⟩⟩
  exact {
    map := ⟨fun p ↦ ⟨H (p.1, p.2.val), mem_univ _⟩, (H.continuous.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _⟩
    start := fun z ↦ Subtype.ext (H.map_zero_left z.val)
    finish := fun z ↦ Subtype.ext (H.map_one_left z.val)
    fixed := fun t ↦ Subtype.ext (H.eq_snd t rfl) }

/-- Open regions are obtained by imposing both projection conditions. -/
theorem open_region (x : X) (y : Y) (ha : IsOpen A) (hb : IsOpen B) :
    IsOpen (wedgeRegion x y A B) :=
  (ha.preimage continuous_retractLeft).inter (hb.preimage continuous_retractRight)

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- The two regions enlarged on the opposite sides cover the wedge. -/
theorem cover (hx : x ∈ A) (hy : y ∈ B) :
    wedgeRegion x y univ B ∪ wedgeRegion x y A univ = univ := by
  apply eq_univ_of_forall
  rintro (_ | z | z)
  · exact Or.inl ⟨trivial, hy⟩
  · exact Or.inl ⟨trivial, hy⟩
  exact Or.inr ⟨hx, trivial⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- The overlap retains the marked neighbourhood in each factor. -/
theorem inter : wedgeRegion x y univ B ∩ wedgeRegion x y A univ = wedgeRegion x y A B := by
  ext z
  exact ⟨fun h ↦ ⟨h.2.1, h.1.2⟩, fun h ↦ ⟨⟨trivial, h.2⟩, h.1, trivial⟩⟩

variable [T1Space X] [T1Space Y]

/-- The contractions agree throughout the shared track at the marked point. -/
def pointed (hx : x ∈ A) (hy : y ∈ B)
    (ha : PointedContraction (⟨x, hx⟩ : A)) (hb : PointedContraction (⟨y, hy⟩ : B)) :
    PointedContraction (regionGlue hx hy) := by
  let F := (regionInl (x := x) (A := A) hy).comp ha.map
  let G := (regionInr (y := y) (B := B) hx).comp hb.map
  have h (t : I) : F (t, ⟨x, hx⟩) = G (t, ⟨y, hy⟩) := by
    simp only [F, G, ContinuousMap.comp_apply, ha.fixed, hb.fixed, regionInr_base]
    rfl
  refine ⟨regionPaste hx hy F G h, ?_, ?_, ?_⟩
  · intro z
    rcases regionInl_or_inr hx hy z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · rw [regionPaste_inl]
      exact congrArg (regionInl hy) (ha.start a)
    rw [regionPaste_inr]
    exact (congrArg (regionInr hx) (hb.start b)).trans (regionInr_base hx hy)
  · intro z
    rcases regionInl_or_inr hx hy z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · rw [regionPaste_inl]
      exact congrArg (regionInl hy) (ha.finish a)
    rw [regionPaste_inr]
    exact congrArg (regionInr hx) (hb.finish b)
  intro t
  rw [regionGlue, regionPaste_inl]
  exact congrArg (regionInl hy) (ha.fixed t)

/-- The glued point is eligible for another attachment. -/
theorem good_glue (hx : Good x) (hy : Good y) : Good (glue : WedgeAt X Y x y) := by
  obtain ⟨A, ho, ha, ⟨ca⟩⟩ := hx
  obtain ⟨B, hp, hb, ⟨cb⟩⟩ := hy
  refine ⟨_, open_region x y ho hp, ⟨ha, hb⟩, ?_⟩
  have e : (⟨glue, ha, hb⟩ : wedgeRegion x y A B) = regionGlue ha hb :=
    Subtype.ext inl_base.symm
  rw [e]
  exact ⟨pointed ha hb ca cb⟩

/-- The intersection is contractible and in particular path connected. -/
theorem contractible_inter (hx : x ∈ A) (hy : y ∈ B)
    (ha : PointedContraction (⟨x, hx⟩ : A)) (hb : PointedContraction (⟨y, hy⟩ : B)) :
    ContractibleSpace
      (wedgeRegion x y univ B ∩ wedgeRegion x y A univ : Set (WedgeAt X Y x y)) := by
  rw [inter]
  exact regionContractible hx hy ha hb

/-- Semilocal contractibility is tested separately on the two summands. -/
theorem semiContractible_iff (hx : Good x) (hy : Good y) :
    SemiContractible (WedgeAt X Y x y) ↔ SemiContractible X ∧ SemiContractible Y := by
  constructor
  · intro h
    exact ⟨PilotBridge.semiContractible_retract WedgeAt.continuous_inl continuous_retractLeft
      retractLeft_inl h, PilotBridge.semiContractible_retract WedgeAt.continuous_inr
        continuous_retractRight retractRight_inr h⟩
  rintro ⟨hl, hr⟩ z
  by_cases hx' : z ∈ range inl
  · by_cases hy' : z ∈ range inr
    · have he : z = glue := range_inl_inter_range_inr.subset ⟨hx', hy'⟩
      subst z
      obtain ⟨A, ho, ha, ⟨ca⟩⟩ := hx
      obtain ⟨B, hp, hb, ⟨cb⟩⟩ := hy
      have := regionContractible ha hb ca cb
      exact ⟨_, (open_region x y ho hp).mem_nhds ⟨ha, hb⟩,
        (id_nullhomotopic _).comp_right ⟨Subtype.val, continuous_subtypeVal⟩⟩
    refine PilotBridge.pull_id hl inl retractLeft WedgeAt.continuous_inl
      continuous_retractLeft z ?_
    have ho := (isClosedEmbedding_inr (x₀ := x) (y₀ := y) isClosed_singleton).isClosed_range
    filter_upwards [ho.isOpen_compl.mem_nhds hy'] with w hw
    obtain ⟨u, rfl⟩ :=
      (WedgeAt.range_inl_union_range_inr.symm.subset (mem_univ w)).resolve_right hw
    rw [retractLeft_inl]
  refine PilotBridge.pull_id hr inr retractRight WedgeAt.continuous_inr continuous_retractRight z ?_
  have ho := (isClosedEmbedding_inl (x₀ := x) (y₀ := y) isClosed_singleton).isClosed_range
  filter_upwards [ho.isOpen_compl.mem_nhds hx'] with w hw
  obtain ⟨v, rfl⟩ :=
    (WedgeAt.range_inl_union_range_inr.symm.subset (mem_univ w)).resolve_left hw
  rw [retractRight_inr]

end TopologyByExample.PilotDirect
