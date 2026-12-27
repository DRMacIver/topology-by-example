/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerSpace
public import TopologyByExample.Spaces.CompactTraceInitial

/-!
# Recovering an increasing chain from compact open lifts

Every locally compact Hausdorff extension of the discrete integers
with ordinary remainder ω₁ has such lifts. Their differences realise
the traces on every interval of the associated chain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Filter Topology CompactTraces

variable {Y : Type} [TopologicalSpace Y] (P : Presentation OmegaOne Y)

/-- Compact open lifts of the initial segments. -/
structure Lifts where
  /-- The set over an initial segment. -/
  part : OmegaOne → Set Y
  /-- The lift is compact. -/
  compact : ∀ a, IsCompact (part a)
  /-- The lift is open. -/
  isOpen : ∀ a, IsOpen (part a)
  /-- Its ordinal trace is the prescribed initial segment. -/
  ord : ∀ a, P.old ⁻¹' part a = Iic a

namespace Lifts

variable {P} (L : Lifts P)

theorem mem_part (a b : OmegaOne) : P.old b ∈ L.part a ↔ b ≤ a := by
  change b ∈ P.old ⁻¹' L.part a ↔ _
  rw [L.ord, mem_Iic]

/-- The resulting chain on the integers. -/
def chain [T2Space Y] : Chain where
  part a := P.added ⁻¹' L.part a
  infinite a := by
    refine infinite_of_forall_exists_gt fun b ↦ ?_
    obtain ⟨n, hn, hm⟩ := P.late (L.isOpen a) ⟨a, (L.mem_part _ _).mpr le_rfl⟩ (b + 1)
    exact ⟨n, hm, hn⟩
  mono a b h := by
    rw [almostSubset_iff, ← preimage_sdiff]
    refine P.finite_added ((L.compact a).diff (L.isOpen b)) ?_
    exact fun x hx ↦ hx.2 ((L.mem_part b x).mpr (((L.mem_part a x).mp hx.1).trans h))
  strict a b h := by
    rw [← preimage_sdiff]
    refine infinite_of_forall_exists_gt fun k ↦ ?_
    obtain ⟨n, hn, hm⟩ := P.late ((L.isOpen b).sdiff (L.compact a).isClosed)
      ⟨b, (L.mem_part b b).mpr le_rfl, fun hh ↦ h.not_ge ((L.mem_part _ _).mp hh)⟩ (k + 1)
    exact ⟨n, hm, hn⟩

/-- The difference of two lifts, with the lower test omitted if vacuous. -/
def piece (p : OmegaOne × OmegaOne) : Set Y :=
  {y | y ∈ L.part p.1 ∧ (p.2 < p.1 → y ∉ L.part p.2)}

theorem compact_piece (p : OmegaOne × OmegaOne) : IsCompact (L.piece p) := by
  by_cases h : p.2 < p.1
  · simpa [piece, h, sdiff_eq, inter_def] using (L.compact p.1).diff (L.isOpen p.2)
  simpa [piece, h] using L.compact p.1

theorem open_piece [T2Space Y] (p : OmegaOne × OmegaOne) : IsOpen (L.piece p) := by
  by_cases h : p.2 < p.1
  · simpa [piece, h, sdiff_eq, inter_def] using (L.isOpen p.1).sdiff (L.compact p.2).isClosed
  simpa [piece, h] using L.isOpen p.1

theorem piece_old (p : OmegaOne × OmegaOne) (x : OmegaOne) :
    P.old x ∈ L.piece p ↔ x ∈ Chain.interval p := by
  simp only [piece, mem_ofPred_eq, mem_part, not_le, Chain.interval]

theorem piece_added [T2Space Y] (p : OmegaOne × OmegaOne) :
    P.added ⁻¹' L.piece p = L.chain.label p := rfl

end Lifts

end TopologyByExample.GammaTowers
