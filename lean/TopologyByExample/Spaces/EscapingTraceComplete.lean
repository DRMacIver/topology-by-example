/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Interval.Finset.Nat

/-!
# The ultrafilter test for complete developments

If an ultrafilter admits members whose closures refine every cover,
apply completeness to the closures of their finite intersections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Topology Filter

variable {X : Type} [TopologicalSpace X]

/-- An open development with the decreasing closed sets condition. -/
structure IsCompleteDevelopment (G : ℕ → Set (Set X)) : Prop where
  /-- Each family is an open cover. -/
  covers : ∀ n, (∀ U ∈ G n, IsOpen U) ∧ ⋃₀ G n = univ
  /-- The open stars form local bases. -/
  stars : ∀ (x : X) U, IsOpen U → x ∈ U → ∃ n, ⋃₀ {V ∈ G n | x ∈ V} ⊆ U
  /-- Nested nonempty closed sets refining the successive covers have common intersection. -/
  complete : ∀ C : ℕ → Set X, Antitone C → (∀ n, IsClosed (C n) ∧ (C n).Nonempty) →
    (∀ n, ∃ U ∈ G n, C n ⊆ U) → (⋂ n, C n).Nonempty

variable {G : ℕ → Set (Set X)}

theorem IsCompleteDevelopment.converges (h : IsCompleteDevelopment G) (p : Ultrafilter X)
    (hp : ∀ n, ∃ V ∈ p, ∃ U ∈ G n, closure V ⊆ U) :
    ∃ x : X, (p : Filter X) ≤ 𝓝 x := by
  choose V hv U hu hs using hp
  let W (n : ℕ) := ⋂ m ∈ Iic n, V m
  have hw (n) : W n ∈ (p : Filter X) :=
    (biInter_mem (finite_Iic n)).mpr fun m _ ↦ hv m
  have hm : Antitone W := by
    intro m n hmn x hx
    exact mem_iInter₂.mpr fun k hk ↦ mem_iInter₂.mp hx k (Iic_subset_Iic.mpr hmn hk)
  have ht (n) : closure (W n) ⊆ U n :=
    (closure_mono (show W n ⊆ V n from fun _ hy ↦ mem_iInter₂.mp hy n self_mem_Iic)).trans (hs n)
  obtain ⟨x, hx⟩ := h.complete (fun n ↦ closure (W n)) (fun _ _ hmn ↦ closure_mono (hm hmn))
    (fun n ↦ ⟨isClosed_closure, (Filter.nonempty_of_mem (hw n)).mono subset_closure⟩)
    (fun n ↦ ⟨U n, hu n, ht n⟩)
  refine ⟨x, ?_⟩
  intro A ha
  obtain ⟨O, ho, hO, hxO⟩ := mem_nhds_iff.mp ha
  obtain ⟨n, hn⟩ := h.stars x O hO hxO
  have hxU := ht n (mem_iInter.mp hx n)
  exact mem_of_superset (hw n) fun y hy ↦
    ho (hn ⟨U n, ⟨hu n, hxU⟩, ht n (subset_closure hy)⟩)

end TopologyByExample.EscapingTraces
