/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.RegularDiagonal

/-!
# Monotonically normal products and countable sets

Suppose a countable subset of the second factor has an external limit
point. Horizontal sections of the monotone normality operator at these
countably many levels separate the first factor from its off-diagonal
pairs. In the separable case they give a countable network.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem witness (h : ¬CountableSetsClosed Y) :
    ∃ E : Set Y, E.Countable ∧ ∃ y ∈ closure E, y ∉ E := by
  by_contra! hn
  exact h ⟨fun E he ↦ isClosed_of_closure_subset (fun y hy ↦ hn E he y hy)⟩

/-- The sets W(e,x) are horizontal sections at level e, centred at x.
Near any point, all sufficiently close levels admit the same bound
on the centres of sets that can meet the chosen neighbourhood. -/
private theorem sections [h : MonotonicallyNormalSpace (X × Y)] (y : Y) :
    ∃ W : Y → X → Set X, (∀ e, e ≠ y → ∀ x, IsOpen (W e x) ∧ x ∈ W e x) ∧
      ∀ x U, IsOpen U → x ∈ U → ∃ P ∈ 𝓝 x, ∃ T ∈ 𝓝 y,
        ∀ e ∈ T, e ≠ y → ∀ a : X, (P ∩ W e a).Nonempty → a ∈ U := by
  obtain ⟨m, ho, hm⟩ := h.operator
  let V : Set (X × Y) := Prod.snd ⁻¹' ({y}ᶜ : Set Y)
  let W (e : Y) (x : X) := (fun z ↦ (z, e)) ⁻¹' m (x, e) V
  have hv (x : X) : IsOpen V := by
    have : T1Space Y := (isEmbedding_prodMkRight x).t1Space
    exact isClosed_singleton.isOpen_compl.preimage continuous_snd
  refine ⟨W, fun e he x ↦ ?_, fun x U hU hx ↦ ?_⟩
  · obtain ⟨hu, hp⟩ := ho (x, e) V (hv x) he
    exact ⟨hu.preimage (continuous_id.prodMk continuous_const), hp⟩
  · have hu : IsOpen ((Prod.fst : X × Y → X) ⁻¹' U) := hU.preimage continuous_fst
    obtain ⟨hu', hx'⟩ := ho (x, y) _ hu hx
    obtain ⟨P, T, hp, ht, hxP, hyT, hs⟩ := isOpen_prod_iff.mp hu' x y hx'
    refine ⟨P, hp.mem_nhds hxP, T, ht.mem_nhds hyT, ?_⟩
    rintro e het he a ⟨z, hz, hze⟩
    exact (hm (x, y) _ hu hx (a, e) V (hv a) he ⟨(z, e), hs ⟨hz, het⟩, hze⟩).resolve_left
      (fun hn ↦ hn rfl)

/-- A countable dense set probes the horizontal sections. -/
theorem network [SeparableSpace X] [MonotonicallyNormalSpace (X × Y)]
    (h : ¬CountableSetsClosed Y) : CountableNetwork X := by
  obtain ⟨E, he, y, hy, hy'⟩ := witness h
  obtain ⟨W, hw, hs⟩ := sections (X := X) y
  obtain ⟨D, hd, hd'⟩ := exists_countable_dense X
  let N (p : Y × X) := {a | p.2 ∈ W p.1 a}
  refine ⟨N '' (E ×ˢ D), (he.prod hd).image _, fun x U hu hx ↦ ?_⟩
  obtain ⟨P, hp, T, ht, hr⟩ := hs x U hu hx
  obtain ⟨e, het, heE⟩ := mem_closure_iff_nhds.mp hy T ht
  have he' : e ≠ y := fun heq ↦ hy' (heq ▸ heE)
  obtain ⟨hw', hx'⟩ := hw e he' x
  obtain ⟨d, ⟨hdP, hdW⟩, hdD⟩ :=
    mem_closure_iff_nhds.mp (hd' x) _ (inter_mem hp (hw'.mem_nhds hx'))
  exact ⟨_, ⟨(e, d), ⟨heE, hdD⟩, rfl⟩, hdW, fun a ha ↦ hr e het he' a ⟨d, hdP, ha⟩⟩

private theorem hausdorff [h : MonotonicallyNormalSpace X] : T2Space X := by
  obtain ⟨m, ho, hm⟩ := h.operator
  constructor
  intro x z hxz
  obtain ⟨hx, hx'⟩ := ho x _ (isClosed_singleton (x := z)).isOpen_compl hxz
  obtain ⟨hz, hz'⟩ := ho z _ (isClosed_singleton (x := x)).isOpen_compl hxz.symm
  refine ⟨_, _, hx, hz, hx', hz', disjoint_left.mpr ?_⟩
  intro t htx htz
  rcases hm _ _ isClosed_singleton.isOpen_compl hxz _ _
    isClosed_singleton.isOpen_compl hxz.symm ⟨t, htx, htz⟩ with hn | hn <;> exact hn rfl

/-- Without separability, the same sections separate off-diagonal pairs
from the closures of countably many open neighbourhoods of the diagonal. -/
theorem regularDiagonal [MonotonicallyNormalSpace (X × Y)]
    (h : ¬CountableSetsClosed Y) : RegularGDeltaDiagonal X := by
  obtain ⟨E, he, y, hy, hy'⟩ := witness h
  obtain ⟨W, hw, hs⟩ := sections (X := X) y
  have : MonotonicallyNormalSpace X := monotoneNormal_of_embedding (isEmbedding_prodMkLeft y)
  have : T2Space X := hausdorff
  let G (e : Y) := ⋃ a : X, W e a ×ˢ W e a
  have hg (e) (he : e ∈ E) : IsOpen (G e) ∧ diagonal X ⊆ G e := by
    have hw' := hw e (fun heq ↦ hy' (heq ▸ he))
    refine ⟨isOpen_iUnion fun a ↦ (hw' a).1.prod (hw' a).1, ?_⟩
    rintro ⟨x, z⟩ (hx : x = z)
    subst z
    exact mem_iUnion.mpr ⟨x, (hw' x).2, (hw' x).2⟩
  refine ⟨G '' E, he.image _, by rintro _ ⟨e, he, rfl⟩; exact hg e he, Subset.antisymm ?_ ?_⟩
  · rintro ⟨x, z⟩ hxz
    change x = z
    by_contra hn
    obtain ⟨U, V, hu, hv, hx, hz, hd⟩ := t2_separation hn
    obtain ⟨P, hp, T, ht, hP⟩ := hs x U hu hx
    obtain ⟨Q, hq, R, hr, hQ⟩ := hs z V hv hz
    obtain ⟨e, ⟨het, her⟩, heE⟩ := mem_closure_iff_nhds.mp hy _ (inter_mem ht hr)
    have he' : e ≠ y := fun heq ↦ hy' (heq ▸ heE)
    have hn' := mem_iInter₂.mp hxz (G e) (mem_image_of_mem G heE)
    obtain ⟨⟨p, q⟩, ⟨hp', hq'⟩, hG⟩ := mem_closure_iff_nhds.mp hn' _ (prod_mem_nhds hp hq)
    obtain ⟨a, hpa, hqa⟩ := mem_iUnion.mp hG
    exact disjoint_left.mp hd (hP e het he' a ⟨p, hp', hpa⟩)
      (hQ e her he' a ⟨q, hq', hqa⟩)
  · intro p hp
    refine mem_iInter₂.mpr ?_
    rintro _ ⟨e, he, rfl⟩
    exact subset_closure ((hg e he).2 hp)

end TopologyByExample.OstaszewskiFan
