/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Covering.Basic
public import Mathlib.Topology.UnitInterval

/-!
# Finite coverings from parametrized configurations

An unordered configuration over each point defines a covering if the points
can be continuously numbered after pulling back along a compact presentation
of the base. Openness descends along the quotient. Distinct entries in any
one configuration form a closed set of pairs, giving local injectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation


open Function

variable {X D T L : Type} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace T]

/-- The points of the varying configuration, tagged by their basepoints. -/
abbrev Sheets (s : X → Set T) := {p : X × T // p.2 ∈ s p.1}

/-- Forget the chosen point of the configuration. -/
def forget {s : X → Set T} (e : Sheets s) : X := e.val.1

/-- Numbering a finite configuration over a compact parametrization suffices
to prove that its projection is a covering. -/
theorem covering_of_numbering [T2Space X] [CompactSpace D] [T2Space T] [Finite L]
    (s : X → Set T) (p : D → X) (hp : Continuous p) (hs : Surjective p)
    (r : D → L → T) (hr : ∀ i, Continuous fun d ↦ r d i)
    (hi : ∀ d, Injective (r d)) (he : ∀ d, range (r d) = s (p d)) :
    IsCoveringMap (forget (s := s)) := by
  let e : L → D → Sheets s := fun i d ↦
    ⟨(p d, r d i), (he d) ▸ mem_range_self i⟩
  have hc (i : L) : Continuous (e i) := (hp.prodMk (hr i)).subtype_mk _
  have lift (d : D) (a : Sheets s) (ha : forget a = p d) : ∃ i, e i d = a := by
    have h : a.val.2 ∈ range (r d) := by rw [he, ← ha]; exact a.property
    obtain ⟨i, h⟩ := h
    exact ⟨i, Subtype.ext (Prod.ext ha.symm h)⟩
  have : CompactSpace (Sheets s) := by
    have hh : (⋃ i, range (e i)) = univ := by
      refine eq_univ_of_forall fun a ↦ ?_
      obtain ⟨d, hd⟩ := hs (forget a)
      obtain ⟨i, he'⟩ := lift d a hd.symm
      exact mem_iUnion.mpr ⟨i, d, he'⟩
    exact ⟨hh ▸ isCompact_iUnion (fun i ↦ isCompact_range (hc i))⟩
  have ho : IsOpenMap (forget (s := s)) := by
    intro U hU
    apply (hp.isClosedMap.isQuotientMap hp hs).isCoinducing.isOpen_preimage.mp
    have heq : p ⁻¹' (forget '' U) = ⋃ i, e i ⁻¹' U := by
      ext d
      constructor
      · rintro ⟨a, ha, he'⟩
        obtain ⟨i, rfl⟩ := lift d a he'
        exact mem_iUnion.mpr ⟨i, ha⟩
      · intro h
        obtain ⟨i, hi'⟩ := mem_iUnion.mp h
        exact ⟨e i d, hi', rfl⟩
    rw [heq]
    exact isOpen_iUnion fun i ↦ hU.preimage (hc i)
  let bad : Set (Sheets s × Sheets s) :=
    ⋃ i : {a : L × L // a.1 ≠ a.2}, range fun d ↦ (e i.val.1 d, e i.val.2 d)
  have hb : IsClosed bad := isClosed_iUnion_of_finite fun i ↦
    (isCompact_range ((hc i.val.1).prodMk (hc i.val.2))).isClosed
  rw [← isLocalHomeomorph_iff_isCoveringMap, isLocalHomeomorph_iff_isOpenEmbedding_restrict]
  intro a
  have ha : (a, a) ∉ bad := by
    intro h
    obtain ⟨i, d, hd⟩ := mem_iUnion.mp h
    have he' : e i.val.1 d = e i.val.2 d := (congrArg Prod.fst hd).trans
      (congrArg Prod.snd hd).symm
    exact i.property (hi d (congrArg (fun v : Sheets s ↦ v.val.2) he'))
  obtain ⟨U, hu, V, hv, huv⟩ := mem_nhds_prod_iff.mp (hb.isOpen_compl.mem_nhds ha)
  let W := interior (U ∩ V)
  have hw : IsOpen W := isOpen_interior
  refine ⟨W, hw.mem_nhds (mem_interior_iff_mem_nhds.mpr (inter_mem hu hv)),
    IsOpenEmbedding.of_continuous_injective_isOpenMap
      (continuous_subtypeVal.fst.comp continuous_subtypeVal) ?_ (ho.domRestrict hw)⟩
  intro b c h
  obtain ⟨d, hd⟩ := hs (forget b.val)
  obtain ⟨i, hi'⟩ := lift d b.val hd.symm
  obtain ⟨j, hj'⟩ := lift d c.val (h.symm.trans hd.symm)
  by_cases hij : i = j
  · subst j
    exact Subtype.ext (hi'.symm.trans hj')
  exact (huv (show (b.val, c.val) ∈ U ×ˢ V from
    ⟨(interior_subset b.property).1, (interior_subset c.property).2⟩)
      (mem_iUnion.mpr ⟨⟨(i, j), hij⟩, d, Prod.ext hi' hj'⟩)).elim

end TopologyByExample.Presentation
