/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.GridFibres
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.SparseTwin047
import TopologyByExample.Theorems.DomainProducts
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Tactic.NormNum

/-!
# The grid order and countable dispersion

In the specialization order of the lower-set topology, the grid is
directed and has no upper bound. Countable deletion in the time and
grid base leaves a whole copy of the grid in some fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Topology.WithLowerSet

namespace TopologyByExample.CoreBase

/-- The grid is directed in the specialization order. -/
theorem Grid.directed : DirectedOn SpecLE (univ : Set Grid) := by
  intro x _ y _
  refine ⟨toLowerSet (ofLowerSet x ⊓ ofLowerSet y), mem_univ _, ?_, ?_⟩
  · exact specLE_iff_specializes.mpr (Grid.spec.mpr ⟨inf_le_left, inf_le_left⟩)
  · exact specLE_iff_specializes.mpr (Grid.spec.mpr ⟨inf_le_right, inf_le_right⟩)

/-- A directed subset with cofinal image in the grid cannot have an upper bound. -/
theorem Grid.not_dSpace_of_cofinal {X : Type} [TopologicalSpace X] {p : X → Grid}
    (hp : Continuous p) {D : Set X} (hd : DirectedOn SpecLE D)
    (hc : ∀ g : Grid, ∃ d ∈ D, SpecLE g (p d)) : ¬DSpace X := by
  intro h
  obtain ⟨x, hx, _⟩ := hc Grid.origin
  obtain ⟨s, hs, _⟩ := h.exists_lub_and_mem_closure _ ⟨x, hx⟩ hd
  obtain ⟨d, hm, he⟩ := hc (Grid.cap (p s) (p s))
  have ht := specLE_iff_specializes.mp (he.trans ((hs.1 d hm).map hp))
  exact Grid.cap_ne _ _ ((Grid.cap_spec _ _).antisymm ht).eq

/-- The directed grid has no upper bound in the specialization order. -/
theorem Grid.not_dSpace : ¬DSpace Grid :=
  Grid.not_dSpace_of_cofinal continuous_id Grid.directed fun g ↦ ⟨g, mem_univ _, specLE_refl g⟩

namespace Space

variable {F : Type} [TopologicalSpace F] {v : F × Grid} {P C Q : Bool}

/-- The section at zero is directed and projects onto the whole grid. -/
theorem not_dSpace : ¬DSpace (Space v P C Q) := by
  let i := gridSection v C Q (zero_allowed (P := P)) (by norm_num)
  exact Grid.not_dSpace_of_cofinal continuous_vertex.snd
    (directed_image_spec i.continuous Grid.directed)
    fun g ↦ ⟨i g, mem_image_of_mem i (mem_univ g), specLE_refl g⟩

/-- Well-filteredness passes to the grid retract, which is T₀ even when
the ambient space is not. There it would give monotone convergence. -/
theorem not_wellFiltered_of_retract {X : Type} [TopologicalSpace X]
    {s : Space v P C Q → X} {r : X → Space v P C Q} (hs : Continuous s)
    (hr : Continuous r) (hl : LeftInverse r s) : ¬WellFilteredSpace X := by
  intro _
  let i := gridSection v C Q (zero_allowed (P := P)) (by norm_num)
  have : WellFilteredSpace Grid := wellFilteredSpace_of_retract (s ∘ i)
    (fun x ↦ (r x).vertex.2) (hs.comp i.continuous) (continuous_vertex.snd.comp hr)
    fun g ↦ congrArg (fun b : Space v P C Q ↦ b.vertex.2) (hl (i g))
  exact Grid.not_dSpace dSpace_of_wellFilteredSpace

/-- An interval of disjoint nontrivial connected grid sections rules out
a countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet (Space v P C Q) := by
  intro h
  obtain ⟨D, hD, hd⟩ := h.exists_set
  obtain ⟨t, ht, he⟩ := ((hD.image time).dense_compl ℝ).inter_open_nonempty
    (Ioo 0 1) isOpen_Ioo (nonempty_Ioo.mpr zero_lt_one)
  have ha : Allowed P t := ⟨ht.1.le, fun _ ↦ ht.2.le.trans (by norm_num)⟩
  have h₃ : t ≤ 3 := ht.2.le.trans (by norm_num)
  let i := gridSection v C Q ha h₃
  have hi : Injective i := (gridSection_leftInverse ha h₃).injective
  have hs : range i ⊆ Dᶜ := by
    rintro _ ⟨g, rfl⟩ hg
    exact he ⟨i g, hg, rfl⟩
  have hsub := hd _ hs (isPreconnected_range i.continuous)
  exact Grid.cap_ne Grid.origin Grid.origin
    (hi (hsub (mem_range_self (Grid.cap Grid.origin Grid.origin)) (mem_range_self Grid.origin)))

end Space

end TopologyByExample.CoreBase
