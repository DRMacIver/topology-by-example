/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.TwinEdges

/-!
# A parity test on one or two selected edges

If the family of thin null limits is trivial, a single selected edge is
enough. Otherwise take a pair of indistinguishable selected edges. The
parity on those coordinates annihilates every thin null limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

/-- An auxiliary parity test with support in one or two selected edges. -/
structure Probe (P : Set Full) (S : Set V) where
  /-- The test on individual coordinates. -/
  weight : Packet
  /-- At least one edge is detected. -/
  nonzero : weight ≠ 0
  /-- At most two edges are used. -/
  small : weight.support.card ≤ 2
  /-- No foreign edge is used. -/
  subset : support weight ⊆ S
  /-- The test has zero value on every thin null limit. -/
  vanish : ∀ A : Full, Thin P A → NullLimit A → pairing A weight = 0

variable {P : Set Full} {S : Set V}

theorem exists_probe (hs : ∀ u ∈ P, support u ⊆ S) (hne : S.Nonempty) :
    Nonempty (Probe P S) := by
  classical
  let H : Set Full := {A | Thin P A ∧ NullLimit A}
  by_cases h : ∃ A ∈ H, A ≠ 0
  · obtain ⟨A, ha, hn⟩ := h
    obtain ⟨x, hx, y, hy, hxy, he⟩ :=
      twin_edges (H := H) hs (fun _ h ↦ h.1) (fun _ h ↦ h.2) ha hn
    let w : Packet := Finsupp.single x 1 + Finsupp.single y 1
    have hsub : w.support ⊆ ({x, y} : Finset V) := by
      intro z hz
      by_contra hm
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hm
      exact Finsupp.mem_support_iff.mp hz (by simp [w, hm.1, hm.2])
    refine ⟨⟨w, ?_, (Finset.card_le_card hsub).trans Finset.card_le_two, ?_,
      fun B hB hB' ↦ ?_⟩⟩
    · intro hz
      have hm := DFunLike.congr_fun hz x
      simp [w, hxy] at hm
    · intro z hz
      have hm := hsub (Finsupp.mem_support_iff.mpr hz)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hm
      exact hm.elim (fun h ↦ h.symm ▸ hx) (fun h ↦ h.symm ▸ hy)
    · unfold w
      rw [map_add, pairing_single, pairing_single, he B ⟨hB, hB'⟩,
        ZModModule.add_self]
  obtain ⟨x, hx⟩ := hne
  refine ⟨⟨Finsupp.single x 1, by simp, by simp, ?_, fun A ha hn ↦ ?_⟩⟩
  · intro y hy
    have he : y = x := by_contra fun h ↦ hy (Finsupp.single_eq_of_ne h)
    exact he.symm ▸ hx
  · have hz : A = 0 := by_contra fun hn' ↦ h ⟨A, ⟨ha, hn⟩, hn'⟩
    rw [pairing_single, hz, Pi.zero_apply]

theorem PointLimit.pairing_eventually {f : ℕ → Packet} {A : Full} (h : PointLimit f A)
    (u : Packet) : ∀ᶠ n in atTop, pairing (f n) u = pairing A u := by
  have he : ∀ᶠ n in atTop, ∀ x ∈ u.support, f n x = A x :=
    u.support.eventually_all.mpr fun x _ ↦ h x
  filter_upwards [he] with n hn
  exact Finset.sum_congr rfl fun x hx ↦ congrArg (u x * ·) (hn x hx)

theorem pairing_packet_single (x : V) (u : Packet) :
    pairing (Finsupp.single x (1 : Scalar) : Packet) u = u x := by
  classical
  rw [pairing_apply, Finset.sum_eq_single x]
  · simp
  · exact fun y _ hn ↦ by simp [Finsupp.single_eq_of_ne hn]
  · exact fun h ↦ by rw [Finsupp.notMem_support_iff.mp h, zero_mul]

end TopologyByExample.ConnectedCuts.Boolean
