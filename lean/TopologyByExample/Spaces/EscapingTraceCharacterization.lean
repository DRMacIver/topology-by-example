/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceDevelopment
public import TopologyByExample.Spaces.EscapingTraceCenters

/-!
# A complete development is necessary and sufficient

Closure refinements of avoiding covers and of a development give
a complete development. Centredness gives a common closure point,
and the shrinking stars force it into each closed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology

variable {X : Type} [TopologicalSpace X] [RegularSpace X] (M : Data X)

theorem complete_of_avoidance [Develop.Developable X] (h : M.Avoidance) :
    ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G := by
  obtain ⟨V, hv, hs⟩ := Develop.Developable.out (X := X)
  obtain ⟨W, hw, ha⟩ := h
  choose i hi ht hc using M.refines hw hv
  let G (n : ℕ) := range (fun x ↦ (i n x).val)
  refine ⟨G, ?_, ?_, ?_⟩
  · intro n
    refine ⟨?_, eq_univ_of_forall fun x ↦ ⟨_, mem_range_self x, hi n x⟩⟩
    rintro _ ⟨x, rfl⟩
    exact M.core.basis.isOpen (i n x).property
  · intro x O ho hx
    obtain ⟨n, hn⟩ := hs x O (ho.mem_nhds hx)
    refine ⟨n, ?_⟩
    rintro y ⟨_, ⟨⟨z, rfl⟩, hxz⟩, hyz⟩
    have ht' : (i n z).val ⊆ V n z := subset_closure.trans (hc n z n le_rfl)
    exact hn z (ht' hxz) (ht' hyz)
  intro C hm hC hG
  have aux (n) : ∃ x, C n ⊆ (i n x).val := by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hG n
    exact ⟨x, hx⟩
  choose x hx using aux
  have he (k) : ∃ y : X, ∀ n ≤ k, y ∈ (i n (x n)).val := by
    obtain ⟨y, hy⟩ := (hC k).2
    exact ⟨y, fun n hn ↦ hx n (hm hn hy)⟩
  obtain ⟨z, hz⟩ := M.centered ha _ (fun n ↦ ⟨x n, ht n (x n)⟩) he
  refine ⟨z, mem_iInter.mpr fun k ↦ ?_⟩
  rw [← (hC k).1.closure_eq]
  refine mem_closure_iff.mpr fun U hu hu' ↦ ?_
  obtain ⟨m, hm'⟩ := hs z U (hu.mem_nhds hu')
  let n := max k m
  have hv' := hc n (x n) m (le_max_right _ _)
  obtain ⟨y, hy⟩ := (hC n).2
  exact ⟨y, hm' (x n) (hv' (hz n)) (hv' (subset_closure (hx n hy))),
    hm (le_max_left _ _) hy⟩

theorem complete_iff :
    Develop.Developable M.Space ↔ ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G := by
  constructor
  · intro hd
    obtain ⟨_, h⟩ := M.developable_iff.mp hd
    exact M.complete_of_avoidance h
  rintro ⟨G, hg⟩
  exact M.developable_iff.mpr ⟨hg.developable, M.avoids_of_complete hg⟩

end TopologyByExample.EscapingTraces.Data
