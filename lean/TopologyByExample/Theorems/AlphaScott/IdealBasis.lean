/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Ladder
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GenericPoints

/-!
# Ideals of stages and isolated points

Replace each stage by its principal ideal and add all remaining ideals.
For each point of the original set add a leaf whose predecessors are the
ideals using only the tests passed by that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Order Topology

namespace TopologyByExample.Alpha.ScottLadder

variable {X : Type*}

/-- Ideals of stages together with the points on which tests are evaluated. -/
inductive Point (V : OmegaOne → Set X)
  /-- A directed lower set of stages. -/
  | node (I : Ideal Stage)
  /-- An isolated copy of the point `y`. -/
  | leaf (y : X)

open Point

variable {V : OmegaOne → Set X} {p q : Point V} {a b : Stage} {I : Ideal Stage}

/-- Stages below a point. For a leaf they need not be directed. -/
def active : Point V → Set Stage
  | node I => I
  | leaf y => {a | ∀ i ∈ a.labels, y ∈ V i}

/-- A successful stage entails all smaller stages. -/
theorem active_lower (q : Point V) : IsLowerSet (active q) := by
  cases q with
  | node I => exact I.lower
  | leaf y => exact fun _ _ hab h i hi ↦ h i (Stage.labels_mono hab hi)

/-- Testing a single stage. -/
def cone (V : OmegaOne → Set X) (a : Stage) : Set (Point V) := {q | a ∈ active q}

/-- Extending a stage shrinks its cone. -/
theorem cone_anti (V : OmegaOne → Set X) (h : a ≤ b) : cone V b ⊆ cone V a :=
  fun q hq ↦ active_lower q h hq

/-- Every stage has its own point. -/
def stage (V : OmegaOne → Set X) (a : Stage) : Point V := node (Ideal.principal a)

/-- The designated limit point is the top ideal. -/
def apex (V : OmegaOne → Set X) : Point V := node ⊤

/-- The cone of a stage contains the corresponding principal ideal. -/
theorem stage_mem (V : OmegaOne → Set X) (a : Stage) : stage V a ∈ cone V a :=
  Ideal.mem_principal.mpr (le_refl a)

/-- Every stage belongs to the top ideal. -/
theorem apex_mem (V : OmegaOne → Set X) (a : Stage) : apex V ∈ cone V a :=
  mem_univ a

/-- Cones and singletons of leaves form a base. -/
instance : TopologicalSpace (Point V) where
  IsOpen U := ∀ I, node I ∈ U → ∃ a ∈ I, cone V a ⊆ U
  isOpen_univ I _ := by
    obtain ⟨a, ha⟩ := I.nonempty
    exact ⟨a, ha, subset_univ _⟩
  isOpen_inter U W hU hW I h := by
    obtain ⟨a, ha, hs⟩ := hU I h.1
    obtain ⟨b, hb, ht⟩ := hW I h.2
    obtain ⟨c, hc, hac, hbc⟩ := I.directed a ha b hb
    exact ⟨c, hc, subset_inter ((cone_anti V hac).trans hs) ((cone_anti V hbc).trans ht)⟩
  isOpen_sUnion F hF I h := by
    obtain ⟨U, hu, hp⟩ := h
    obtain ⟨a, ha, hs⟩ := hF U hu I hp
    exact ⟨a, ha, hs.trans (subset_sUnion_of_mem hu)⟩

/-- A cone is open. -/
theorem isOpen_cone (V : OmegaOne → Set X) (a : Stage) : IsOpen (cone V a) :=
  fun _ ha ↦ ⟨a, ha, Subset.rfl⟩

/-- Each leaf is isolated. -/
theorem isOpen_leaf (V : OmegaOne → Set X) (y : X) : IsOpen ({leaf y} : Set (Point V)) :=
  fun _ h ↦ by cases h

/-- Specialisation preserves all active stages. -/
theorem active_mono (h : SpecLE p q) : active p ⊆ active q :=
  fun a ha ↦ specLE_iff_forall_isOpen.mp h _ (isOpen_cone V a) ha

/-- An ideal lies below a point exactly when every stage in it is active there. -/
theorem node_le : SpecLE (node I) q ↔ (I : Set Stage) ⊆ active q := by
  refine ⟨active_mono, fun h ↦ specLE_iff_forall_isOpen.mpr fun U ho hp ↦ ?_⟩
  obtain ⟨a, ha, hs⟩ := ho I hp
  exact hs (h ha)

/-- Each cone is the upper set of its stage. -/
theorem stage_le : SpecLE (stage V a) q ↔ q ∈ cone V a :=
  ⟨fun h ↦ active_mono h (stage_mem V a),
    fun h ↦ node_le.mpr (fun _ hb ↦ active_lower q (Ideal.mem_principal.mp hb) h)⟩

/-- A leaf is maximal. -/
theorem eq_of_leaf {y : X} (h : SpecLE (leaf y) q) : q = leaf y :=
  specLE_iff_forall_isOpen.mp h _ (isOpen_leaf V y) rfl

/-- Cones are open principal upper sets. -/
theorem saturation_stage (V : OmegaOne → Set X) (a : Stage) :
    saturation {stage V a} = cone V a := by
  rw [saturation_singleton_eq]
  exact Set.ext fun _ ↦ stage_le

/-- The ideal model has a basis of open principal upper sets. -/
instance : BSpace (Point V) where
  exists_open_saturation U hU p hp := by
    cases p with
    | node I =>
      obtain ⟨a, ha, hs⟩ := hU I hp
      exact ⟨stage V a, hs (stage_mem V a), (saturation_stage V a).symm ▸ isOpen_cone V a,
        (saturation_stage V a).symm ▸ (show node I ∈ cone V a from ha)⟩
    | leaf y =>
      have h : saturation ({leaf y} : Set (Point V)) = {leaf y} :=
        IsOpen.isSaturated (isOpen_leaf V y)
      exact ⟨leaf y, hp, h.symm ▸ isOpen_leaf V y, mem_saturation_singleton _⟩

/-- The topology distinguishes different ideals as well as all leaves. -/
instance : T0Space (Point V) where
  t0 {p q} h := by
    have hpq := specLE_iff_specializes.mpr h.symm.specializes
    have hqp := specLE_iff_specializes.mpr h.specializes
    cases p with
    | leaf y => exact (eq_of_leaf hpq).symm
    | node I =>
      cases q with
      | leaf y => exact eq_of_leaf hqp
      | node J =>
        exact congrArg node (Order.Ideal.ext (Subset.antisymm (node_le.mp hpq) (node_le.mp hqp)))

/-- The unique level zero stage is below all points. -/
theorem cone_bot (V : OmegaOne → Set X) : cone V ⊥ = univ := by
  refine eq_univ_of_forall fun p ↦ ?_
  cases p with
  | node I =>
    obtain ⟨a, ha⟩ := I.nonempty
    exact I.lower bot_le ha
  | leaf y => exact fun i hi ↦ (notMem_empty i hi).elim

instance : HasFocalPoint (Point V) where
  out := ⟨stage V ⊥, fun q ↦ specLE_iff_specializes.mp (stage_le.mpr
    ((cone_bot V).ge (mem_univ q)))⟩

instance : CompactSpace (Point V) where
  isCompact_univ := by
    rw [← cone_bot V, ← saturation_stage]
    exact isCompact_saturation_singleton _

end TopologyByExample.Alpha.ScottLadder
