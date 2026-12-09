/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Piecewise
public import Mathlib.Topology.Constructions

/-!
# A Cantor image from repeated clopen splittings

The bits record the choices along a nested sequence of clopen sets. Compactness
realizes every sequence of choices.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Set Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1348
private abbrev Cell (K : Type*) [TopologicalSpace K] := {s : Set K // IsClopen s ∧ s.Infinite}

variable {K : Type*} [TopologicalSpace K]

/-- A compact space in which each infinite clopen set splits into two infinite clopen
sets admits a continuous surjection onto the Cantor space, provided it is infinite. -/
theorem cantorImage_of_split [CompactSpace K] [Infinite K]
    (hsplit : ∀ s : Set K, IsClopen s → s.Infinite →
      ∃ a : Set K, IsClopen a ∧ a ⊆ s ∧ a.Infinite ∧ (s \ a).Infinite) :
    ∃ f : K → ℕ → Bool, Continuous f ∧ Surjective f := by
  classical
  choose a ha haS hainf hdiff using fun s : Cell K ↦ hsplit s.val s.property.1 s.property.2
  let L (s : Cell K) : Cell K := ⟨a s, ha s, hainf s⟩
  let R (s : Cell K) : Cell K := ⟨s.val \ a s, s.property.1.diff (ha s), hdiff s⟩
  let root : Cell K := ⟨univ, isClopen_univ, infinite_univ⟩
  let code : ℕ → Cell K → K → Bool := Nat.rec
    (fun s x ↦ if x ∈ a s then true else false)
    (fun _ prev s x ↦ if x ∈ a s then prev (L s) x else prev (R s) x)
  have cont (n : ℕ) (s : Cell K) : Continuous (code n s) := by
    induction n generalizing s with
    | zero =>
      apply continuous_if
      · simp [(ha s).frontier_eq]
      · exact continuous_const.continuousOn
      · exact continuous_const.continuousOn
    | succ n ih =>
      apply continuous_if
      · simp [(ha s).frontier_eq]
      · exact (ih (L s)).continuousOn
      · exact (ih (R s)).continuousOn
  refine ⟨fun x n ↦ code n root x, continuous_pi fun n ↦ cont n root, ?_⟩
  intro b
  let p : ℕ → Cell K := Nat.rec root (fun n s ↦ if b n = true then L s else R s)
  have dec (n : ℕ) : (p (n+1)).val ⊆ (p n).val := by
    by_cases h : b n = true
    · simpa [p, h, L] using haS (p n)
    · simp [p, h, R]
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (p n).val) dec (fun n ↦ (p n).property.2.nonempty)
    (p 0).property.1.isClosed.isCompact (fun n ↦ (p n).property.1.isClosed)
  have memp := mem_iInter.mp hx
  have side (n : ℕ) : x ∈ a (p n) ↔ b n = true := by
    have hh := memp (n+1)
    by_cases hb : b n = true
    · simpa [hb] using (show x ∈ a (p n) by simpa [p, hb, L] using hh)
    · have hnot : x ∉ a (p n) := (show x ∈ (p n).val \ a (p n) by
          simpa [p, hb, R] using hh).2
      simp [hnot, hb]
  have bit (k n : ℕ) : code k (p n) x = b (n+k) := by
    induction k generalizing n with
    | zero => cases hb : b n <;> simp [code, side, hb]
    | succ k ih =>
      have hh := ih (n+1)
      rw [show n + 1 + k = n + (k + 1) by omega] at hh
      by_cases hb : b n = true <;> simpa [code, p, side, hb] using hh
  exact ⟨x, funext fun n ↦ by simpa [p] using bit n 0⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1348
