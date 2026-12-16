/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BernsteinGraph

/-!
# Category of the partial Bernstein graph

When the second factor is Baire, every dense Gδ in the product meets the
graph densely. If the product is also Baire then so is every intermediate
subspace containing the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.BernsteinGraph

variable {Y : Type} [TopologicalSpace Y] [BaireSpace Y]

/-- A dense Gδ in the product has dense horizontal sections at a dense set of heights. -/
theorem dense_sections {A : Set (ℝ × Y)} (hg : IsGδ A) (hd : Dense A) :
    Dense {y : Y | Dense {x : ℝ | (x, y) ∈ A}} := by
  obtain ⟨V, hv, rfl⟩ := hg.eq_iInter_nat
  let B := {U ∈ countableBasis ℝ | U.Nonempty}
  have : Countable B :=
    ((countable_countableBasis ℝ).mono (show B ⊆ _ from fun _ h ↦ h.1)).to_subtype
  let W (i : ℕ × B) := Prod.snd '' (V i.1 ∩ i.2.val ×ˢ univ)
  have ho (i : ℕ × B) : IsOpen (W i) :=
    isOpenMap_snd _ ((hv _).inter ((isOpen_of_mem_countableBasis i.2.property.1).prod isOpen_univ))
  have hw (i : ℕ × B) : Dense (W i) := by
    apply dense_iff_inter_open.mpr
    intro U hU hne
    obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, ha⟩ := hd.inter_open_nonempty _
      ((isOpen_of_mem_countableBasis i.2.property.1).prod hU) (i.2.property.2.prod hne)
    exact ⟨y, hy, (x, y), ⟨mem_iInter.mp ha _, hx, trivial⟩, rfl⟩
  refine (dense_iInter_of_isOpen ho hw).mono fun y hy ↦ ?_
  change Dense {x : ℝ | (x, y) ∈ ⋂ n, V n}
  have h (n : ℕ) : Dense {x : ℝ | (x, y) ∈ V n} := by
    apply (isBasis_countableBasis ℝ).dense_iff.mpr
    intro U hu hne
    obtain ⟨⟨x, y'⟩, ⟨hv', hx, _⟩, rfl⟩ := mem_iInter.mp hy (n, ⟨U, hu, hne⟩)
    exact ⟨x, hx, hv'⟩
  change Dense ((fun x ↦ (x, y)) ⁻¹' ⋂ n, V n)
  rw [preimage_iInter]
  exact dense_iInter_of_isOpen
    (fun n ↦ (hv n).preimage (continuous_id.prodMk continuous_const)) h

variable [Nonempty Y] [SecondCountableTopology Y] [T0Space Y]

/-- Every dense Gδ meets the partial graph densely. -/
theorem dense_inter {A : Set (ℝ × Y)} (hg : IsGδ A) (hd : Dense A) :
    Dense (A ∩ graph Y) := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨⟨x, y⟩, hxy⟩
  obtain ⟨V, W, hv, hw, hx, hy, hsub⟩ := isOpen_prod_iff.mp hu _ _ hxy
  obtain ⟨z, hz, hzd⟩ := (dense_sections hg hd).inter_open_nonempty W hw ⟨y, hy⟩
  have hzg : IsGδ {t : ℝ | (t, z) ∈ A} := hg.preimage (continuous_id.prodMk continuous_const)
  obtain ⟨t, ht, htz, ht'⟩ := (VanMill.dense_inter_of_meets_closed
    (meets z) hzg hzd).inter_open_nonempty V hv ⟨x, hx⟩
  exact ⟨(t, z), hsub ⟨ht, hz⟩, htz, ht'⟩

/-- Every nonmeagre Gδ in the product meets the graph. -/
theorem meets_nonmeagre {A : Set (ℝ × Y)} (hg : IsGδ A) (hn : ¬ IsMeagre A) :
    (A ∩ graph Y).Nonempty := by
  have hd : Dense (A ∪ (closure A)ᶜ) := by
    intro x
    by_cases hx : x ∈ closure A
    · exact closure_mono subset_union_left hx
    exact subset_closure (Or.inr hx)
  have hi : (interior (closure A)).Nonempty :=
    ne_empty_iff_nonempty.mp fun h ↦ hn (IsNowhereDense.isMeagre h)
  obtain ⟨x, hx, ha, h⟩ := (dense_inter
    (hg.union isClosed_closure.isOpen_compl.isGδ) hd).inter_open_nonempty _ isOpen_interior hi
  exact ⟨x, ha.resolve_right (fun hc ↦ hc (interior_subset hx)), h⟩

/-- Every subspace containing the graph is Baire. -/
theorem baire [BaireSpace (ℝ × Y)] {S : Set (ℝ × Y)} (h : graph Y ⊆ S) : BaireSpace S := by
  have hd : Dense S := by
    have hg : Dense (graph Y) := by simpa using dense_inter (Y := Y) isOpen_univ.isGδ dense_univ
    exact hg.mono h
  constructor
  intro U ho hu
  choose V hv hvd he using fun n ↦ exists_open_dense_of_open_dense_subtype hd (ho n) (hu n)
  have ha := dense_inter (IsGδ.iInter_of_isOpen hv) (dense_iInter_of_isOpen hv hvd)
  apply Subtype.dense_iff.mpr
  have him : Subtype.val '' (⋂ n, U n) = (⋂ n, V n) ∩ S := by
    simp_rw [← he, ← preimage_iInter, image_preimage_eq_inter_range, Subtype.range_val]
  rw [him]
  exact fun x _ ↦ closure_mono (inter_subset_inter_right _ h) (ha x)

end TopologyByExample.BernsteinGraph

