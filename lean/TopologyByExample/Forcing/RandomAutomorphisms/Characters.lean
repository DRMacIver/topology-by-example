/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.List.GetD
import Mathlib.Order.Filter.Finite
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Automorphisms read from a translation

Let `f n`, for each natural number `n`, be a function of the first `d n` digits of a binary
sequence, with values in the two-element field. Suppose that for each sequence `C` the differences
`f n (r + C) - f n r` are almost constant in `r`, for almost all `n`. Then for almost all `n` these
constants are the sums of the digits of `C` over a finite set `c n` which does not depend on `C`. If
the constants are the values of a map which respects products, the unit and the finite sequences,
modulo finite sets, then almost all sets `c n` have exactly one element. So the map is induced by a
function on the natural numbers.

The hypotheses concern only the sequences in a family `𝒱`, for instance those in a transitive model.
The family is required to meet two explicit sequences of dense sets of finite sequences.

* `MeetsDense`: some member of the family has initial segments in all the dense sets;
* `exists_characters`: the finite sets `c n`;
* `eventually_card_eq_one`: they have one element.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.RandomAutomorphisms

open Finset Filter

/-! ### One function -/

section OneFunction

variable {V W : Type*} [Fintype V] [AddCommGroup V] [AddCommGroup W] [DecidableEq W]

/-- The translation by `C` changes `f` by a constant, except on at most `k` tenths of all points. -/
@[expose] def Good (f : V → W) (k : ℕ) (C : V) : Prop :=
  ∃ c, 10 * #{r | f (r + C) ≠ c + f r} ≤ k * Fintype.card V

theorem Good.add {f : V → W} {k l : ℕ} {C D : V} (hC : Good f k C) (hD : Good f l D) :
    Good f (k + l) (C + D) := by
  classical
  obtain ⟨c, hc⟩ := hC
  obtain ⟨d, hd⟩ := hD
  refine ⟨d + c, ?_⟩
  have h1 : #{r | f (r + C + D) ≠ d + f (r + C)} ≤ #{r | f (r + D) ≠ d + f r} := by
    refine card_le_card_of_injOn (fun r ↦ r + C) (fun r hr ↦ ?_) ?_
    · simpa using hr
    · intro p _ q _ hpq
      simpa using hpq
  have h2 : #{r | f (r + (C + D)) ≠ d + c + f r} ≤
      #{r | f (r + C + D) ≠ d + f (r + C)} + #{r | f (r + C) ≠ c + f r} := by
    refine (card_le_card fun r hr ↦ ?_).trans (card_union_le _ _)
    simp only [mem_filter, mem_univ, true_and, mem_union] at hr ⊢
    by_contra! h
    apply hr
    rw [← add_assoc r, h.1, h.2, add_assoc]
  rw [add_mul]
  omega

/-- If all translations change `f` almost by a constant, then the constants form a
homomorphism. -/
theorem exists_hom_of_good {f : V → W} (h : ∀ C, Good f 3 C) :
    ∃ g : V →+ W, ∀ C, 3 * #{r | f (r + C) ≠ g C + f r} < Fintype.card V := by
  classical
  have hV : 0 < Fintype.card V := Fintype.card_pos
  choose g hg using h
  have hg' : ∀ C, 3 * #{r | f (r + C) ≠ g C + f r} < Fintype.card V := fun C ↦ by
    have := hg C
    omega
  refine ⟨AddMonoidHom.mk' g fun C D ↦ ?_, hg'⟩
  let A₁ : Finset V := {r | f (r + (C + D)) ≠ g (C + D) + f r}
  let A₂ : Finset V := {r | f (r + D) ≠ g D + f r}
  let A₃ : Finset V := {r | f (r + D + C) ≠ g C + f (r + D)}
  have h₃ : #A₃ ≤ #{r | f (r + C) ≠ g C + f r} := by
    refine card_le_card_of_injOn (fun r ↦ r + D) (fun r hr ↦ ?_) ?_
    · simpa [A₃] using hr
    · intro p _ q _ hpq
      simpa using hpq
  have hlt : #(A₁ ∪ (A₂ ∪ A₃)) < #(univ : Finset V) := by
    have h1 : 3 * #A₁ < Fintype.card V := hg' (C + D)
    have h2 : 3 * #A₂ < Fintype.card V := hg' D
    have h3 := hg' C
    have h4 := card_union_le A₁ (A₂ ∪ A₃)
    have h5 := card_union_le A₂ A₃
    rw [card_univ]
    omega
  obtain ⟨r, -, hr⟩ := exists_mem_notMem_of_card_lt_card hlt
  simp only [mem_union, mem_filter, mem_univ, true_and, not_or, not_not, A₁, A₂, A₃] at hr
  obtain ⟨h1, h2, h3⟩ := hr
  rw [h2, add_assoc r, add_comm D C, h1, ← add_assoc] at h3
  exact add_right_cancel h3

