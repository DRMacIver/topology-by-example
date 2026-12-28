/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalLoopTests
import TopologyByExample.Theorems.ShrinkingLoops

/-!
# Distinguishing loop classes by a sequence of homomorphisms

A test that vanishes on a sufficiently small neighbourhood ignores
the rest of a suitable infinite concatenation. It reads one binary
choice at a time after cancelling a common prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {x : X}
  {ι : Type*} {H : ι → Type*} [∀ i, Group (H i)]

/-- Prescribe an arbitrarily small neighbourhood for all the loops
distinguished by a family of tests. -/
theorem exists_injective_loop_codes_in [FirstCountableTopology X]
    (χ : ∀ i, FundamentalGroup X x →* H i)
    (hl : ∀ i, ∃ U ∈ 𝓝 x, TrivialOnLoops (χ i) U)
    (hn : ¬∃ U ∈ 𝓝 x, ∀ i, TrivialOnLoops (χ i) U)
    {W : Set X} (hw : W ∈ 𝓝 x) :
    ∃ f : (ℕ → Bool) → Path x x, (∀ b t, f b t ∈ W) ∧
      Injective (fun b i ↦ χ i (loopClass (f b))) := by
  obtain ⟨p, d, V, hp, hs, hd, hv, ht⟩ := exists_shrinking_detected_loops_in χ hl hn hw
  let a (b : ℕ → Bool) (n : ℕ) : Path x x := if b n then p n else Path.refl x
  have ha (b : ℕ → Bool) (n : ℕ) {U : Set X} (hu : ∀ t, p n t ∈ U) :
      ∀ t, a b n t ∈ U := by
    unfold a
    split
    · exact hu
    · intro t
      have hx := hu 0
      rwa [Path.source] at hx
  have hsmall (b : ℕ → Bool) : ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, ∀ t, a b n t ∈ U :=
    fun U hu ↦ (hs U hu).mono fun n h ↦ ha b n h
  choose q he hq using fun b ↦ exists_infinite_concatenation (a b) (hsmall b)
  have value (b : ℕ → Bool) (n : ℕ) (i : ι) :
      χ i (loopClass (q b n)) =
        χ i (loopClass (q b (n + 1))) * χ i (loopClass (a b n)) := by
    rw [he b n, loopClass_trans, map_mul]
  have readBit (b : ℕ → Bool) (n : ℕ) :
      χ (d n) (loopClass (q b n)) = 1 ↔ b n = false := by
    have h := hv n (q b (n + 1))
      (hq b (n + 1) (V n) (fun k hk ↦ ha b k (ht n k hk)))
    rw [value, h, one_mul]
    cases hb : b n <;> simp [a, hb, hd n, loopClass_refl]
  refine ⟨fun b ↦ q b 0, fun b ↦ hq b 0 W (fun k _ ↦ ha b k (hp k)), fun b c h ↦ ?_⟩
  have bit (n : ℕ) (h : ∀ i, χ i (loopClass (q b n)) = χ i (loopClass (q c n))) :
      b n = c n := by
    have e : b n = false ↔ c n = false := by rw [← readBit, ← readBit, h (d n)]
    exact Bool.eq_iff_iff.mpr (by simpa using e.not)
  have step (n : ℕ) : ∀ i, χ i (loopClass (q b n)) = χ i (loopClass (q c n)) := by
    induction n with
    | zero => exact congrFun h
    | succ n ih =>
      intro i
      have heq : a b n = a c n := by simp only [a, bit n ih]
      have e := ih i
      rw [value, value c, heq] at e
      exact mul_right_cancel e
  exact funext fun n ↦ bit n (step n)

/-- A family of group-valued tests distinguishes continuum many elements
when it vanishes locally one test at a time but not simultaneously. -/
theorem exists_injective_loop_codes [FirstCountableTopology X]
    (χ : ∀ i, FundamentalGroup X x →* H i)
    (hl : ∀ i, ∃ U ∈ 𝓝 x, TrivialOnLoops (χ i) U)
    (hn : ¬∃ U ∈ 𝓝 x, ∀ i, TrivialOnLoops (χ i) U) :
    ∃ f : (ℕ → Bool) → FundamentalGroup X x, Injective (fun b i ↦ χ i (f b)) := by
  obtain ⟨p, -, hi⟩ := exists_injective_loop_codes_in χ hl hn univ_mem
  exact ⟨fun b ↦ loopClass (p b), hi⟩

/-- Under the same hypotheses, the fundamental group itself contains
at least continuum many elements. -/
theorem exists_injection_fundamentalGroup_of_loop_tests [FirstCountableTopology X]
    (χ : ∀ i, FundamentalGroup X x →* H i)
    (hl : ∀ i, ∃ U ∈ 𝓝 x, TrivialOnLoops (χ i) U)
    (hn : ¬∃ U ∈ 𝓝 x, ∀ i, TrivialOnLoops (χ i) U) :
    ∃ f : (ℕ → Bool) → FundamentalGroup X x, Injective f := by
  obtain ⟨f, hf⟩ := exists_injective_loop_codes χ hl hn
  exact ⟨f, fun _ _ h ↦ hf (funext fun i ↦ congrArg (χ i) h)⟩

end TopologyByExample
