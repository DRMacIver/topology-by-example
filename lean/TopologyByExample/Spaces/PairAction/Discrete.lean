/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAction.Topology

/-!
# The connected vertex space has a discrete compact-open homeomorphism group

Common closure of pairs gives connectedness. Every marker has at least
eight vertices, so if all its images carry singleton colours at one test,
they lie in the distinguished bad set of that test. The colours then
specify the images individually. Testing the images of a single marker
therefore isolates a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PairAction

-- The two actions intentionally use different local configurations.
set_option linter.concreteInstances false

variable [Config]

attribute [local instance] topology

/-- Every pair of open neighbourhoods has intersecting closures. -/
theorem preconnected : PreconnectedSpace X := by
  classical
  refine preconnectedSpace_iff_clopen.mpr fun V hv ↦ ?_
  by_contra! h
  obtain ⟨x, hx⟩ := h.1
  obtain ⟨y, hy⟩ := nonempty_compl.mpr h.2
  have hg : Good {x, y} := .inl (Finset.card_le_two.trans (by decide))
  let U (z : X) := if z ∈ V then V else Vᶜ
  have ho (z) : IsOpen (U z) := by
    unfold U
    split
    · exact hv.isOpen
    · exact hv.isClosed.isOpen_compl
  have hu (z) : z ∈ U z := by
    unfold U
    split
    · assumption
    · exact ‹z ∉ V›
  obtain ⟨w, hw⟩ := (common_iff _).mpr hg U (fun z _ ↦ ho z) (fun z _ ↦ hu z)
  have hm := hw x (by simp)
  have hn := hw y (by simp)
  rw [show U x = V from ite_eq_left hx, hv.isClosed.closure_eq] at hm
  rw [show U y = Vᶜ from ite_eq_right hy, hv.isOpen.isClosed_compl.closure_eq] at hn
  exact hn hm

private theorem determined_by_tubes (f g : X ≃ₜ X) (s : Finset X) (hs : anchors ⊆ s)
    (hc : 7 < s.card) (hg : Good s) (b : Bad) (hb : s.image f ⊆ b.val)
    (h : ∀ v ∈ s, g v ∈ tube (f v) {(b, unit)}) : g = f := by
  have hh (x) (hx : x ∈ s) : paint b (g x) = {f x} := by
    have hu : paint b (g x) ⊆ paint b (f x) :=
      h x hx (b, unit) (Finset.mem_singleton_self _)
    rw [paint_self b (hb (Finset.mem_image_of_mem _ hx))] at hu
    obtain ⟨a, ha⟩ := (paint_valid b (g x)).1
    refine Finset.Subset.antisymm hu (Finset.singleton_subset_iff.mpr ?_)
    exact Finset.mem_singleton.mp (hu ha) ▸ ha
  have hsub : s.image g ⊆ b.val := by
    by_contra hn
    have hsing : ∀ y ∈ s.image g, ∃ z, paint b y = {z} := by
      intro y hy
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hy
      exact ⟨_, hh v hv⟩
    have hsmall := small_singletons (good_image g.continuous _ hg) hsing hn
    rw [Finset.card_image_of_injective _ g.injective] at hsmall
    exact hc.not_ge hsmall
  apply determined
  intro x hx
  have he := hh x (hs hx)
  rw [paint_self b (hsub (Finset.mem_image_of_mem _ (hs hx)))] at he
  exact Finset.singleton_inj.mp he

/-- A single marker gives a finite family of point conditions isolating
each homeomorphism in the compact-open topology. -/
theorem discrete_homeomorphisms :
    @DiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X) := by
  classical
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine discreteTopology_iff_isOpen_singleton.mpr fun f ↦ ?_
  obtain ⟨v, hv⟩ := anchors.finite_toSet.exists_notMem
  let x : Label := ⟨v, hv⟩
  let s := marker x
  have hs : anchors ⊆ s := fun _ h ↦ Finset.mem_union_left _ (Finset.mem_insert_of_mem h)
  have hc : 7 < s.card := by
    have := rank_ge x
    rw [show s = marker x from rfl, card_marker]
    omega
  obtain ⟨b, hb⟩ := bad_extension (s.image f)
  let U (y : X) := tube (f y) {(b, unit)}
  have he (y : X) : Continuous (fun g : X ≃ₜ X ↦ g y) :=
    (continuous_eval_const y (F := C(X, X))).comp
      (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  have eq : ({f} : Set (X ≃ₜ X)) = ⋂ y ∈ s, {g | g y ∈ U y} := by
    ext g
    simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
    constructor
    · rintro rfl y _
      exact tube_self _ _
    · exact determined_by_tubes f g s hs hc (good_marker x) b hb
  rw [eq]
  exact isOpen_biInter_finset fun y _ ↦ (open_tube _ _).preimage (he y)

/-- The compact-open topology makes the homeomorphism group topological. -/
theorem compact_open_group : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have : DiscreteTopology (X ≃ₜ X) := discrete_homeomorphisms
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end TopologyByExample.PairAction
