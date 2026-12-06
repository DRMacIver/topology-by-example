/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.0: Ramsey's theorem

For every number `n`, every positive number `r` of colours, every infinite set `S ⊆ ω`, and every colouring
of the `n`-element subsets of `S` with `r` colours, there is an infinite subset `H ⊆ S` on which the colouring
is constant on the `n`-element subsets of `H`. The colouring is a total function on finite sets, and the statement
only uses its values on `[S]^n`. The infinite sets are `infSubsets` and the homogeneity is `IsHomogeneous`, both
from the chapter glossary. No degenerate-case hypothesis is added: for `n = 0` every set is homogeneous, and the
statement holds as written.

The proof is by induction on `n`. The inductive step builds, for the colouring `π` of `(n+1)`-element sets, a
decreasing sequence of infinite sets together with a strictly increasing sequence of witnesses, and then applies
the pigeonhole principle to a colour attached to each witness.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The colouring `π` seen from the point `a`: a finite set `x` is sent to the colour of `x ∪ {a}`. -/
private def piAt {κ : Type} (π : Finset ℕ → κ) (a : ℕ) : Finset ℕ → κ :=
  fun x => π (insert a x)

/-- One step of the sequence construction: the next infinite set is the homogeneous set supplied by `Hf`, and the
next witness is the least element of that set above the current witness. -/
private noncomputable def seqStep (Hf : Set ℕ → ℕ → Set ℕ) (p : Set ℕ × ℕ) : Set ℕ × ℕ :=
  (Hf p.1 p.2, sInf {a | a ∈ Hf p.1 p.2 ∧ p.2 < a})

/-- The sequence of pairs `(S_i, a_i)`, starting from `(S, min S)`. -/
private noncomputable def seqPair (Hf : Set ℕ → ℕ → Set ℕ) (S : Set ℕ) : ℕ → Set ℕ × ℕ
  | 0 => (S, sInf S)
  | i + 1 => seqStep Hf (seqPair Hf S i)

