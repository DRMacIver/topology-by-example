/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.MarkedCoarseningTests
public import TopologyByExample.Theorems.MarkedCoarseningDimension
import TopologyByExample.Theorems.CountableDeletionTransfer
import TopologyByExample.Theorems.TinyBundle050
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Marking vertices of finite graphs

The geometric realisation of a finite multigraph has a compact metrizable
topology. Coarsening at vertices preserves compact tests. Without isolated
vertices it gives exact control of covering dimension and forces every
nonconstant continuous self-map to respect the marked vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.MarkedGraph

open CWComplexes FinGraph MarkedCoarsening

variable {G : FinGraph}

/-- Incidence at either endpoint, forgetting the chosen orientation. -/
def Incident (G : FinGraph) (e : G.E) (v : G.V) : Prop := G.src e = v ∨ G.tgt e = v

/-- Every vertex lies on a closed edge. -/
def NoIsolates (G : FinGraph) : Prop := ∀ v : G.V, ∃ e : G.E, Incident G e v

/-- The set of marks in the realisation. -/
def vertices (G : FinGraph) (M : Set G.V) : Set G.Space := Space.vtx '' M

/-- Coarsen at the specified vertices by requiring open sets through any
mark to have countable complement. -/
abbrev Realize (G : FinGraph) (M : Set G.V) := MarkedCoarsening (vertices G M)

/-- The full vertex marking. -/
abbrev Full (G : FinGraph) := Realize G univ

/-- The old graph is metrizable. -/
theorem metrizable (G : FinGraph) : MetrizableSpace G.Space :=
  have := G.cwComplexSpace
  cw_compact_metrizable

/-- Membership in the set of marks at a vertex. -/
@[simp] theorem mem_vertices {M : Set G.V} {v : G.V} :
    Space.vtx v ∈ vertices G M ↔ v ∈ M :=
  (show Injective (Space.vtx : G.V → G.Space) from fun _ _ h ↦ Space.vtx.inj h).mem_set_image

/-- All sets of marked vertices are closed in the original topology. -/
theorem closed_vertices (G : FinGraph) (M : Set G.V) : IsClosed (vertices G M) :=
  ((toFinite M).image Space.vtx).isClosed

/-- Turn an open-edge coordinate into a closed interval coordinate. -/
def coord (r : Ioo (0 : ℝ) 1) : I := ⟨r.val, r.property.1.le, r.property.2.le⟩

/-- Interior coordinates agree under the characteristic map. -/
theorem edge_coord (e : G.E) (r : Ioo (0 : ℝ) 1) :
    G.edge e (coord r) = Space.edgePt e r :=
  edge_of_mem_Ioo _ r.property.1 r.property.2

/-- The characteristic map is one-to-one at every interior coordinate. -/
theorem eq_coord_of_edge {e d : G.E} {t : I} {r : Ioo (0 : ℝ) 1}
    (h : G.edge e t = Space.edgePt d r) : e = d ∧ t = coord r := by
  rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
  · rw [edge_zero] at h
    cases h
  · rw [edge_one] at h
    cases h
  rw [edge_of_mem_Ioo _ h₀ h₁] at h
  exact ⟨(Space.edgePt.inj h).1, Subtype.ext
    (congrArg (fun x : Ioo (0 : ℝ) 1 ↦ x.val) (Space.edgePt.inj h).2)⟩

/-- A vertex belongs to a closed edge exactly when it is incident to it. -/
theorem mem_edge_iff {e : G.E} {v : G.V} :
    Space.vtx v ∈ range (G.edge e) ↔ Incident G e v := by
  constructor
  · rintro ⟨t, ht⟩
    rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
    · exact Or.inl (Space.vtx.inj ((edge_zero _).symm.trans ht))
    · exact Or.inr (Space.vtx.inj ((edge_one _).symm.trans ht))
    rw [edge_of_mem_Ioo e h₀ h₁] at ht
    cases ht
  rintro (rfl | rfl)
  · exact ⟨0, edge_zero _⟩
  exact ⟨1, edge_one _⟩

