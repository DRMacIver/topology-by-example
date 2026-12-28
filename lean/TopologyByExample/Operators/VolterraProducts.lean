/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalVolterra
import Mathlib.Tactic.TypeStar

/-!
# Almost P-spaces and the Volterra properties under sums and products

Weak Volterra requires only one good summand. For products, sections at
isolated points suffice to transport the Volterra properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem dense_sum {A : Set (X ⊕ Y)} (hl : Dense (Sum.inl ⁻¹' A))
    (hr : Dense (Sum.inr ⁻¹' A)) : Dense A := by
  rintro (x | y)
  · exact (continuous_inl.closure_preimage_subset A) (hl x)
  · exact (continuous_inr.closure_preimage_subset A) (hr y)

/-- A sum is almost P precisely when both summands are. -/
theorem AlmostPSpace.sum_iff :
    AlmostPSpace (X ⊕ Y) ↔ AlmostPSpace X ∧ AlmostPSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_isOpenEmbedding .inl, h.of_isOpenEmbedding .inr⟩, ?_⟩
  rintro ⟨hl, hr⟩ A ha ⟨x | y, hx⟩
  · exact hl.interior_of_mem_image continuous_inl isOpenMap_inl ha hx
  · exact hr.interior_of_mem_image continuous_inr isOpenMap_inr ha hx

/-- A sum is Volterra precisely when both summands are. -/
theorem VolterraSpace.sum_iff :
    VolterraSpace (X ⊕ Y) ↔ VolterraSpace X ∧ VolterraSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_isOpenEmbedding .inl, h.of_isOpenEmbedding .inr⟩, ?_⟩
  rintro ⟨hl, hr⟩ A B da ga db gb
  exact dense_sum (hl _ _ (da.preimage isOpenMap_inl) (ga.preimage continuous_inl)
    (db.preimage isOpenMap_inl) (gb.preimage continuous_inl))
    (hr _ _ (da.preimage isOpenMap_inr) (ga.preimage continuous_inr)
      (db.preimage isOpenMap_inr) (gb.preimage continuous_inr))

namespace WeaklyVolterraSpace

private theorem sum_pair {A : Set X} {B : Set Y} (da : Dense A) (ga : IsGδ A)
    (db : Dense B) (gb : IsGδ B) :
    Dense (Sum.inl '' A ∪ Sum.inr '' B) ∧ IsGδ (Sum.inl '' A ∪ Sum.inr '' B) :=
  ⟨dense_sum (da.mono fun _ hx ↦ .inl (mem_image_of_mem _ hx))
    (db.mono fun _ hy ↦ .inr (mem_image_of_mem _ hy)),
    (VolterraSpace.image_isGδ .inl ga).union (VolterraSpace.image_isGδ .inr gb)⟩

/-- A sum is weakly Volterra precisely when at least one summand is. -/
theorem sum_iff : WeaklyVolterraSpace (X ⊕ Y) ↔ WeaklyVolterraSpace X ∨ WeaklyVolterraSpace Y := by
  refine ⟨fun h ↦ ?_, Or.rec (map continuous_inl isOpenMap_inl)
    (map continuous_inr isOpenMap_inr)⟩
  by_contra! hf
  unfold WeaklyVolterraSpace at hf
  push Not at hf
  obtain ⟨⟨A, B, da, ga, db, gb, hab⟩, ⟨C, D, dc, gc, dd, gd, hcd⟩⟩ := hf
  obtain ⟨du, gu⟩ := sum_pair da ga dc gc
  obtain ⟨dv, gv⟩ := sum_pair db gb dd gd
  obtain ⟨x | y, hx⟩ := h _ _ du gu dv gv
  · exact Set.not_nonempty_iff_eq_empty.mpr hab ⟨x, by simpa using hx⟩
  · exact Set.not_nonempty_iff_eq_empty.mpr hcd ⟨y, by simpa using hx⟩

/-- A weakly Volterra product has weakly Volterra factors. -/
theorem of_prod : WeaklyVolterraSpace (X × Y) → WeaklyVolterraSpace X :=
  map continuous_fst isOpenMap_fst

end WeaklyVolterraSpace

/-- Rectangular neighbourhoods make the almost P property productive in finite products. -/
theorem AlmostPSpace.prod (h : AlmostPSpace X) (k : AlmostPSpace Y) :
    AlmostPSpace (X × Y) := by
  rintro A ha ⟨⟨x, y⟩, hxy⟩
  obtain ⟨W, hw, rfl⟩ := ha.eq_iInter_nat
  choose U V hu hv hx hy hs using fun n ↦ isOpen_prod_iff.mp (hw n) x y (mem_iInter.mp hxy n)
  obtain ⟨a, ha⟩ := h _ (IsGδ.iInter_of_isOpen hu) ⟨x, mem_iInter.mpr hx⟩
  obtain ⟨b, hb⟩ := k _ (IsGδ.iInter_of_isOpen hv) ⟨y, mem_iInter.mpr hy⟩
  refine ⟨(a, b), mem_interior.mpr ⟨_ ×ˢ _, ?_, isOpen_interior.prod isOpen_interior, ha, hb⟩⟩
  rintro ⟨u, v⟩ ⟨hu', hv'⟩
  exact mem_iInter.mpr fun n ↦ hs n
    ⟨mem_iInter.mp (interior_subset hu') n, mem_iInter.mp (interior_subset hv') n⟩

/-- For nonempty factors, the almost P condition on a product holds iff both factors have it. -/
theorem AlmostPSpace.prod_iff [Nonempty X] [Nonempty Y] :
    AlmostPSpace (X × Y) ↔ AlmostPSpace X ∧ AlmostPSpace Y :=
  ⟨fun h ↦ ⟨h.map continuous_fst isOpenMap_fst Prod.fst_surjective,
    h.map continuous_snd isOpenMap_snd Prod.snd_surjective⟩, fun ⟨h, k⟩ ↦ h.prod k⟩

/-- Volterra descends to a factor when the other factor is nonempty. -/
theorem VolterraSpace.of_prod [Nonempty Y] : VolterraSpace (X × Y) → VolterraSpace X :=
  map continuous_fst isOpenMap_fst Prod.fst_surjective.denseRange

private theorem open_section {y : Y} (hy : IsOpen ({y} : Set Y)) :
    IsOpenMap (fun x : X ↦ (x, y)) := by
  intro A ha
  rw [← prod_singleton]
  exact ha.prod hy

/-- A weakly Volterra space times a space with an isolated point is weakly Volterra. -/
theorem WeaklyVolterraSpace.prod : WeaklyVolterraSpace X → HasIsolatedPoint Y →
    WeaklyVolterraSpace (X × Y) := by
  rintro h ⟨y, hy⟩
  exact h.map (continuous_id.prodMk continuous_const) (open_section hy)

/-- A Volterra space times a space with dense isolated points is Volterra. -/
theorem VolterraSpace.prod (h : VolterraSpace X) (k : DenseIsolatedPoints Y) :
    VolterraSpace (X × Y) := by
  intro A B da ga db gb
  refine dense_iff_inter_open.mpr fun W hw hn ↦ ?_
  obtain ⟨⟨x, y⟩, hxy⟩ := hn
  obtain ⟨U, V, hu, hv, hx, hy, hs⟩ := isOpen_prod_iff.mp hw x y hxy
  obtain ⟨v, hv', hi⟩ := dense_iff_inter_open.mp k V hv ⟨y, hy⟩
  have hc : Continuous (fun a : X ↦ (a, v)) := continuous_id.prodMk continuous_const
  have hd := h _ _ (da.preimage (open_section hi)) (ga.preimage hc)
    (db.preimage (open_section hi)) (gb.preimage hc)
  obtain ⟨u, hu', ha, hb⟩ := dense_iff_inter_open.mp hd U hu ⟨x, hx⟩
  exact ⟨(u, v), hs ⟨hu', hv'⟩, ha, hb⟩

end TopologyByExample
