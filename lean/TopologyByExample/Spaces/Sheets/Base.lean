/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibreChain.Family

/-!
# Sheets over a connected basis

Attach finitely many open copies of each member of a countable connected
basis. Their multiplicities distinguish the members of the basis. At an
original point a neighbourhood contains every copy of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Sheets

variable (A : FibreChain.Data)

/-- A countable basis of connected open sets exists by local connectedness
and second countability. -/
theorem exists_charts :
    ∃ s ⊆ {U : Set A.carrier | IsOpen U ∧ IsConnected U},
      s.Countable ∧ IsTopologicalBasis s := by
  let : MetricSpace A.carrier := metrizableSpaceMetric A.carrier
  apply IsTopologicalBasis.exists_countable
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  intro x U hx hu
  obtain ⟨V, ⟨hv, hxv, hc⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hu.mem_nhds hx)
  exact ⟨V, ⟨hv, hc⟩, hxv, hs⟩

/-- The chosen countable basis of connected open sets. -/
def charts : Set (Set A.carrier) := (exists_charts A).choose

/-- One member of the basis. -/
abbrev Chart := ↥(charts A)

instance : Countable (Chart A) := (exists_charts A).choose_spec.2.1

/-- The chosen charts form a basis. -/
theorem basis : IsTopologicalBasis (charts A) := (exists_charts A).choose_spec.2.2

variable {A}

/-- Each chart is connected and nonempty. -/
theorem connected (U : Chart A) : IsConnected U.val :=
  ((exists_charts A).choose_spec.1 U.property).2

/-- A different natural number for each chart. -/
def code : Chart A → ℕ := (Countable.exists_injective_nat (Chart A)).choose

/-- Distinct charts have distinct codes. -/
theorem code_injective (A : FibreChain.Data) : Function.Injective (code (A := A)) :=
  (Countable.exists_injective_nat (Chart A)).choose_spec

/-- A chart and the number of a sheet over it. -/
abbrev Label (A : FibreChain.Data) := Σ U : Chart A, Fin (code U + 2)

/-- The set over which a given sheet lies. -/
abbrev dom (i : Label A) := i.1.val

/-- The domain of a sheet is open. -/
theorem open_dom (i : Label A) : IsOpen (dom i) := (basis A).isOpen i.1.property

/-- The domain of a sheet is connected. -/
theorem connected_dom (i : Label A) : IsConnected (dom i) := connected i.1

instance (i : Label A) : ConnectedSpace (dom i) :=
  isConnected_iff_connectedSpace.mp (connected_dom i)

/-- Every original point has copies in at least two sheets. -/
theorem two_labels (x : A.carrier) : ∃ i j : Label A, x ∈ dom i ∧ x ∈ dom j ∧ i ≠ j := by
  obtain ⟨U, hu, hx, -⟩ := (basis A).exists_subset_of_mem_open (mem_univ x) isOpen_univ
  let V : Chart A := ⟨U, hu⟩
  refine ⟨⟨V, ⟨0, by omega⟩⟩, ⟨V, ⟨1, by omega⟩⟩, hx, hx, ?_⟩
  intro h
  cases h

/-- Original points together with points in the open sheets. -/
inductive Space (A : FibreChain.Data)
  /-- An original point. -/
  | old (x : A.carrier)
  /-- A copy of a point in the given sheet. -/
  | copy (i : Label A) (x : dom i)

open Space

instance : Nonempty (Space A) := Nonempty.map old inferInstance

/-- Projection to the original space. -/
def p : Space A → A.carrier
  | old x => x
  | copy _ x => x.val

@[simp] theorem p_old (x : A.carrier) : p (old x) = x := rfl

@[simp] theorem p_copy (i : Label A) (x : dom i) : p (copy i x) = x.val := rfl

instance : TopologicalSpace (Space A) where
  IsOpen W := IsOpen (old ⁻¹' W) ∧ (∀ i, IsOpen (copy i ⁻¹' W)) ∧
    ∀ z, old (p z) ∈ W → z ∈ W
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ h g := ⟨h.1.inter g.1, fun i ↦ (h.2.1 i).inter (g.2.1 i),
    fun z hz ↦ ⟨h.2.2 z hz.1, g.2.2 z hz.2⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun i ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).2.1 i
    · rintro z ⟨U, hu, hz⟩
      exact ⟨U, hu, (h U hu).2.2 z hz⟩

/-- Every point specialises to its projection in the original space. -/
theorem specializes_old (z : Space A) : z ⤳ old (p z) :=
  specializes_iff_forall_open.mpr fun _ h hz ↦ h.2.2 z hz

/-- Projection restricts to the identity or a subtype inclusion on each piece. -/
theorem continuous_p (A : FibreChain.Data) : Continuous (p (A := A)) :=
  continuous_def.mpr fun _ h ↦
    ⟨h, fun _ ↦ h.preimage continuous_subtypeVal, fun _ hz ↦ hz⟩

/-- The projection is open because each sheet has open domain. -/
theorem open_p (A : FibreChain.Data) : IsOpenMap (p (A := A)) := by
  intro U hu
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨x | ⟨i, x⟩, hx, rfl⟩
  · exact Filter.mem_of_superset (hu.1.mem_nhds hx) fun y hy ↦ ⟨old y, hy, rfl⟩
  · have h := (open_dom i).isOpenMap_subtypeVal _ (hu.2.1 i)
    refine Filter.mem_of_superset (h.mem_nhds (mem_image_of_mem _ hx)) ?_
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨copy i y, hy, rfl⟩

/-- The original points form a closed copy of the original space. -/
theorem oldEmbedding (A : FibreChain.Data) : IsClosedEmbedding (old (A := A)) := by
  have hi : Function.Injective (old (A := A)) := fun _ _ h ↦ old.inj h
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hu
  apply isOpen_compl_iff.mp
  refine ⟨?_, ?_, ?_⟩
  · rw [preimage_compl, preimage_image_eq _ hi]
    exact hu.isOpen_compl
  · intro i
    rw [preimage_compl, show copy i ⁻¹' (old '' U : Set (Space A)) = ∅ by ext; simp]
    simp
  · rintro (x | ⟨i, x⟩) hx
    · exact hx
    · simp

/-- Each sheet is an open copy of its domain. -/
theorem copyEmbedding (i : Label A) : IsOpenEmbedding (copy i) := by
  have hi : Function.Injective (copy i) := by
    intro x y h
    cases h
    rfl
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.2.1 i) hi ?_
  intro U hu
  refine ⟨?_, ?_, ?_⟩
  · rw [show old ⁻¹' (copy i '' U) = ∅ by ext; simp]
    exact isOpen_empty
  · intro j
    by_cases h : i = j
    · subst j
      rwa [preimage_image_eq _ hi]
    · rw [show copy j ⁻¹' (copy i '' U) = ∅ by ext; simp [h]]
      exact isOpen_empty
  · simp

end TopologyByExample.Sheets
