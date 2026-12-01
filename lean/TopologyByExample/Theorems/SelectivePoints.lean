/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectiveDiagonal
public import TopologyByExample.Theorems.SpecialPoints
public import TopologyByExample.Spaces.StoneCechRemainder

/-!
# Selectivity and P-points of the remainder

A selective free ultrafilter is a P-point of the Stone–Čech remainder, and hence
a weak P-point. These implications do not identify the three notions and do
not assert the existence of a selective ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.UltrafilterProperties
open StoneCechRemainder SpecialPoints

/-- A selective free ultrafilter is a topological P-point of the remainder. -/
theorem IsSelective.isPPoint {p : StoneCechRemainder} (hp : IsSelective p.val) : IsPPoint p := by
  classical
  refine ⟨fun S hS hSn ↦ ?_⟩
  cases S.eq_empty_or_nonempty with
  | inl h => simp [h]
  | inr h =>
    let : Countable S := hS.to_subtype
    let : Nonempty S := h.to_subtype
    let : Encodable S := Encodable.ofCountable S
    let e : ℕ → S := fun n ↦ (Encodable.decode (α := S) n).getD (Classical.arbitrary S)
    have he : Function.Surjective e := fun s ↦ ⟨Encodable.encode s, by simp [e]⟩
    have hb (s : S) : ∃ A : Set ℕ, A ∈ p.val ∧ basicSet A ⊆ s.val := by
      obtain ⟨_, ⟨A, rfl⟩, hpA, hAs⟩ :=
        isTopologicalBasis_basic.mem_nhds_iff.mp (hSn s.val s.property)
      exact ⟨A, hpA, hAs⟩
    choose A hA hAs using hb
    obtain ⟨H, hH, hHA⟩ := hp.pseudointersection (fun n ↦ A (e n)) (fun n ↦ hA (e n))
    apply mem_of_superset ((isClopen_basicSet H).isOpen.mem_nhds hH)
    intro q hq
    apply mem_sInter.mpr
    intro s hs
    obtain ⟨n, hn⟩ := he ⟨s, hs⟩
    exact hAs ⟨s, hs⟩ ((basic_subset_iff H (A ⟨s, hs⟩)).mpr
      (by simpa only [hn] using hHA n) hq)

/-- A selective free ultrafilter is also a weak P-point of the remainder. -/
theorem IsSelective.isWeakPPoint {p : StoneCechRemainder} (hp : IsSelective p.val) :
    IsWeakPPoint p := hp.isPPoint.isWeakPPoint

end TopologyByExample.UltrafilterProperties
