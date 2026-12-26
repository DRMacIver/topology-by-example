/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerNotHurewicz

/-!
# Three phases of interval supports

The interval argument from Mildenberger's lemma, in the proof of Theorem 5.5 in
Tsaban's exposition of the Menger and Hurewicz problems, gives three increasing
enumerations. Together they dominate a prescribed increasing function pointwise.
Every complementary enumeration escapes it infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.ScaleSets

/-- The complement of the range is infinite and its increasing enumeration escapes d. -/
def ComplementEscapes (f d : ℕ → ℕ) : Prop :=
  ∃ h : bitComplement (rangeCode f) ∈ infiniteSupport,
    ¬supportEnum ⟨bitComplement (rangeCode f), h⟩ ≤ᶠ[atTop] d

namespace ComplementEscape

private noncomputable def phase (s : ℕ → ℕ) (r : Fin 3) (k : ℕ) : Bool := by
  classical
  exact decide (∃ i : ℕ, i % 3 = r.val ∧ k ∈ Ico (endpoint s i) (endpoint s (i + 1)))

private theorem phase_mem (s : ℕ → ℕ) (r : Fin 3) (i : ℕ) (hi : i % 3 = r.val) {k : ℕ}
    (hk : k ∈ Ico (endpoint s i) (endpoint s (i + 1))) : phase s r k = true := by
  classical
  exact decide_eq_true ⟨i, hi, hk⟩

private theorem phase_gap (s : ℕ → ℕ) (r : Fin 3) (i : ℕ) (hi : (i + 2) % 3 = r.val)
    {k : ℕ} (hk : k ∈ Ico (endpoint s i) (endpoint s (i + 2))) : phase s r k = false := by
  simp only [phase, decide_eq_false_iff_not]
  rintro ⟨j, hj, hm⟩
  have hle := (strictMono_endpoint s).lt_iff_lt.mp (lt_of_le_of_lt hk.1 hm.2)
  have hlt := (strictMono_endpoint s).lt_iff_lt.mp (lt_of_le_of_lt hm.1 hk.2)
  omega

private theorem phase_infinite (s : ℕ → ℕ) (r : Fin 3) :
    phase s r ∈ infiniteSupport := by
  apply Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ endpoint s (3 * n + r.val))
  · exact (strictMono_endpoint s).injective.comp (fun _ _ h ↦ by omega)
  · intro n
    exact phase_mem s r (3 * n + r.val) (by omega)
      ⟨le_rfl, strictMono_endpoint s (Nat.lt_succ_self _)⟩

private theorem phase_complement (s : ℕ → ℕ) (r : Fin 3) :
    bitComplement (phase s r) ∈ infiniteSupport := by
  apply Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ endpoint s (3 * n + r.val + 1))
  · exact (strictMono_endpoint s).injective.comp (fun _ _ h ↦ by omega)
  · intro n
    have he := phase_gap s r (3 * n + r.val + 1) (by omega)
      ⟨le_rfl, strictMono_endpoint s (by omega)⟩
    change bitComplement (phase s r) _ = true
    simp only [bitComplement, he, Bool.not_false]

private theorem phase_large (s : ℕ → ℕ) (hs : StrictMono s) (k : ℕ) :
    ∃ r : Fin 3, s k < supportEnum ⟨phase s r, phase_infinite s r⟩ k := by
  have hex : ∃ i, k < endpoint s (i + 1) :=
    ⟨k, lt_of_lt_of_le (Nat.lt_succ_self _) ((strictMono_endpoint s).id_le _)⟩
  let i := Nat.find hex
  have hk : k < endpoint s (i + 1) := Nat.find_spec hex
  have hki : endpoint s i ≤ k := by
    rcases hi : i with _ | j
    · exact Nat.zero_le _
    · exact le_of_not_gt (Nat.find_min hex (show j < i by omega))
  let r : Fin 3 := ⟨(i + 2) % 3, by omega⟩
  refine ⟨r, ((hs hk).trans (bound_lt_endpoint s (i + 1))).trans_le ?_⟩
  apply le_supportEnum_of_gap
  exact fun j hj ↦ phase_gap s r i rfl ⟨hki.trans hj.1, hj.2⟩

private theorem phase_escapes (s : ℕ → ℕ) (r : Fin 3) :
    ComplementEscapes (supportEnum ⟨phase s r, phase_infinite s r⟩) s := by
  unfold ComplementEscapes
  rw [rangeCode_supportEnum]
  refine ⟨phase_complement s r, ?_⟩
  intro h
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  let i := 3 * N + r.val
  have hle := hN (endpoint s i)
    (le_trans (show N ≤ i by unfold i; omega) ((strictMono_endpoint s).id_le _))
  apply (bound_lt_endpoint s i).not_ge
  refine le_trans (le_supportEnum_of_gap _ ?_) hle
  intro k hk
  have hm := phase_mem s r i (by unfold i; omega) hk
  simp only [bitComplement, hm, Bool.not_true]

/-- Three increasing enumerations cover all coordinates where a large value is required.
For each enumeration, the complementary enumeration escapes a prescribed lower target. -/
theorem three_phases {s d : ℕ → ℕ} (hs : StrictMono s) (hd : d ≤ s) :
    ∃ f : Fin 3 → ℕ → ℕ, (∀ r, StrictMono (f r)) ∧
      (∀ r, ComplementEscapes (f r) d) ∧ ∀ n, ∃ r, s n < f r n := by
  refine ⟨fun r ↦ supportEnum ⟨phase s r, phase_infinite s r⟩,
    fun _ ↦ strictMono_supportEnum _, fun r ↦ ?_, phase_large s hs⟩
  obtain ⟨h, he⟩ := phase_escapes s r
  exact ⟨h, fun hb ↦ he (hb.trans (Eventually.of_forall hd))⟩

end ComplementEscape

end TopologyByExample.ScaleSets