end OneFunction

/-- A homomorphism from the subsets of a finite set to the two-element field is the parity of the
intersection with a fixed set. -/
theorem exists_finset_of_addMonoidHom {X : Type*} [Finite X] (g : (X → ZMod 2) →+ ZMod 2) :
    ∃ c : Finset X, ∀ C, g C = ∑ x ∈ c, C x := by
  classical
  have := Fintype.ofFinite X
  refine ⟨univ.filter fun x ↦ g (Pi.single x 1) = 1, fun C ↦ ?_⟩
  conv_lhs => rw [← univ_sum_single C]
  rw [map_sum, sum_filter]
  refine sum_congr rfl fun x _ ↦ ?_
  rcases (by decide : ∀ a : ZMod 2, a = 0 ∨ a = 1) (C x) with h | h <;>
    rcases (by decide : ∀ a : ZMod 2, a = 0 ∨ a = 1) (g (Pi.single x 1)) with h' | h' <;>
    simp [h, h']

/-! ### Families which meet dense sets -/

/-- The finite sequence `t` is an initial segment of the infinite sequence `C`. -/
@[expose] def Starts (t : List (ZMod 2)) (C : ℕ → ZMod 2) : Prop :=
  ∀ i < t.length, C i = t.getD i 0

/-- If all sets `U N` of finite sequences are dense, then some member of the family has initial
segments in all of them. -/
@[expose] def MeetsDense (𝒱 : Set (ℕ → ZMod 2)) (U : ℕ → List (ZMod 2) → Prop) : Prop :=
  (∀ N s, ∃ t, s <+: t ∧ U N t) → ∃ C ∈ 𝒱, ∀ N, ∃ t, Starts t C ∧ U N t

/-- The first `k` terms of a sequence. -/
private def firstTerms (k : ℕ) (C : ℕ → ZMod 2) : List (ZMod 2) := (List.range k).map C

private theorem starts_firstTerms {k : ℕ} {C D : ℕ → ZMod 2} :
    Starts (firstTerms k C) D ↔ ∀ i < k, D i = C i := by
  unfold Starts firstTerms
  simp only [List.length_map, List.length_range]
  refine forall₂_congr fun i hi ↦ ?_
  rw [List.getD_eq_getElem _ _ (by simpa using hi)]
  simp

private theorem Starts.prefix {s : List (ZMod 2)} {C : ℕ → ZMod 2} (h : Starts s C) {k : ℕ}
    (hk : s.length ≤ k) : s <+: firstTerms k C := by
  rw [List.prefix_iff_getElem]
  refine ⟨by simpa [firstTerms] using hk, fun i hi ↦ ?_⟩
  have := h i hi
  rw [List.getD_eq_getElem _ _ hi] at this
  simp [firstTerms, this]

private theorem starts_getD (s : List (ZMod 2)) : Starts s (fun i ↦ s.getD i 0) := fun _ _ ↦ rfl

/-- The family of all sequences meets all sequences of dense sets. -/
theorem meetsDense_univ (U : ℕ → List (ZMod 2) → Prop) : MeetsDense Set.univ U := by
  intro h
  choose t ht hU using h
  let s : ℕ → List (ZMod 2) := fun n ↦ Nat.rec [] (fun n s ↦ t n s) n
  have hs : ∀ n, s (n + 1) = t n (s n) := fun _ ↦ rfl
  have hmono : ∀ m n, m ≤ n → s m <+: s n := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact List.prefix_rfl
    | succ n _ ih => exact ih.trans (hs n ▸ ht n (s n))
  have hget : ∀ m n i, i < (s m).length → i < (s n).length →
      (s m).getD i 0 = (s n).getD i 0 := by
    have key : ∀ m n i, m ≤ n → i < (s m).length → (s m).getD i 0 = (s n).getD i 0 := by
      intro m n i hmn hi
      obtain ⟨u, hu⟩ := hmono m n hmn
      rw [← hu, List.getD_append _ _ _ _ hi]
    intro m n i hm hn
    rcases le_total m n with hmn | hmn
    · exact key m n i hmn hm
    · exact (key n m i hmn hn).symm
  classical
  let C : ℕ → ZMod 2 := fun i ↦
    if hi : ∃ m, i < (s m).length then (s hi.choose).getD i 0 else 0
  refine ⟨C, Set.mem_univ _, fun N ↦ ⟨s (N + 1), fun i hi ↦ ?_, hU N (s N)⟩⟩
  have hex : ∃ m, i < (s m).length := ⟨N + 1, hi⟩
  simp only [C, dite_eq_left hex]
  exact hget _ (N + 1) i hex.choose_spec hi

/-! ### The finite sets -/

section Uniform

variable {d : ℕ → ℕ} {f : ∀ n, (Fin (d n) → ZMod 2) → ZMod 2}

/-- The first `k` digits of a sequence, as a function on `Fin k`. -/
@[expose] def digits (k : ℕ) (C : ℕ → ZMod 2) : Fin k → ZMod 2 := fun i ↦ C i

theorem digits_add (k : ℕ) (C D : ℕ → ZMod 2) : digits k (C + D) = digits k C + digits k D := rfl

/-- For some index from `N` on, the translation by any sequence with the initial segment `t`
changes the function `f n` not almost by a constant. -/
@[expose] def NotUniform (d : ℕ → ℕ) (f : ∀ n, (Fin (d n) → ZMod 2) → ZMod 2) (N : ℕ)
    (t : List (ZMod 2)) : Prop :=
  ∃ n ≥ N, ∀ C, Starts t C → ¬ Good (f n) 1 (digits (d n) C)

/-- **Characters from translations.** Suppose that the translation by each member of a family
changes almost all functions `f n` almost by a constant. If the family meets the dense sets given by
`NotUniform` and contains the finite sequences, then for almost all `n` the constant belonging to
any sequence is the sum of its digits over a finite set `c n`. -/
theorem exists_characters {𝒱 : Set (ℕ → ZMod 2)} (hV : MeetsDense 𝒱 (NotUniform d f))
    (hfin : ∀ C : ℕ → ZMod 2, (∃ k, ∀ i ≥ k, C i = 0) → C ∈ 𝒱)
    (hgood : ∀ C ∈ 𝒱, ∀ᶠ n in atTop, Good (f n) 1 (digits (d n) C)) :
    ∃ (N : ℕ) (c : ℕ → Finset ℕ), ∀ n ≥ N, ∀ C : ℕ → ZMod 2,
      3 * #{r | f n (r + digits (d n) C) ≠ ∑ i ∈ c n, C i + f n r} <
        Fintype.card (Fin (d n) → ZMod 2) := by
  -- on some cylinder the changes are uniformly almost constant
  obtain ⟨N₀, s, hs⟩ : ∃ N s, ∀ n ≥ N, ∀ C, Starts s C → Good (f n) 1 (digits (d n) C) := by
    by_contra! hc
    obtain ⟨C, hC, h⟩ := hV fun N s ↦ by
      obtain ⟨n, hn, C, hsC, hbad⟩ := hc N s
      refine ⟨firstTerms (max s.length (d n)) C, hsC.prefix (le_max_left _ _), n, hn,
        fun D hD hg ↦ hbad ?_⟩
      have hDC : digits (d n) D = digits (d n) C := by
        funext i
        exact starts_firstTerms.mp hD i (i.isLt.trans_le (le_max_right _ _))
      rwa [hDC] at hg
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hgood C hC)
    obtain ⟨t, ht, n, hn, hb⟩ := h N
    exact hb C ht (hN n hn)
  -- finitely many sequences represent all initial segments
  let pad : (Fin s.length → ZMod 2) → ℕ → ZMod 2 := fun e i ↦
    if h : i < s.length then e ⟨i, h⟩ else 0
  have hpad : ∀ e, pad e ∈ 𝒱 := fun e ↦ hfin _ ⟨s.length, fun i hi ↦ dite_eq_right (not_lt.mpr hi)⟩
  obtain ⟨N₁, hN₁⟩ := eventually_atTop.mp (eventually_all.mpr fun e ↦ hgood _ (hpad e))
  have hall : ∀ n ≥ max N₀ N₁, ∀ C : ℕ → ZMod 2, Good (f n) 3 (digits (d n) C) := by
    intro n hn C
    let S : ℕ → ZMod 2 := fun i ↦ s.getD i 0
    let E : ℕ → ZMod 2 := pad fun i ↦ C i
    have h1 := hs n ((le_max_left _ _).trans hn) S (starts_getD s)
    have h2 := hs n ((le_max_left _ _).trans hn) (S + (C - E)) fun i hi ↦ by
      simp [S, E, pad, hi]
    have h3 := hN₁ n ((le_max_right _ _).trans hn) fun i ↦ C i
    have h4 := (h1.add h2).add h3
    rw [← digits_add, ← digits_add] at h4
    have h5 : S + (S + (C - E)) + pad (fun i ↦ C i) = C := by
      funext i
      have h6 : S i + S i = 0 := CharTwo.add_self_eq_zero _
      change S i + (S i + (C i - E i)) + E i = C i
      rw [← add_assoc, h6]
      ring
    rwa [h5] at h4
  have hchar : ∀ n, ∃ c : Finset ℕ, max N₀ N₁ ≤ n → ∀ C : ℕ → ZMod 2,
      3 * #{r | f n (r + digits (d n) C) ≠ ∑ i ∈ c, C i + f n r} <
        Fintype.card (Fin (d n) → ZMod 2) := by
    intro n
    by_cases hn : max N₀ N₁ ≤ n
    · have hg : ∀ v, Good (f n) 3 v := by
        intro v
        have := hall n hn fun i ↦ if h : i < d n then v ⟨i, h⟩ else 0
        convert this using 1
        funext i
        simp [digits]
      obtain ⟨g, hg⟩ := exists_hom_of_good hg
      obtain ⟨c, hc⟩ := exists_finset_of_addMonoidHom g
      refine ⟨c.map Fin.valEmbedding, fun _ C ↦ ?_⟩
      have := hg (digits (d n) C)
      rw [hc] at this
      have hs : ∑ i ∈ c.map Fin.valEmbedding, C i = ∑ i ∈ c, digits (d n) C i := sum_map _ _ _
      rw [hs]
      convert this
    · exact ⟨∅, fun h ↦ absurd h hn⟩
  choose c hc using hchar
  exact ⟨_, c, fun n hn C ↦ hc n hn C⟩

