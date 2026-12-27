/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Arithmetic
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Canonical continuations of finite sequences of values

Let `B` be a property of finite sequences such that each sequence with this property has a
one-term extension with the property, where the new term is admissible. By choosing the term with
the least code we obtain a canonical continuation of each such sequence. A sequence is good if all
terms of its canonical continuation consist of members of given sets `S q`.

We prove the step of a recursion. Suppose that good sequences for `B` are given, and that `B` is
approximated by further properties of the same kind. If all double sequences of admissible values in
an arithmetically closed family are almost caught by the sets `S q`, then there are longer sequences
which are good for one of the further properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.RandomKept

open PartitionTight RandomGuess Encodable

/-- The finite sequences of finite lists of values. -/
abbrev Vseq : Type := List (List ℕ)

variable {ok ok' : ℕ → List ℕ → Prop} {B B' : Vseq → Prop} {S : ℕ → Set ℕ} {σ σ' τ τ' : Vseq}
  {n : ℕ} {𝒜 : Set (Set ℕ)}

/-- The sequence `τ` extends `σ`, and each new term is the admissible one with the least code for
which the property `B` is preserved. -/
def Canon (ok : ℕ → List ℕ → Prop) (B : Vseq → Prop) (σ τ : Vseq) : Prop :=
  σ <+: τ ∧ ∀ q l, σ.length ≤ q → τ[q]? = some l → ok q l ∧ B (τ.take q ++ [l]) ∧
    ∀ l', ok q l' → B (τ.take q ++ [l']) → encode l ≤ encode l'

/-- Each sequence of length at least `i` with the property has an admissible extension with the
property. -/
def Extends (i : ℕ) (ok : ℕ → List ℕ → Prop) (B : Vseq → Prop) : Prop :=
  ∀ σ, i ≤ σ.length → B σ → ∃ l, ok σ.length l ∧ B (σ ++ [l])

/-- A sequence with the property is good if all terms of its canonical continuation are caught. -/
def Good (ok : ℕ → List ℕ → Prop) (S : ℕ → Set ℕ) (B : Vseq → Prop) (σ : Vseq) : Prop :=
  B σ ∧ ∀ τ, Canon ok B σ τ → ∀ q l, τ[q]? = some l → ∀ v ∈ l, v ∈ S q

/-- A sequence is a canonical continuation of itself. -/
theorem Canon.refl (σ : Vseq) : Canon ok B σ σ :=
  ⟨List.prefix_rfl, fun q l hq h ↦ by
    rw [List.getElem?_eq_none hq] at h
    exact (Option.some_ne_none _ h.symm).elim⟩

/-- Canonical continuations of every length exist. -/
theorem exists_canon (hB : Extends σ.length ok B) (hσ : B σ) (hn : σ.length ≤ n) :
    ∃ τ, Canon ok B σ τ ∧ τ.length = n ∧ B τ := by
  classical
  induction n, hn using Nat.le_induction with
  | base => exact ⟨σ, .refl σ, rfl, hσ⟩
  | succ n hn ih =>
    obtain ⟨τ, h1, rfl, h3⟩ := ih
    have hex : ∃ c : ℕ, ∃ l, encode l = c ∧ ok τ.length l ∧ B (τ ++ [l]) := by
      obtain ⟨l, h4, h5⟩ := hB τ hn h3
      exact ⟨_, l, rfl, h4, h5⟩
    obtain ⟨l, h4, h5, h6⟩ := Nat.find_spec hex
    refine ⟨τ ++ [l], ⟨h1.1.trans (List.prefix_append _ _), fun q l' hq h ↦ ?_⟩, by simp, h6⟩
    rcases Nat.lt_trichotomy q τ.length with h7 | rfl | h7
    · rw [List.getElem?_append_left h7] at h
      rw [List.take_append_of_le_length h7.le]
      exact h1.2 q l' hq h
    · rw [List.getElem?_append_right le_rfl] at h
      simp only [Nat.sub_self, List.getElem?_cons_zero, Option.some.injEq] at h
      subst h
      rw [List.take_append_of_le_length le_rfl, List.take_length]
      exact ⟨h5, h6, fun l' h8 h9 ↦ h4 ▸ Nat.find_min' hex ⟨l', rfl, h8, h9⟩⟩
    · rw [List.getElem?_eq_none (by simp; omega)] at h
      exact (Option.some_ne_none _ h.symm).elim

/-- Two canonical continuations have the same terms. -/
theorem Canon.unique (h : Canon ok B σ τ) (h' : Canon ok B σ τ') {q : ℕ} {l l' : List ℕ}
    (hl : τ[q]? = some l) (hl' : τ'[q]? = some l') : l = l' := by
  have key : ∀ q, q ≤ τ.length → q ≤ τ'.length → τ.take q = τ'.take q := by
    intro q
    induction q with
    | zero => simp
    | succ q ih =>
      intro h1 h2
      have h3 := ih (by omega) (by omega)
      rw [List.take_add_one, List.take_add_one, h3]
      congr 2
      rcases Nat.lt_or_ge q σ.length with h4 | h4
      · rw [List.prefix_iff_getElem?.mp h.1 q h4, List.prefix_iff_getElem?.mp h'.1 q h4]
      · have h5 := List.getElem?_eq_getElem (show q < τ.length by omega)
        have h6 := List.getElem?_eq_getElem (show q < τ'.length by omega)
        obtain ⟨h7, h8, h9⟩ := h.2 q _ h4 h5
        obtain ⟨h7', h8', h9'⟩ := h'.2 q _ h4 h6
        rw [h5, h6]
        exact congrArg some (encode_injective (le_antisymm (h9 _ h7' (h3 ▸ h8'))
          (h9' _ h7 (h3 ▸ h8))))
  have h1 := (List.getElem?_eq_some_iff.mp hl).1
  have h2 := (List.getElem?_eq_some_iff.mp hl').1
  have h3 := key (q + 1) h1 h2
  have h4 : (τ.take (q + 1))[q]? = (τ'.take (q + 1))[q]? := by rw [h3]
  rw [List.getElem?_take_of_lt (by omega), List.getElem?_take_of_lt (by omega), hl, hl'] at h4
  exact Option.some_injective _ h4

/-- Being a canonical continuation is arithmetical. -/
theorem ar_canon {α : Type*} [Primcodable α] (h𝒜 : ArithClosed 𝒜) {B : α → Vseq → Prop}
    (hok : Ar 𝒜 fun p : ℕ × List ℕ ↦ ok p.1 p.2) (hB : Ar 𝒜 fun p : α × Vseq ↦ B p.1 p.2) :
    Ar 𝒜 fun p : α × Vseq × Vseq ↦ Canon ok (B p.1) p.2.1 p.2.2 := by
  obtain ⟨P, hP, h⟩ : ∃ P : ℕ × List ℕ → Prop, Ar 𝒜 P ∧ ∀ q l, ok q l ↔ P (q, l) :=
    ⟨_, hok, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, h'⟩ : ∃ Q : α × Vseq → Prop, Ar 𝒜 Q ∧ ∀ a σ, B a σ ↔ Q (a, σ) :=
    ⟨_, hB, fun _ _ ↦ Iff.rfl⟩
  simp only [Canon, h, h']
  arith h𝒜 [hP, hQ]

/-- **Choice of the canonical continuations** which satisfy the approximating properties. -/
private theorem exists_choices (h𝒜 : ArithClosed 𝒜) {B' : ℕ → Vseq → Prop}
    {C : ℕ → ℕ → Vseq → Prop} (hok : Ar 𝒜 fun p : ℕ × List ℕ ↦ ok p.1 p.2) (hBA : Ar 𝒜 B)
    (hCA : Ar 𝒜 fun p : (ℕ × ℕ) × Vseq ↦ C p.1.1 p.1.2 p.2) (hB : Extends σ.length ok B)
    (hBB' : ∀ σ, B σ → ∃ N, ∀ n ≥ N, B' n σ) (hBC : ∀ n σ, B' n σ → ∀ i, ∃ k ≥ i, C k n σ)
    (hσ : B σ) : ∃ f : ℕ → Vseq × ℕ × ℕ, (∀ r, σ.length ≤ r → Canon ok B σ (f r).1 ∧
      (f r).1.length = r ∧ r ≤ (f r).2.1 ∧ r ≤ (f r).2.2 ∧ C (f r).2.2 (f r).2.1 (f r).1) ∧
        Ar 𝒜 fun p : ℕ × Vseq × ℕ × ℕ ↦ f p.1 = p.2 := by
  have hc : Ar 𝒜 fun τ : Vseq ↦ Canon ok B σ τ :=
    (ar_canon h𝒜 (B := fun _ : ℕ ↦ B) hok (hBA.comp h𝒜 .snd)).comp h𝒜
      (f := fun τ ↦ (0, σ, τ)) (.pair (.const _) (.pair (.const _) .id))
  have h0 : Ar 𝒜 fun p : Vseq × ℕ × ℕ ↦ C p.2.2 p.2.1 p.1 :=
    hCA.comp h𝒜 (f := fun p : Vseq × ℕ × ℕ ↦ ((p.2.2, p.2.1), p.1)) (by arith h𝒜)
  refine exists_choice h𝒜 (R := fun r (x : Vseq × ℕ × ℕ) ↦ σ.length ≤ r →
    Canon ok B σ x.1 ∧ x.1.length = r ∧ r ≤ x.2.1 ∧ r ≤ x.2.2 ∧ C x.2.2 x.2.1 x.1) ?_ fun r ↦ ?_
  · exact .imp h𝒜 (by arith h𝒜) (.and h𝒜 (hc.comp h𝒜 (Primrec.fst.comp .snd)) (.and h𝒜
      (by arith h𝒜) (.and h𝒜 (by arith h𝒜) (.and h𝒜 (by arith h𝒜) (h0.comp h𝒜 .snd)))))
  · by_cases hr : σ.length ≤ r
    · obtain ⟨τ, h1, h2, h3⟩ := exists_canon hB hσ hr
      obtain ⟨N, hN⟩ := hBB' τ h3
      obtain ⟨k, hk, h4⟩ := hBC _ τ (hN (max N r) (le_max_left _ _)) r
      exact ⟨(τ, max N r, k), fun _ ↦ ⟨h1, h2, le_max_right _ _, hk, h4⟩⟩
    · exact ⟨([], 0, 0), fun h ↦ (hr h).elim⟩

private theorem ar_rows (h𝒜 : ArithClosed 𝒜) {C : ℕ → ℕ → Vseq → Prop}
    (hok : Ar 𝒜 fun p : ℕ × List ℕ ↦ ok p.1 p.2)
    (hCA : Ar 𝒜 fun p : (ℕ × ℕ) × Vseq ↦ C p.1.1 p.1.2 p.2) {f : ℕ → Vseq × ℕ × ℕ}
    (hf : Ar 𝒜 fun p : ℕ × Vseq × ℕ × ℕ ↦ f p.1 = p.2) : ∃ K : ℕ × Vseq → Prop, Ar 𝒜 K ∧
      ∀ r τ, Canon ok (C (f r).2.2 (f r).2.1) (f r).1 τ ↔ K (r, τ) := by
  have h1 := ar_canon h𝒜 (B := fun p : ℕ × ℕ ↦ C p.1 p.2) hok hCA
  refine ⟨fun p ↦ Canon ok (C (f p.1).2.2 (f p.1).2.1) (f p.1).1 p.2, ?_, fun _ _ ↦ Iff.rfl⟩
  have h2 : Ar 𝒜 fun p : ℕ × Vseq ↦ ∃ x : Vseq × ℕ × ℕ, f p.1 = x ∧
      Canon ok (C x.2.2 x.2.1) x.1 p.2 := by
    refine .ex h𝒜 (.and h𝒜 (hf.comp h𝒜 (f := fun p : (ℕ × Vseq) × Vseq × ℕ × ℕ ↦ (p.1.1, p.2))
      (.pair (Primrec.fst.comp .fst) .snd)) (h1.comp h𝒜
        (f := fun p : (ℕ × Vseq) × Vseq × ℕ × ℕ ↦ ((p.2.2.2, p.2.2.1), p.2.1, p.1.2)) ?_))
    exact .pair (.pair (Primrec.snd.comp (Primrec.snd.comp .snd))
      (Primrec.fst.comp (Primrec.snd.comp .snd))) (.pair (Primrec.fst.comp .snd)
        (Primrec.snd.comp .fst))
  exact h2.of_iff fun p ↦ by simp

/-- **The step of the recursion.** Let `B` hold for good sequences, let `B' n` approximate `B` for
large `n`, and let `B' n` be approximated by `C k n` for infinitely many `k`. If all double
sequences of admissible values in the family are almost caught by the sets `S q`, then there are
arbitrarily long extensions which are good for some `C k n`, for arbitrarily large `k`. -/
theorem Good.step (h𝒜 : ArithClosed 𝒜) {B' : ℕ → Vseq → Prop} {C : ℕ → ℕ → Vseq → Prop}
    (hok : Ar 𝒜 fun p : ℕ × List ℕ ↦ ok p.1 p.2) (hok' : Ar 𝒜 fun p : ℕ × List ℕ ↦ ok' p.1 p.2)
    (hBA : Ar 𝒜 B)
    (hCA : Ar 𝒜 fun p : (ℕ × ℕ) × Vseq ↦ C p.1.1 p.1.2 p.2)
    (hB : Extends σ.length ok B) (hBB' : ∀ σ, B σ → ∃ N, ∀ n ≥ N, B' n σ)
    (hBC : ∀ n σ, B' n σ → ∀ i, ∃ k ≥ i, C k n σ)
    (hcap : ∀ R : ℕ → ℕ → List ℕ → Prop, (Ar 𝒜 fun p : ℕ × ℕ × List ℕ ↦ R p.1 p.2.1 p.2.2) →
      (∀ r q l, R r q l → ok' q l) → (∀ r q l l', R r q l → R r q l' → l = l') →
        ∃ N, ∀ r ≥ N, ∀ q ≥ r, ∀ l, R r q l → ∀ v ∈ l, v ∈ S q)
    (hσ : Good ok S B σ) (b : ℕ) : ∃ k ≥ b, ∃ n σ', σ <+: σ' ∧ b ≤ σ'.length ∧ σ'.length ≤ n ∧
      Good ok' S (C k n) σ' := by
  obtain ⟨f, hf, hfA⟩ := exists_choices h𝒜 hok hBA hCA hB hBB' hBC hσ.1
  let R (r q : ℕ) (l : List ℕ) : Prop := σ.length ≤ r ∧ r ≤ q ∧
    ∃ τ, Canon ok' (C (f r).2.2 (f r).2.1) (f r).1 τ ∧ τ[q]? = some l
  have hRA : Ar 𝒜 fun p : ℕ × ℕ × List ℕ ↦ R p.1 p.2.1 p.2.2 := by
    obtain ⟨K, hK, h⟩ := ar_rows h𝒜 hok' hCA hfA
    simp only [R, h]
    arith h𝒜 [hK]
  obtain ⟨N, hN⟩ := hcap R hRA (fun r q l ⟨h1, h2, τ, h3, h4⟩ ↦ (h3.2 q l (by
    rw [(hf r h1).2.1]
    exact h2) h4).1) fun r q l l' ⟨_, _, τ, h3, h4⟩ ⟨_, _, τ', h3', h4'⟩ ↦ h3.unique h3' h4 h4'
  let r := max N (max b σ.length)
  obtain ⟨h1, h2, h3, h4, h5⟩ := hf r (by omega)
  refine ⟨(f r).2.2, by omega, (f r).2.1, (f r).1, h1.1, by omega, by omega, h5,
    fun τ hτ q l hl ↦ ?_⟩
  rcases Nat.lt_or_ge q r with h6 | h6
  · refine hσ.2 _ h1 q l ?_
    have h7 : q < (f r).1.length := by omega
    rw [List.getElem?_eq_getElem h7, ← List.prefix_iff_getElem?.mp hτ.1 q h7, hl]
  · exact hN r (by omega) q h6 l ⟨by omega, h6, τ, hτ, hl⟩

end TopologyByExample.Forcing.RandomKept