/-- The sets of the sequence are infinite and each witness lies in its own set. -/
private theorem seqPair_spec {κ : Type} (π : Finset ℕ → κ) (n : ℕ) (Hf : Set ℕ → ℕ → Set ℕ)
    (hHf : ∀ S' a, S'.Infinite → a ∈ S' →
      Hf S' a ⊆ S' ∧ a ∉ Hf S' a ∧ (Hf S' a).Infinite ∧ IsMonochromatic (piAt π a) n (Hf S' a))
    (S : Set ℕ) (hS : S.Infinite) (i : ℕ) :
    (seqPair Hf S i).1.Infinite ∧ (seqPair Hf S i).2 ∈ (seqPair Hf S i).1 := by
  induction i with
  | zero => exact ⟨hS, Nat.sInf_mem hS.nonempty⟩
  | succ i ih =>
    obtain ⟨hinf, hmem⟩ := ih
    have hH := hHf _ _ hinf hmem
    have hne : {a | a ∈ Hf (seqPair Hf S i).1 (seqPair Hf S i).2 ∧ (seqPair Hf S i).2 < a}.Nonempty := by
      obtain ⟨b, hb, hlt⟩ := hH.2.2.1.exists_gt (seqPair Hf S i).2
      exact ⟨b, hb, hlt⟩
    exact ⟨hH.2.2.1, (Nat.sInf_mem hne).1⟩

/-- The sequence has the properties the book's argument uses: the sets decrease, the witnesses strictly increase,
and the witness of step `i` is not in the next set. -/
private theorem seqPair_succ {κ : Type} (π : Finset ℕ → κ) (n : ℕ) (Hf : Set ℕ → ℕ → Set ℕ)
    (hHf : ∀ S' a, S'.Infinite → a ∈ S' →
      Hf S' a ⊆ S' ∧ a ∉ Hf S' a ∧ (Hf S' a).Infinite ∧ IsMonochromatic (piAt π a) n (Hf S' a))
    (S : Set ℕ) (hS : S.Infinite) (i : ℕ) :
    (seqPair Hf S (i + 1)).1 ⊆ (seqPair Hf S i).1 ∧ (seqPair Hf S i).2 < (seqPair Hf S (i + 1)).2 := by
  have hi := seqPair_spec π n Hf hHf S hS i
  have hH := hHf _ _ hi.1 hi.2
  have hne : {a | a ∈ Hf (seqPair Hf S i).1 (seqPair Hf S i).2 ∧ (seqPair Hf S i).2 < a}.Nonempty := by
    obtain ⟨b, hb, hlt⟩ := hH.2.2.1.exists_gt (seqPair Hf S i).2
    exact ⟨b, hb, hlt⟩
  exact ⟨hH.1, (Nat.sInf_mem hne).2⟩

/-- The abstract core of the inductive step. Given sets `T i` decreasing with `T 0 = S`, witnesses `a i ∈ T i`
strictly increasing, and for each `i` the colouring `π` seen from `a i` constant on the `n`-subsets of `T (i+1)`,
pigeonhole over the colours of the steps yields a homogeneous set `a '' T'` for `π`. -/
private theorem homog_of_sequence {κ : Type} [Finite κ] (π : Finset ℕ → κ) (n : ℕ) (S : Set ℕ)
    (a : ℕ → ℕ) (T : ℕ → Set ℕ) (hT0 : T 0 = S) (hTmem : ∀ i, a i ∈ T i)
    (hTanti : ∀ i, T (i + 1) ⊆ T i) (ha : StrictMono a)
    (hcol : ∀ i, ∃ c : κ, ∀ x ∈ finSubsets (T (i + 1)) n, piAt π (a i) x = c) :
    ∃ H ⊆ S, H.Infinite ∧ IsMonochromatic π (n + 1) H := by
  have hanti : Antitone T := antitone_nat_of_succ_le hTanti
  choose τ hτ using hcol
  obtain ⟨c, hc⟩ := Finite.exists_infinite_fiber τ
  have hT' : (τ ⁻¹' {c}).Infinite := Set.infinite_coe_iff.1 hc
  refine ⟨a '' (τ ⁻¹' {c}), ?_, (Set.infinite_image_iff ha.injective.injOn).2 hT', c, ?_⟩
  · rintro _ ⟨i, -, rfl⟩
    have h := hanti (Nat.zero_le i) (hTmem i)
    rw [hT0] at h
    exact h
  · intro x hx
    have hxcard : x.card = n + 1 := hx.2
    have hxne : x.Nonempty := Finset.card_pos.1 (by omega)
    have hb : x.min' hxne ∈ x := Finset.min'_mem x hxne
    obtain ⟨i, hiT, hib⟩ := hx.1 (Finset.mem_coe.2 hb)
    have hτi : τ i = c := hiT
    have hy : x.erase (x.min' hxne) ∈ finSubsets (T (i + 1)) n := by
      refine ⟨fun e he => ?_, ?_⟩
      · have he' := Finset.mem_erase.1 (Finset.mem_coe.1 he)
        obtain ⟨m, hmT, rfl⟩ := hx.1 (Finset.mem_coe.2 he'.2)
        have hle : a i ≤ a m := by
          rw [hib]
          exact Finset.min'_le x _ he'.2
        have hne : a i ≠ a m := fun h => he'.1 (h.symm.trans hib)
        have him : i < m := ha.lt_iff_lt.1 (lt_of_le_of_ne hle hne)
        exact hanti (Nat.succ_le_of_lt him) (hTmem m)
      · rw [Finset.card_erase_of_mem hb, hxcard]
        rfl
    calc π x = π (insert (x.min' hxne) (x.erase (x.min' hxne))) := by rw [Finset.insert_erase hb]
      _ = piAt π (a i) (x.erase (x.min' hxne)) := by rw [piAt, hib]
      _ = τ i := hτ i _ hy
      _ = c := hτi

/-- Ramsey's theorem for an arbitrary finite set of colours, by induction on `n`. -/
private theorem ramsey_aux {κ : Type} [Finite κ] (n : ℕ) :
    ∀ (π : Finset ℕ → κ) (S : Set ℕ), S.Infinite → ∃ H ⊆ S, H.Infinite ∧ IsMonochromatic π n H := by
  induction n with
  | zero =>
    intro π S hS
    refine ⟨S, subset_rfl, hS, π ∅, fun x hx => ?_⟩
    have hx0 : x.card = 0 := hx.2
    rw [Finset.card_eq_zero.1 hx0]
  | succ n ih =>
    intro π S hS
    have hstep : ∀ S' a, S'.Infinite → a ∈ S' →
        ∃ H, H ⊆ S' ∧ a ∉ H ∧ H.Infinite ∧ IsMonochromatic (piAt π a) n H := by
      intro S' a hS' ha
      obtain ⟨H, hHsub, hHinf, hHmono⟩ :=
        ih (piAt π a) (S' \ {a}) (hS'.sdiff (Set.finite_singleton a))
      exact ⟨H, hHsub.trans Set.sdiff_subset, fun h => (hHsub h).2 rfl, hHinf, hHmono⟩
    choose! Hf hHsub hHnot hHinf hHmono using hstep
    have hHf : ∀ S' a, S'.Infinite → a ∈ S' →
        Hf S' a ⊆ S' ∧ a ∉ Hf S' a ∧ (Hf S' a).Infinite ∧ IsMonochromatic (piAt π a) n (Hf S' a) :=
      fun S' a h1 h2 => ⟨hHsub S' a h1 h2, hHnot S' a h1 h2, hHinf S' a h1 h2, hHmono S' a h1 h2⟩
    have hsp := seqPair_spec π n Hf hHf S hS
    have hsc := seqPair_succ π n Hf hHf S hS
    refine homog_of_sequence π n S (fun i => (seqPair Hf S i).2) (fun i => (seqPair Hf S i).1) rfl
      (fun i => (hsp i).2) (fun i => (hsc i).1)
      (strictMono_nat_of_lt_succ (fun i => (hsc i).2)) (fun i => hHmono _ _ (hsp i).1 (hsp i).2)

/-- Halbeisen 4.0. Ramsey's theorem: for any `n`, any positive number `r` of colours, any infinite `S ⊆ ω`
and any `r`-colouring of the `n`-element subsets of `S`, there is an infinite `H ⊆ S` that is homogeneous for
the colouring. -/
theorem exists_infSubset_homogeneous (n : ℕ) (r : ℕ) (hr : 0 < r) (S : Set ℕ)
    (hS : S ∈ infSubsets (Set.univ : Set ℕ)) (π : Finset ℕ → Fin r) :
    ∃ H ∈ infSubsets S, IsHomogeneous π n H := by
  have _ := hr
  have hSinf : S.Infinite := ((mem_infSubsets_nat Set.univ S).1 hS).2
  obtain ⟨H, hHS, hHinf, hHmono⟩ := ramsey_aux (κ := Fin r) n π S hSinf
  exact ⟨H, (mem_infSubsets_nat S H).2 ⟨hHS, hHinf⟩, hHmono⟩

end Halbeisen
