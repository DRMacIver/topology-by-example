/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapeBasic
public import TopologyByExample.Theorems.EscapeRefine
import Mathlib.Tactic.TypeStar

/-!
# Refining covers one layer at a time

Outside the open sets covering the next layer, compactness gives a
uniform bound on the part of the target needed for the present layer.
Each step adds at most one more family of order at most the covering
dimension plus one, with the order bound valid throughout the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.Escape

variable {X M : Type*} [TopologicalSpace X] [TopologicalSpace M]

private theorem compact_bad {f : M → X} {D : ℕ → Set X} {H : Set M} (hk : IsCompact H) :
    IsCompact (bad f D H) := by
  have he : bad f D H = H ∩ closure (bad f D H) := by
    refine Subset.antisymm (fun _ h ↦ ⟨h.1, subset_closure h⟩) ?_
    rintro t ⟨ht, hc⟩
    refine ⟨ht, fun O ho hO n ↦ ?_⟩
    obtain ⟨s, hs, h⟩ := mem_closure_iff.mp hc O ho hO
    exact h.2 O ho hs n
  rw [he]
  exact hk.inter_right isClosed_closure

private theorem misses {f : M → X} {D : ℕ → Set X} (ha : Antitone D)
    {H L : Set M} (hk : IsCompact L) (hh : L ⊆ H) (hb : Disjoint L (bad f D H)) :
    ∃ n, Disjoint (closure (f '' L)) (D n) := by
  apply hk.induction_on (p := fun A ↦ ∃ n, Disjoint (closure (f '' A)) (D n))
  · use 0
    simp
  · rintro A B h ⟨n, hn⟩
    exact ⟨n, hn.mono_left (closure_mono (image_mono h))⟩
  · rintro A B ⟨m, hm⟩ ⟨n, hn⟩
    refine ⟨max m n, ?_⟩
    rw [image_union, closure_union, disjoint_union_left]
    exact ⟨hm.mono_right (ha (le_max_left _ _)), hn.mono_right (ha (le_max_right _ _))⟩
  · intro x hx
    by_contra h
    refine disjoint_left.mp hb hx ⟨hh hx, fun O ho hO n ↦ ?_⟩
    by_contra hn
    have hd := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp hn)
    exact h ⟨L ∩ O, inter_mem_nhdsWithin _ (ho.mem_nhds hO), n,
      hd.mono_left (closure_mono (image_mono (inter_subset_inter hh Subset.rfl)))⟩

private theorem open_enlargement {W : X → Set X} {K : Set X} {k : ℕ}
    (h : Refines W K k) : ∃ U : Set X, IsOpen U ∧ K ⊆ U ∧ Refines W U k := by
  obtain ⟨m, T, r, ho, hs, hc, hb⟩ := h
  exact ⟨⋃ i, T i, isOpen_iUnion ho, fun x hx ↦ mem_iUnion.mpr (hc x hx),
    m, T, r, ho, hs, fun _ hx ↦ mem_iUnion.mp hx, hb⟩

/-- When the derivative becomes empty in `k` steps, the compact set's
image admits a finite open refinement of order at most `(d + 1) * k`. -/
public theorem layers {d : ℕ} (hd : CoveringDimLe X d) {f : M → X} (hf : Continuous f)
    (W : X → Set X) (ho : ∀ x, IsOpen (W x)) (D : ℕ → Set X) (ha : Antitone D)
    (hc : ∀ n, ∃ s : Finset X, closure (range f) \ D n ⊆ ⋃ x ∈ s, W x)
    (k : ℕ) {H : Set M} (hk : IsCompact H) (he : (bad f D)^[k] H = ∅) :
    Refines W (f '' H) ((d + 1) * k) := by
  induction k generalizing H with
  | zero =>
    change H = ∅ at he
    rw [he, image_empty]
    exact Refines.empty _ _
  | succ k ih =>
    rw [Function.iterate_succ_apply] at he
    obtain ⟨U, hu, hcov, hU⟩ := open_enlargement (ih (compact_bad hk) he)
    let L := H \ f ⁻¹' U
    have hl : IsCompact L := hk.diff (hu.preimage hf)
    have hb : Disjoint L (bad f D H) :=
      disjoint_left.mpr fun t ht h ↦ ht.2 (hcov (mem_image_of_mem f h))
    obtain ⟨n, hn⟩ := misses ha hl sdiff_subset hb
    obtain ⟨s, hs⟩ := hc n
    have hsub : closure (f '' L) ⊆ closure (range f) \ D n :=
      fun _ hx ↦ ⟨closure_mono (image_subset_range f L) hx, disjoint_left.mp hn hx⟩
    rw [Nat.mul_succ]
    refine hU.concat (Refines.of_closed hd ho isClosed_closure s (hsub.trans hs)) ?_
    rintro _ ⟨t, ht, rfl⟩
    by_cases h : f t ∈ U
    · exact .inl h
    · exact .inr (subset_closure ⟨t, ⟨ht, h⟩, rfl⟩)

end TopologyByExample.Escape
