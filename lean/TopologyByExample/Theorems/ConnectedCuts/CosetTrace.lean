/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.PacketTails

/-!
# Eliminating a finite exceptional set of cosets

A second infinite subspace separates the exceptional points. For each
exceptional point sum finitely many translated tests. Combining the terms
in the other order gives a sum of coset parities, only one of which can
be nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

/-- Interchange the finite sample and an infinite subspace. Only finitely
many vectors of the latter contribute because the packet is finite. -/
theorem sum_shifted_tests (T : Window) (R : Flat) (b : V) (f : Packet) :
    ∃ s : Finset V, 0 ∈ s ∧ (∀ r ∈ s, r ∈ R) ∧
      (∑ t ∈ T.property.toFinset, pairing (shift (b + t) (fullCode R)) f) =
        ∑ r ∈ s, T.norm f (b + r) := by
  classical
  let A := T.property.toFinset.biUnion fun t ↦ f.support.image (· + (b + t))
  let s := insert (0 : V) (A.filter (· ∈ R))
  have hr : ∀ r ∈ s, r ∈ R := by
    intro r h
    rcases Finset.mem_insert.mp h with rfl | h
    · exact R.zero_mem
    · exact (Finset.mem_filter.mp h).2
  refine ⟨s, Finset.mem_insert_self _ _, hr, ?_⟩
  simp only [Window.norm_apply]
  rw [Finset.sum_comm (s := s)]
  refine Finset.sum_congr rfl fun t ht ↦ ?_
  rw [pairing_shift R _ f s hr ?_]
  · exact Finset.sum_congr rfl fun r _ ↦ congrArg f (add_right_comm b t r)
  · intro x hx h
    exact Finset.mem_insert_of_mem (Finset.mem_filter.mpr
      ⟨Finset.mem_biUnion.mpr ⟨t, ht, Finset.mem_image_of_mem _ hx⟩, h⟩)

theorem infinite_separating {W : Flat} (hw : (W : Set V).Infinite) {S : Set V}
    (hs : S.Finite) : ∃ R : Flat, R ≤ W ∧ (R : Set V).Infinite ∧
      ∀ x ∈ S, ∀ r ∈ R, r ≠ 0 → x + r ∉ S := by
  obtain ⟨R, hr, hd, hi⟩ :=
    infinite_avoiding hw (show ((S + S) \ {0}).Finite from (hs.add hs).sdiff)
      (fun h ↦ h.2 rfl)
  refine ⟨R, hr, hi, fun x hx r hm hn he ↦ disjoint_left.mp hd hm ⟨?_, hn⟩⟩
  exact ⟨x, hx, x + r, he, by
    change x + (x + r) = r
    rw [← add_assoc, ZModModule.add_self, zero_add]⟩

theorem trace_at_exception {W R : Flat} (hr : R ≤ W) {S : Set V} {x : V}
    (hx : x ∈ W) (hs : ∀ r ∈ R, r ≠ 0 → x + r ∉ S)
    {T : Window} {a : V} {f : Packet}
    (hf : ∀ y ∈ W, y ∉ S → T.norm f (a + y) = 0)
    (hp : ∀ t ∈ T.property.toFinset, pairing (shift (a + x + t) (fullCode R)) f = 0) :
    T.norm f (a + x) = 0 := by
  obtain ⟨s, hz, hm, he⟩ := sum_shifted_tests T R (a + x) f
  rw [Finset.sum_eq_zero hp, Finset.sum_eq_single_of_mem 0 hz, add_zero] at he
  · exact he.symm
  · intro r h hn
    rw [add_assoc]
    exact hf _ (W.add_mem hx (hr (hm r h))) (hs r (hm r h) hn)

end TopologyByExample.ConnectedCuts.Boolean
