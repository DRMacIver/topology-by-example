/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Order.Zorn

/-!
# Compact spaces with a point-finite separating family of clopen sets

A compact space is scattered if its points are separated by a family of clopen
sets such that each point lies in only finitely many members. Given a nonempty
set `s`, Zorn's lemma and compactness give a maximal subfamily whose
intersection meets the closure of `s`. It is finite, so its intersection is
open, and by maximality this intersection contains exactly one point of the
closure. That point belongs to `s` and is isolated in it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample

universe u v

/-- A compact space is scattered if a point-finite family of clopen sets separates points. -/
public theorem scatteredSpace_of_pointFinite_clopens {X : Type u} [TopologicalSpace X]
    [CompactSpace X] {ι : Type v} (U : ι → Set X) (ho : ∀ i, IsClopen (U i))
    (hf : ∀ x, {i | x ∈ U i}.Finite)
    (hs : ∀ x y, (∀ i, x ∈ U i ↔ y ∈ U i) → x = y) : ScatteredSpace X := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro s hne
  let F (t : Set ι) := closure s ∩ ⋂ i ∈ t, U i
  have hF (t) : IsClosed (F t) :=
    isClosed_closure.inter (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ (ho i).isClosed)
  have ha : Antitone F := fun _ _ h _ hx ↦
    ⟨hx.1, mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp hx.2 i (h hi)⟩
  let T := {t : Set ι | (F t).Nonempty}
  have h0 : ∅ ∈ T := by
    obtain ⟨x, hx⟩ := hne
    exact ⟨x, subset_closure hx, by simp⟩
  obtain ⟨t, -, ⟨x, hx, hxt⟩, hmax⟩ := zorn_subset_nonempty T (fun c hc hchain hn ↦ by
    have : Nonempty c := hn.to_subtype
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun b : c ↦ F b) (fun a b ↦ by
        obtain ⟨d, hd, had, hbd⟩ := hchain.directedOn a a.prop b b.prop
        exact ⟨⟨d, hd⟩, ha had, ha hbd⟩)
      (fun b ↦ hc b.prop) (fun b ↦ (hF b).isCompact) fun b ↦ hF b
    obtain ⟨a, hac⟩ := hn
    refine ⟨⋃₀ c, ⟨x, (mem_iInter.mp hx ⟨a, hac⟩).1, mem_iInter₂.mpr ?_⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
    rintro i ⟨b, hb, hi⟩
    exact mem_iInter₂.mp (mem_iInter.mp hx ⟨b, hb⟩).2 i hi) ∅ h0
  have ht : t.Finite := (hf x).subset fun i hi ↦ mem_iInter₂.mp hxt i hi
  have hopen : IsOpen (⋂ i ∈ t, U i) := ht.isOpen_biInter fun i _ ↦ (ho i).isOpen
  have eq : ∀ y ∈ (⋂ i ∈ t, U i) ∩ s, y = x := by
    rintro y ⟨hyt, hy⟩
    have supp (z : X) (hz : z ∈ closure s) (hzt : z ∈ ⋂ i ∈ t, U i) :
        {i | z ∈ U i} = t := by
      have hsub : t ⊆ {i | z ∈ U i} := fun i hi ↦ mem_iInter₂.mp hzt i hi
      exact Subset.antisymm (hmax ⟨z, hz, mem_iInter₂.mpr fun _ hi ↦ hi⟩ hsub) hsub
    exact hs y x fun i ↦ Set.ext_iff.mp
      ((supp y (subset_closure hy) hyt).trans (supp x hx hxt).symm) i
  obtain ⟨y, hy⟩ := mem_closure_iff.mp hx _ hopen hxt
  exact ⟨x, eq y hy ▸ hy.2, _, hopen.mem_nhds hxt, fun z hz ↦ eq z hz⟩

end TopologyByExample
