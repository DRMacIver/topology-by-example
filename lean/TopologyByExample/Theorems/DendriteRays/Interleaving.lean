/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.Decode

/-!
# Interleaving original branches with single new markers

Insert a rational interval carrying one coded bit immediately
before each listed label. Starting at the first old label, the successive
labels then alternate between old ones and new ones.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

open Extended

variable {I : Type} [LinearOrder I] {T : I → Tooth} {u : ℕ ↪o I}

/-- Original sites at even positions and new sites at odd ones. -/
def alternating (u : ℕ ↪o I) (n : ℕ) : Extended u ℚ :=
  if n % 2 = 0 then old (u (n / 2)) else slot (n / 2 + 1) 0

/-- The new intervals and their single possible marking sites. -/
def inserted (c : ℕ → Prop) (n : ℕ) : ℚ → Tooth := center (arms (c n))

namespace alternating

/-- The old positions. -/
theorem even (u : ℕ ↪o I) (n : ℕ) : alternating u (2 * n) = old (u n) := by
  simp [alternating]

/-- The new positions. -/
theorem odd (u : ℕ ↪o I) (n : ℕ) : alternating u (2 * n + 1) = slot (n + 1) 0 := by
  have hd : (2 * n + 1) / 2 = n := by omega
  simp [alternating, hd]

private theorem cases (n : ℕ) : ∃ m, n = 2 * m ∨ n = 2 * m + 1 := ⟨n / 2, by omega⟩

/-- The alternating sequence increases. -/
theorem mono (u : ℕ ↪o I) : StrictMono (alternating u) := by
  apply strictMono_nat_of_lt_succ
  intro n
  obtain ⟨m, rfl | rfl⟩ := cases n
  · rw [even, odd]
    exact old_lt_slot.mpr (u.strictMono (Nat.lt_succ_self _))
  rw [show 2 * m + 1 + 1 = 2 * (m + 1) by omega, odd, even]
  exact slot_lt_old.mpr le_rfl

private theorem above {m n : ℕ} {x : ℚ}
    (h : slot (u := u) m x < slot n 0) (hz : x = 0) : m < n := by
  rw [hz] at h
  exact (slot_lt_slot.mp h).resolve_right (fun h ↦ lt_irrefl _ h.2)

private theorem slot_zero {c : ℕ → Prop} {m : ℕ} {x : ℚ}
    (h : Nonempty (teeth u T (inserted c) (slot m x))) : x = 0 :=
  center.eq_zero h.some

/-- Consecutiveness survives the insertion of one marker in each gap. -/
theorem marked (c : ℕ → Prop) (h : ∀ n, Nonempty (T (u n)))
    (hg : ∀ n i, u n < i → i < u (n + 1) → ¬ Nonempty (T i)) :
    MarkedRay (teeth u T (inserted c)) (alternating u) := by
  refine ⟨mono _, ⟨slot 0 0, ?_⟩, ?_, ?_⟩
  · change slot 0 0 < alternating u (2 * 0)
    rw [even]
    exact slot_lt_old.mpr le_rfl
  · intro n
    obtain ⟨m, rfl | rfl⟩ := cases n
    · rw [even]
      exact h _
    rw [odd]
    exact ⟨center.mk (arms_nonempty (c (m + 1))).some⟩
  intro n i h₁ h₂ hi
  obtain ⟨m, rfl | rfl⟩ := cases n
  · rw [even] at h₁
    rw [odd] at h₂
    cases i with
    | old i => exact hg m i (old_lt_old.mp h₁) (old_lt_slot.mp h₂) hi
    | slot k x =>
      have hmk := u.lt_iff_lt.mp (old_lt_slot.mp h₁)
      have hkm := above h₂ (slot_zero hi)
      omega
  rw [odd] at h₁
  rw [show 2 * m + 1 + 1 = 2 * (m + 1) by omega, even] at h₂
  cases i with
  | old i => exact (old_lt_old.mp h₂).not_ge (slot_lt_old.mp h₁)
  | slot k x =>
    have hk := u.le_iff_le.mp (slot_lt_old.mp h₂)
    rw [slot_zero hi] at h₁
    exact hk.not_gt (above h₁ rfl)

end alternating

/-- The extra-direction tests of the even-numbered triples recover the
selected markers, beginning with the second inserted interval. -/
theorem read_alternating {X : Type} [TopologicalSpace X] [DendriteC2.Tree X]
    {r : X} (c : ℕ → Prop) (h : ∀ n, Nonempty (T (u n)))
    (hg : ∀ n i, u n < i → i < u (n + 1) → ¬ Nonempty (T i))
    {e : Comb (teeth u T (inserted c)) → X} (he : Display r e) :
    ∃ a ∈ rays X, ∀ n, test a (2 * n) ↔ c (n + 1) := by
  have hm := alternating.marked c h hg
  refine ⟨_, hm.ray he, fun n ↦ (hm.read he _).trans ?_⟩
  rw [alternating.odd]
  exact (center.two _).trans (arms_two _)

end TopologyByExample.DendriteRays
