/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Chains

/-!
# Countable limits of schemes

Number the earlier schemes by distinct natural numbers. A new request specifies
an index and an input to the corresponding scheme. Unused indices and malformed
inputs give the trivial request.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y Y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} {X p q t a z : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ E : ZFSet.{u} → ZFSet.{u} → Prop}
variable {C g b e : ZFSet.{u}} [TransitiveModel V]

namespace Chain

private def bad (S e g z : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega, ZFSet.pair g i ∈ e ∧ ∃ u ∈ S, ∃ l ∈ S,
    z = ZFSet.pair (ZFSet.pair i u) l ∧ ¬ row g u l

private theorem bad_test (h : Algebra S B) (hg : g ∈ B) (hc : g ∈ C)
    (he : ZFSet.IsFunc C ZFSet.omega e) : Test S B (bad S e g) := by
  obtain ⟨i, hi, hu⟩ := he.2 g hc
  have hi' := h.nat (ZFSet.pair_mem_prod.mp (he.1 hi)).2
  have ht : Unary S B (fun z ↦ ∃ u ∈ S, ∃ l ∈ S, z = ZFSet.pair (ZFSet.pair i u) l ∧
      ¬ row g u l) := by
    trace_def h [binary_row h hg]
  refine ht.test.of_iff fun z _ ↦ ⟨fun h' ↦ ⟨i, (ZFSet.pair_mem_prod.mp (he.1 hi)).2,
    hi, h'⟩, ?_⟩
  rintro ⟨j, -, hj, h'⟩
  exact hu j hj ▸ h'

/-- A countable chain has a lower bound for the refinement order. -/
theorem limit (h : Algebra S B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hc : Chain S B P C Y) (hC : C ∈ V) (hc' : IsCountableIn V C) :
    ∃ b ∈ B, Scheme S B P (row b) ∧ ∀ g ∈ C, Stronger S b g Y := by
  have hY := h.sub hP.letters
  obtain ⟨e, he, hef, hei⟩ := hc'
  have hd : Definable2 V (bad S e) := by
    have hS := hs.domain
    have hω := omega_mem (M := V)
    unfold bad row
    zfdef
  let b := ZFSet.sep (fun z ↦ ¬ ∃ g ∈ C, bad S e g z) S
  have hb : b ∈ B := h.neg (hs.union hC ⟨e, he, hef, hei⟩ hd
    fun g hg ↦ bad_test h (hc.sub hg) hg hef)
  have hrow {g i u l} (hg : g ∈ C) (hi : ZFSet.pair g i ∈ e) (hu : u ∈ S) (hl : l ∈ S) :
      row b (ZFSet.pair i u) l ↔ row g u l := by
    have hi' := (ZFSet.pair_mem_prod.mp (hef.1 hi)).2
    rw [row, ZFSet.mem_sep, and_iff_right (h.pair (h.pair (h.nat hi') hu) hl)]
    constructor
    · intro hx
      by_contra hn
      exact hx ⟨g, hg, i, hi', hi, u, hu, l, hl, rfl, hn⟩
    · rintro hh ⟨g', hg', j, -, hj, v, -, k, -, hx, hn⟩
      obtain ⟨huv, rfl⟩ := ZFSet.pair_inj.mp hx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp huv
      exact hn (hei _ hg _ hg' _ hi' hi hj ▸ hh)
  refine ⟨b, hb, hc.scheme hP (binary_row h hb) ?_, ?_⟩
  · intro z hz
    by_cases hv : ∃ g ∈ C, ∃ i ∈ ZFSet.omega, ZFSet.pair g i ∈ e ∧ ∃ u ∈ S, z = ZFSet.pair i u
    · obtain ⟨g, hg, i, -, hi, u, hu, rfl⟩ := hv
      exact ⟨g, hg, u, hu, fun _ hl ↦ (hrow hg hi hu (hY hl)).mpr⟩
    obtain ⟨g, hg⟩ := hc.exists_mem
    refine ⟨g, hg, ∅, h.empty, fun l hl _ ↦ ZFSet.mem_sep.mpr ⟨h.pair hz (hY hl), ?_⟩⟩
    rintro ⟨g, hg, i, hi, he', u, hu, _, _, hx, _⟩
    exact hv ⟨g, hg, i, hi, he', u, hu, (ZFSet.pair_inj.mp hx).1⟩
  · intro g hg u hu
    obtain ⟨i, hi, -⟩ := hef.2 _ hg
    exact ⟨_, h.pair (h.nat (ZFSet.pair_mem_prod.mp (hef.1 hi)).2) hu,
      fun _ hl ↦ (hrow hg hi hu (hY hl)).mp⟩

end Chain

end Trace

end TopologyByExample.Forcing.Capture