end Uniform

/-! ### Points -/

/-- The terms of a sequence with even indices. -/
@[expose] def evens (C : ℕ → ZMod 2) : ℕ → ZMod 2 := fun i ↦ C (2 * i)

/-- The terms of a sequence with odd indices. -/
@[expose] def odds (C : ℕ → ZMod 2) : ℕ → ZMod 2 := fun i ↦ C (2 * i + 1)

/-- For some index from `N` on, the sum over the set `c n` does not respect the product of the two
halves of any sequence with the initial segment `t`. -/
@[expose] def NotProduct (c : ℕ → Finset ℕ) (N : ℕ) (t : List (ZMod 2)) : Prop :=
  ∃ n ≥ N, ∀ C, Starts t C →
    ∑ i ∈ c n, (evens C * odds C) i ≠ (∑ i ∈ c n, evens C i) * ∑ i ∈ c n, odds C i

/-- **Points from characters.** Let `Φ` be a map on a family of sequences which respects products
and the unit and which sends the finite sequences to finite sequences, all modulo finite sets.
Suppose that `Φ C n` is the sum of the digits of `C` over a finite set `c n`, for almost all `n`. If
the family meets the dense sets given by `NotProduct`, then almost all sets `c n` have exactly one
element. -/
theorem eventually_card_eq_one {𝒱 : Set (ℕ → ZMod 2)} {c : ℕ → Finset ℕ}
    (hV : MeetsDense 𝒱 (NotProduct c)) (hone : 1 ∈ 𝒱) (hsingle : ∀ m, Pi.single m 1 ∈ 𝒱)
    (heven : ∀ C ∈ 𝒱, evens C ∈ 𝒱) (hodd : ∀ C ∈ 𝒱, odds C ∈ 𝒱)
    (hmul : ∀ C ∈ 𝒱, ∀ D ∈ 𝒱, C * D ∈ 𝒱) (Φ : (ℕ → ZMod 2) → ℕ → ZMod 2)
    (hΦ : ∀ C ∈ 𝒱, ∀ᶠ n in atTop, Φ C n = ∑ i ∈ c n, C i)
    (hΦone : ∀ᶠ n in atTop, Φ 1 n = 1) (hΦsingle : ∀ m, ∀ᶠ n in atTop, Φ (Pi.single m 1) n = 0)
    (hΦmul : ∀ C ∈ 𝒱, ∀ D ∈ 𝒱, ∀ᶠ n in atTop, Φ (C * D) n = Φ C n * Φ D n) :
    ∀ᶠ n in atTop, #(c n) = 1 := by
  classical
  have hsum : ∀ (n : ℕ) (C : ℕ → ZMod 2) (a : ℕ), a ∈ c n →
      (∀ i ∈ c n, C i = if i = a then 1 else 0) → ∑ i ∈ c n, C i = 1 := by
    intro n C a ha h
    rw [sum_congr rfl h, sum_ite_eq' (c n) a, ite_eq_left ha]
  have hne : ∀ᶠ n in atTop, (c n).Nonempty := by
    filter_upwards [hΦ 1 hone, hΦone] with n h1 h2
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    rw [h2, h, sum_empty] at h1
    exact one_ne_zero h1
  have hfar : ∀ k, ∀ᶠ n in atTop, ∀ m < k, m ∉ c n := by
    intro k
    have h1 : ∀ m ∈ range k, ∀ᶠ n in atTop, m ∉ c n := by
      intro m _
      filter_upwards [hΦ _ (hsingle m), hΦsingle m] with n h1 h2 hm
      rw [h2, hsum n _ m hm fun i _ ↦ Pi.single_apply m 1 i] at h1
      exact zero_ne_one h1
    filter_upwards [(eventually_all_finset (range k)).mpr h1] with n hn m hm
    exact hn m (mem_range.mpr hm)
  by_contra hcard
  rw [not_eventually] at hcard
  obtain ⟨C, hC, h⟩ := hV fun N s ↦ by
    obtain ⟨n, hn, hNn, hnn, hsn⟩ := (hcard.and_eventually
      ((eventually_ge_atTop N).and (hne.and (hfar s.length)))).exists
    obtain ⟨a, ha, b, hb, hab⟩ := one_lt_card.mp
      (lt_of_le_of_ne (card_pos.mpr hnn) (Ne.symm hn))
    let E : ℕ → ZMod 2 := fun i ↦
      if i < s.length then s.getD i 0 else if i = 2 * a ∨ i = 2 * b + 1 then 1 else 0
    have hsE : Starts s E := fun i hi ↦ ite_eq_left hi
    refine ⟨firstTerms (max s.length (2 * (c n).sup id + 2)) E, hsE.prefix (le_max_left _ _),
      n, hNn, fun D hD ↦ ?_⟩
    have hDE : ∀ i ∈ c n, evens D i = (if i = a then 1 else 0) ∧
        odds D i = if i = b then 1 else 0 := by
      intro i hi
      have h1 : i ≤ (c n).sup id := le_sup (f := id) hi
      have h2 : s.length ≤ i := not_lt.mp fun h ↦ hsn i h hi
      have h3 := starts_firstTerms.mp hD (2 * i) (lt_max_of_lt_right (by omega))
      have h4 := starts_firstTerms.mp hD (2 * i + 1) (lt_max_of_lt_right (by omega))
      constructor
      · change D (2 * i) = _
        rw [h3]
        simp only [E]
        rw [ite_eq_right (by omega)]
        exact if_congr (by omega) rfl rfl
      · change D (2 * i + 1) = _
        rw [h4]
        simp only [E]
        rw [ite_eq_right (by omega)]
        exact if_congr (by omega) rfl rfl
    rw [hsum n _ a ha fun i hi ↦ (hDE i hi).1, hsum n _ b hb fun i hi ↦ (hDE i hi).2,
      sum_eq_zero fun i hi ↦ ?_]
    · exact zero_ne_one.trans_eq (one_mul 1).symm
    · rw [Pi.mul_apply, (hDE i hi).1, (hDE i hi).2]
      by_cases hia : i = a
      · simp [hia, hab]
      · simp [hia]
  have h1 := heven C hC
  have h2 := hodd C hC
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((hΦ _ h1).and ((hΦ _ h2).and
    ((hΦ _ (hmul _ h1 _ h2)).and (hΦmul _ h1 _ h2))))
  obtain ⟨t, ht, n, hn, hb⟩ := h N
  obtain ⟨h3, h4, h5, h6⟩ := hN n hn
  exact hb C ht (by rw [← h3, ← h4, ← h5, h6])

end TopologyByExample.RandomAutomorphisms