/-- A countable set meets the parameter interval in only countably many
parameters, even for a loop. -/
theorem countable_preimage_edge (e : G.E) {S : Set G.Space} (hs : S.Countable) :
    (G.edge e ⁻¹' S).Countable := by
  let L := (G.edge e ⁻¹' S) ∩ Ioo (0 : I) 1
  have hi : InjOn (G.edge e) L := by
    intro t ht u _ h
    rw [edge_of_mem_Ioo e (t := t) ht.2.1 ht.2.2] at h
    exact (eq_coord_of_edge h.symm).2.symm
  have hc := (show MapsTo (G.edge e) L S from fun _ ht ↦ ht.1).countable_of_injOn hi hs
  refine ((hc.insert 1).insert 0).mono fun t ht ↦ ?_
  rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  exact Or.inr (Or.inr ⟨ht, h₀, h₁⟩)

/-- No nonempty open set meeting a closed edge is countable. -/
theorem large_edge (e : G.E) {U : Set G.Space} (ho : IsOpen U) (hn : (G.edge e ⁻¹' U).Nonempty) :
    ¬ U.Countable := fun h ↦ CountableDeletionTransfer.notCountableOfPreconnected
  (zero_ne_one : (0 : I) ≠ 1) (ho.preimage (continuous_edge e)) hn (countable_preimage_edge e h)

/-- A graph with an edge is uncountable. -/
theorem uncountable (G : FinGraph) [Nonempty G.E] : Uncountable G.Space :=
  not_countable_univ_iff.mp (large_edge (Classical.arbitrary G.E) isOpen_univ ⟨0, trivial⟩)

/-- Without isolated vertices all nonempty open sets are uncountable. -/
theorem large (h : NoIsolates G) (U : Set G.Space) (ho : IsOpen U) (hn : U.Nonempty) :
    ¬ U.Countable := by
  obtain ⟨x, hx⟩ := hn
  cases x with
  | vtx v =>
    obtain ⟨e, he⟩ := h v
    obtain ⟨t, ht⟩ := mem_edge_iff.mpr he
    exact large_edge e ho ⟨t, show G.edge e t ∈ U from ht.symm ▸ hx⟩
  | edgePt e r => exact large_edge e ho ⟨coord r, by rw [mem_preimage, edge_coord]; exact hx⟩

/-- All markings agree on every compactly generated probe. -/
theorem probes (M : Set G.V) {D : Type*} [TopologicalSpace D] [CompactlyGeneratedSpace D]
    (f : D → G.Space) :
    Continuous (MarkedCoarsening.of (vertices G M) ∘ f) ↔ Continuous f :=
  have := metrizable G
  MarkedCoarsening.continuous_iff f

/-- The dimension is exactly the number of marks when some vertex is marked
and each vertex is incident to an edge. -/
theorem dimension (h : NoIsolates G) {M : Set G.V} (hm : M.Nonempty) (n : ℕ) :
    CoveringDimLe (Realize G M) n ↔ M.ncard ≤ n := by
  unfold Realize vertices
  rw [coveringDimLe_iff (hm.image Space.vtx) (large h),
    (show Injective (Space.vtx : G.V → G.Space) from fun _ _ h ↦ Space.vtx.inj h).encard_image,
    ← (toFinite M).cast_ncard_eq, Nat.cast_le]

/-- Any self-map of a marked graph without isolated vertices that moves every
point preserves the set of marks. -/
theorem maps_marks (h : NoIsolates G) {M : Set G.V} (f : Realize G M → Realize G M)
    (hf : Continuous f) (hn : ∀ x, f x ≠ x) :
    MapsTo (fun x ↦ (f (mk x)).val) (vertices G M) (vertices G M) := by
  have := metrizable G
  have := kcSpace_of_t2Space (X := G.Space)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := G.Space)
  intro a ha
  by_contra he
  have hmiss : (f (mk a)).val ∉ closure (vertices G M) := by
    rw [(closed_vertices G M).closure_eq]
    exact he
  have hc := constant_of_unmarked (A := vertices G M) (B := vertices G M)
    (fun _ ↦ isClosed_singleton.isGδ) (large h) (f := fun x ↦ (f (mk x)).val) hf ha hmiss
  exact hn (f (mk a)) (congrArg mk (hc (f (mk a)).val))

end TopologyByExample.MarkedGraph
