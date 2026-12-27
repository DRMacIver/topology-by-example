/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Adjoin
public import TopologyByExample.Forcing.StemForcing.Values
import TopologyByExample.Forcing.StringMeasure.Guesses
import TopologyByExample.Forcing.RandomGuess.Submodel
import Mathlib.Data.Set.Finite.List
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Catching sequences which are defined from a random point

Let `𝒩` be an arithmetically closed family of sets of natural numbers, let the point `a` pass the
sets of finite weight in `𝒩`, and let sets `S q` of values be given. Suppose that for each double
sequence of tests in `𝒩`, where the tests in the column `m` give admissible values at the level `m`
only, the values at `a` in almost all rows `r` are contained in the sets `S m`, for all `m ≥ r`.
Then the same holds for the double sequences of admissible values which are defined
arithmetically from `a` and members of `𝒩`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.RandomKept

open PartitionTight RandomGuess Encodable
open scoped ENNReal

variable {𝒩 : Set (Set ℕ)} {a : ℕ → Bool} {S : ℕ → Set ℕ} {ok : ℕ → List ℕ → Prop}

/-- The test has no clopen part, and its values at each string are given by an admissible list at
the level `q`, or there are none. -/
def ValueTest (ok : ℕ → List ℕ → Prop) (q : ℕ) (t : Test) : Prop :=
  t.1 = [] ∧ (∀ x ∈ t.2, x.1 = q) ∧ ∀ w, fib t q w = ∅ ∨ ∃ l, ok q l ∧ ∀ v, v ∈ fib t q w → v ∈ l

/-- Double sequences of tests with values in the family are almost caught at the point. -/
def Catches (𝒩 : Set (Set ℕ)) (a : ℕ → Bool) (S : ℕ → Set ℕ) (ok : ℕ → List ℕ → Prop) : Prop :=
  ∀ g : ℕ → ℕ → Test, (Ar 𝒩 fun p : (ℕ × ℕ) × Test ↦ g p.1.1 p.1.2 = p.2) →
    (∀ r m, ValueTest ok m (g r m)) →
      ∃ N, ∀ r ≥ N, ∀ m ≥ r, ∀ s v, (m, s, v) ∈ (g r m).2 → s = seg a s.length → v ∈ S m

/-- The list `l` is the first admissible one for which `D` holds. -/
private def First (ok : ℕ → List ℕ → Prop) (D : ℕ → ℕ → List ℕ → Str → Prop) (r q : ℕ)
    (w : Str) (l : List ℕ) : Prop :=
  (ok q l ∧ D r q l w) ∧ ∀ l', ok q l' ∧ D r q l' w → encode l ≤ encode l'

/-- The test which assigns to the strings of a given length the first list. -/
private def Gives (ok : ℕ → List ℕ → Prop) (h : ℕ → ℕ → List ℕ → ℕ)
    (D : ℕ → ℕ → List ℕ → Str → Prop) (r q : ℕ) (t : Test) : Prop :=
  t.1 = [] ∧ ∃ H : ℕ, (∀ l, ok q l → h r q l ≤ H) ∧ ∀ x : ℕ × Str × ℕ, x ∈ t.2 ↔
    x.1 = q ∧ x.2.1.length = H ∧ ∃ l, First ok D r q x.2.1 l ∧ x.2.2 ∈ l

