/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Clip

/-!
# An upper bound for a rapidly small tail

Each sufficiently short string is absent from the clipped terms at sufficiently
high indices. Starting with the empty level and adjoining one term at a time
gives a geometric bound on the density of each tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {f k s : ZFSet.{u}}

/-- A sequence of codes with summable errors. -/
structure Rapid (V : Set ZFSet.{u}) [TransitiveModel V] (f : ZFSet.{u}) : Prop where
  /-- The sequence belongs to the model. -/
  mem : f ∈ V
  /-- Its terms are codes. -/
  func : ZFSet.IsFunc ZFSet.omega (codes V) f
  /-- Each term is small at the assigned scale. -/
  small : ∀ k ∈ ZFSet.omega, Tiny (fine k) (apply f k)

theorem Rapid.code (h : Rapid V f) (hk : k ∈ ZFSet.omega) : Code V (apply f k) :=
  mem_codes.mp (apply_mem_codomain h.func hk)

/-- Union of the clipped terms with indices at least `k`. -/
def envelope (f k : ZFSet.{u}) := ZFSet.sep
  (fun s ↦ ∃ i ∈ ZFSet.omega, i ∉ k ∧ s ∈ clip i (apply f i)) rndBinSeqs

theorem envelope_mem (hf : f ∈ V) (hk : k ∈ V) : envelope f k ∈ V := by
  refine sep_mem_of_definable ?_ rndBinSeqs_mem
  simp only [clip, ZFSet.mem_sep, fine]
  zfdef [def_light]

theorem Rapid.mem_envelope (h : Rapid V f) {m : ℕ} :
    s ∈ envelope f (zfNat m) ↔ ∃ i ≥ m, s ∈ clip (zfNat i) (apply f (zfNat i)) := by
  rw [envelope, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, k, hk, hi, hs⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨i, le_of_not_gt fun h ↦ hi (zfNat_mem_iff.mpr h), hs⟩
  · rintro ⟨i, hi, hs⟩
    have ha := zfNat_mem_omega.{u} i
    exact ⟨(h.code ha).sub (ZFSet.mem_sep.mp hs).1, _, ha,
      fun h ↦ hi.not_gt (zfNat_mem_iff.mp h), hs⟩

theorem Rapid.envelope_step (h : Rapid V f) (m : ℕ) :
    envelope f (zfNat m) =
      clip (zfNat m) (apply f (zfNat m)) ∪ envelope f (zfNat (m + 1)) := by
  ext s
  rw [h.mem_envelope, ZFSet.mem_union, h.mem_envelope]
  constructor
  · rintro ⟨i, hi, hs⟩
    rcases hi.eq_or_lt with rfl | hlt
    · exact .inl hs
    exact .inr ⟨i, hlt, hs⟩
  · rintro (hs | ⟨i, hi, hs⟩)
    · exact ⟨m, le_rfl, hs⟩
    exact ⟨i, Nat.le_of_succ_le hi, hs⟩

theorem Rapid.envelope_bound (h : Rapid V f) (m n : ℕ) :
    rndDensity (envelope f (zfNat m)) n < dyad (m + 1) := by
  suffices ∀ l : ℕ, ∀ m : ℕ, n ≤ m + l →
      rndDensity (envelope f (zfNat m)) n < dyad (m + 1) from
    this n m (Nat.le_add_left _ _)
  intro l
  induction l with
  | zero =>
    intro i hi
    have he : rndLevelSet (envelope f (zfNat i)) n = ∅ := by
      refine Finset.eq_empty_iff_forall_notMem.mpr fun v hv ↦ ?_
      obtain ⟨j, hj, h'⟩ := h.mem_envelope.mp (mem_rndLevelSet.mp hv)
      exact clip_short (hi.trans hj) v h'
    rw [rndDensity, he, Finset.card_empty, Nat.cast_zero, zero_div]
    exact dyad_pos _
  | succ l ih =>
    intro i hi
    rw [h.envelope_step]
    refine lt_of_le_of_lt (density_subadd _ _ _) ?_
    have hu := add_lt_add (clip_bound i n (apply f (zfNat i))) (ih (i + 1) (by omega))
    rw [dyad_succ (i + 1), add_halves] at hu
    exact hu

end TopologyByExample.Forcing.LabelCovers.Build