private theorem ar_gives (h𝒩 : ArithClosed 𝒩) {h : ℕ → ℕ → List ℕ → ℕ}
    {D : ℕ → ℕ → List ℕ → Str → Prop} (hok : Ar 𝒩 fun p : ℕ × List ℕ ↦ ok p.1 p.2)
    (hh : Ar 𝒩 fun p : (ℕ × ℕ × List ℕ) × ℕ ↦ h p.1.1 p.1.2.1 p.1.2.2 = p.2)
    (hD : Ar 𝒩 fun p : (ℕ × ℕ × List ℕ) × Str ↦ D p.1.1 p.1.2.1 p.1.2.2 p.2) :
    Ar 𝒩 fun p : ℕ × Test ↦ Gives ok h D p.1.unpair.1 p.1.unpair.2 p.2 := by
  obtain ⟨P, hP, h1⟩ : ∃ P : ℕ × List ℕ → Prop, Ar 𝒩 P ∧ ∀ q l, ok q l ↔ P (q, l) :=
    ⟨_, hok, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Q, hQ, h2⟩ : ∃ Q : (ℕ × ℕ × List ℕ) × ℕ → Prop, Ar 𝒩 Q ∧
    ∀ r q l H, h r q l = H ↔ Q ((r, q, l), H) := ⟨_, hh, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨K, hK, h3⟩ : ∃ K : (ℕ × ℕ × List ℕ) × Str → Prop, Ar 𝒩 K ∧
    ∀ r q l w, D r q l w ↔ K ((r, q, l), w) := ⟨_, hD, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨F, hF, h4⟩ : ∃ F : (ℕ × ℕ) × Str × List ℕ → Prop, Ar 𝒩 F ∧
      ∀ r q w l, First ok D r q w l ↔ F ((r, q), w, l) := by
    refine ⟨fun p ↦ First ok D p.1.1 p.1.2 p.2.1 p.2.2, ?_, fun _ _ _ _ ↦ Iff.rfl⟩
    simp only [First, h1, h3]
    arith h𝒩 [hP, hK]
  obtain ⟨L, hL, h5⟩ : ∃ L : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 L ∧
      ∀ r q H, (∀ l, ok q l → h r q l ≤ H) ↔ L ((r, q), H) := by
    refine ⟨fun p ↦ ∀ l, ok p.1.2 l → h p.1.1 p.1.2 l ≤ p.2, ?_, fun _ _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ ∀ (l : List ℕ) (H : ℕ), P (p.1.2, l) →
        Q ((p.1.1, p.1.2, l), H) → H ≤ p.2 := by arith h𝒩 [hP, hQ]
    exact this.of_iff fun p ↦ by simp [h1, ← h2]
  obtain ⟨F', hF', h6⟩ : ∃ F : (ℕ × ℕ) × Str × ℕ → Prop, Ar 𝒩 F ∧
      ∀ r q w v, (∃ l, First ok D r q w l ∧ v ∈ l) ↔ F ((r, q), w, v) := by
    refine ⟨fun p ↦ ∃ l, First ok D p.1.1 p.1.2 p.2.1 l ∧ p.2.2 ∈ l, ?_, fun _ _ _ _ ↦ Iff.rfl⟩
    simp only [h4]
    arith h𝒩 [hF]
  have hu : Primrec Nat.unpair := Primrec.unpair
  have h7 : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ × List (ℕ × Str × ℕ) ↦ ∀ x : ℕ × Str × ℕ,
      (x ∈ p.2.2 → x.1 = p.1.2 ∧ x.2.1.length = p.2.1 ∧ F' (p.1, x.2.1, x.2.2)) ∧
        (x.1 = p.1.2 ∧ x.2.1.length = p.2.1 ∧ F' (p.1, x.2.1, x.2.2) → x ∈ p.2.2) := by
    arith h𝒩 [hF']
  have h8 : Ar 𝒩 fun p : (ℕ × ℕ) × Test ↦ p.2.1 = [] ∧ ∃ H : ℕ, L (p.1, H) ∧
      ∀ x : ℕ × Str × ℕ, (x ∈ p.2.2 → x.1 = p.1.2 ∧ x.2.1.length = H ∧ F' (p.1, x.2.1, x.2.2)) ∧
        (x.1 = p.1.2 ∧ x.2.1.length = H ∧ F' (p.1, x.2.1, x.2.2) → x ∈ p.2.2) := by
    refine .and h𝒩 (by arith h𝒩) (.ex h𝒩 (.and h𝒩 (by arith h𝒩 [hL]) (h7.comp h𝒩
      (f := fun p : ((ℕ × ℕ) × Test) × ℕ ↦ (p.1.1, p.2, p.1.2.2)) ?_)))
    exact .pair (Primrec.fst.comp .fst) (.pair .snd (Primrec.snd.comp (Primrec.snd.comp .fst)))
  refine (h8.comp h𝒩 (f := fun p : ℕ × Test ↦ (p.1.unpair, p.2)) (.pair (hu.comp .fst) .snd)).of_iff
    fun p ↦ ?_
  simp only [Gives, h5, h6, iff_def]

private theorem exists_gives (hfin : ∀ q, {l | ok q l}.Finite) (h : ℕ → ℕ → List ℕ → ℕ)
    (D : ℕ → ℕ → List ℕ → Str → Prop) (r q : ℕ) : ∃ t, Gives ok h D r q t := by
  classical
  let H := (hfin q).toFinset.sup (h r q)
  have h1 : {x : ℕ × Str × ℕ | x.1 = q ∧ x.2.1.length = H ∧
      ∃ l, First ok D r q x.2.1 l ∧ x.2.2 ∈ l}.Finite := by
    have h2 := (Set.finite_singleton q).prod ((List.finite_length_lt Bool (H + 1)).prod
      ((hfin q).biUnion fun l _ ↦ l.finite_toSet))
    refine h2.subset ?_
    rintro ⟨q', w, v⟩ ⟨rfl, h3, l, h4, h5⟩
    refine ⟨rfl, ?_, Set.mem_biUnion (x := l) h4.1.1 h5⟩
    simp only [Set.mem_ofPred_eq] at h3 ⊢
    omega
  refine ⟨([], h1.toFinset.toList), rfl, H, fun l hl ↦ Finset.le_sup (f := h r q) (by simpa), ?_⟩
  simp

/-- **Catching sequences which are defined from a random point.** -/
theorem Catches.adjoin (h𝒩 : ArithClosed 𝒩) (ha : RandomOver 𝒩 a)
    (hok : Ar 𝒩 fun p : ℕ × List ℕ ↦ ok p.1 p.2) (hfin : ∀ q, {l | ok q l}.Finite)
    (hS : Catches 𝒩 a S ok) {R : ℕ → ℕ → List ℕ → Prop}
    (hR : Ar (adjoin 𝒩 a) fun p : ℕ × ℕ × List ℕ ↦ R p.1 p.2.1 p.2.2)
    (hRok : ∀ r q l, R r q l → ok q l) (hu : ∀ r q l l', R r q l → R r q l' → l = l') :
    ∃ N, ∀ r ≥ N, ∀ q ≥ r, ∀ l, R r q l → ∀ v ∈ l, v ∈ S q := by
  obtain ⟨R', ⟨A⟩, hA⟩ := hR
  let e (r q : ℕ) (l : List ℕ) : ℕ := encode (r, q, l)
  have hRA (r q : ℕ) (l : List ℕ) : R r q l ↔ R' (e r q l) a := by
    rw [← hA]
    simp [e]
  let h (r q : ℕ) (l : List ℕ) : ℕ := A.h (e r q l) (e r q l + r + 1)
  let D (r q : ℕ) (l : List ℕ) (w : Str) : Prop :=
    A.C (e r q l) (e r q l + r + 1) (w.take (h r q l))
  -- the exceptional set
  let E (r : ℕ) : Set Str := ⋃ n, A.E n (n + r + 1)
  have hEw (r : ℕ) : weight (E r) ≤ 2⁻¹ ^ r :=
    (weight_iUnion_le _).trans ((tsum_le_tsum fun n ↦ A.weight_le _ _).trans (tsum_shift r).le)
  obtain ⟨N₁, hN₁⟩ : ∃ N, ∀ r ≥ N, ∀ l, seg a l ∉ E r := by
    have h1 : Ar 𝒩 fun s ↦ s ∈ ⋃ r : ℕ, E (r + 1) := by
      obtain ⟨P, hP, hP'⟩ : ∃ P : (ℕ × ℕ) × Str → Prop, Ar 𝒩 P ∧
        ∀ n k s, s ∈ A.E n k ↔ P ((n, k), s) := ⟨_, A.ar_E, fun _ _ _ ↦ Iff.rfl⟩
      have : Ar 𝒩 fun s : Str ↦ ∃ r n : ℕ, P ((n, n + (r + 1) + 1), s) := by arith h𝒩 [hP]
      exact this.of_iff fun s ↦ by simp [E, hP']
    obtain ⟨N, hN⟩ := ha _ h1 (ne_top_of_le_ne_top ENNReal.one_ne_top
      ((weight_iUnion_le _).trans ((tsum_le_tsum fun r ↦ hEw (r + 1)).trans (by
        have := tsum_shift 0
        simp only [add_zero, pow_zero] at this
        exact this.le))))
    refine ⟨N + 1, fun r hr l hl ↦ ?_⟩
    have h2 := le_length hl (hEw r)
    rw [length_seg] at h2
    obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ r by omega)
    exact hN l (by omega) (Set.mem_iUnion.mpr ⟨r, hl⟩)
  have hag (r q : ℕ) (l : List ℕ) (hr : N₁ ≤ r) (H : ℕ) (hH : h r q l ≤ H) :
      R r q l ↔ D r q l (seg a H) := by
    have h1 := eq_seg (x := a) (k := H) (List.take_prefix (h r q l) (seg a H))
    rw [List.length_take, length_seg, min_eq_left hH] at h1
    rw [hRA]
    simp only [D, h1]
    exact A.agree _ _ a fun k hk ↦ hN₁ r hr k (Set.mem_iUnion.mpr ⟨_, hk⟩)
  -- the tests
  have hhA : Ar 𝒩 fun p : (ℕ × ℕ × List ℕ) × ℕ ↦ h p.1.1 p.1.2.1 p.1.2.2 = p.2 :=
    A.ar_h.comp h𝒩 (f := fun p : (ℕ × ℕ × List ℕ) × ℕ ↦
      ((encode p.1, encode p.1 + p.1.1 + 1), p.2)) (by arith h𝒩)
  have hDA : Ar 𝒩 fun p : (ℕ × ℕ × List ℕ) × Str ↦ D p.1.1 p.1.2.1 p.1.2.2 p.2 := by
    obtain ⟨P, hP, hP'⟩ : ∃ P : (ℕ × ℕ) × Str → Prop, Ar 𝒩 P ∧
      ∀ n k s, A.C n k s ↔ P ((n, k), s) := ⟨_, A.ar_C, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : (ℕ × ℕ × List ℕ) × ℕ → Prop, Ar 𝒩 Q ∧
      ∀ r q l H, h r q l = H ↔ Q ((r, q, l), H) := ⟨_, hhA, fun _ _ _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun p : (ℕ × ℕ × List ℕ) × Str ↦ ∃ H : ℕ, Q (p.1, H) ∧
      P ((encode p.1, encode p.1 + p.1.1 + 1), p.2.take H) := by arith h𝒩 [hP, hQ]
    refine this.of_iff fun ⟨⟨r, q, l⟩, w⟩ ↦ ?_
    simp only [← hP', ← hQ', D, e, exists_eq_left']
  obtain ⟨g, hg, hgA⟩ := exists_choice h𝒩 (ar_gives h𝒩 hok hhA hDA) fun j ↦
    exists_gives hfin h D j.unpair.1 j.unpair.2
  have hg' (r q : ℕ) : Gives ok h D r q (g (Nat.pair r q)) := by simpa using hg (Nat.pair r q)
  obtain ⟨N₂, hN₂⟩ := hS (fun r m ↦ g (Nat.pair r m)) (by
    have h2 : Primrec₂ Nat.pair := Primrec₂.natPair
    exact hgA.comp h𝒩 (f := fun p : (ℕ × ℕ) × Test ↦ (Nat.pair p.1.1 p.1.2, p.2))
      (.pair (h2.comp (Primrec.fst.comp .fst) (Primrec.snd.comp .fst)) .snd)) fun r q ↦ by
    obtain ⟨h1, H, h2, h3⟩ := hg' r q
    refine ⟨h1, fun x hx ↦ ((h3 x).mp hx).1, fun w ↦ ?_⟩
    rcases Set.eq_empty_or_nonempty (fib (g (Nat.pair r q)) q w) with h4 | ⟨v, s, h4, h5⟩
    · exact .inl h4
    · obtain ⟨-, h6, l, h7, h8⟩ := (h3 _).mp h4
      refine .inr ⟨l, h7.1.1, ?_⟩
      rintro v' ⟨s', h9, h10⟩
      obtain ⟨-, h11, l', h12, h13⟩ := (h3 _).mp h9
      dsimp only at h6 h7 h11 h12 h13
      obtain rfl : s = s' := (List.prefix_of_prefix_length_le h5 h10 (by omega)).eq_of_length
        (by omega)
      obtain rfl : l = l' := encode_injective (le_antisymm (h7.2 _ h12.1) (h12.2 _ h7.1))
      exact h13
  refine ⟨max N₁ N₂, fun r hr q hq l hl v hv ↦ ?_⟩
  obtain ⟨-, H, h2, h3⟩ := hg' r q
  have h4 : First ok D r q (seg a H) l := by
    refine ⟨⟨hRok _ _ _ hl, (hag r q l (by omega) H (h2 l (hRok _ _ _ hl))).mp hl⟩, ?_⟩
    rintro l' ⟨h5, h6⟩
    rw [hu r q l l' hl ((hag r q l' (by omega) H (h2 l' h5)).mpr h6)]
  exact hN₂ r (by omega) q hq (seg a H) v ((h3 _).mpr ⟨rfl, by simp, l, h4, hv⟩) (by simp)

end TopologyByExample.Forcing.RandomKept
