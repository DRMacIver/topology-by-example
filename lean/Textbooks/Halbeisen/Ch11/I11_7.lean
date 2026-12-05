/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.7: Ramsey ultrafilters and homogeneous colourings

The item says that, for a free ultrafilter `U`, three conditions are equivalent: (a) every colouring of the
pairs of naturals with two colours has a homogeneous set in `U`; (b) for every arity `n` and every number of
colours `r > 0`, every colouring of the `n`-element sets with `r` colours has a homogeneous set in `U`; (c)
for every countable sequence of arities and colour numbers, all positive, and every sequence of colourings of
those arities with those numbers of colours, some set in `U` is almost homogeneous for every colouring of the
sequence.

The statement is split into two equivalences: `(a) ↔ (b)` and `(b) ↔ (c)`, which together give the
three-way equivalence. The conditions are written out in the statements, with the book's quantifiers.
Each colouring is a total function on `Finset ℕ`, and only its values on the book's domain matter. The
book's homogeneous sets are infinite. The glossary predicate `IsHomogeneous` has no size condition, so the
infiniteness of the homogeneous set in `U` is stated explicitly as a conjunct of the conclusion. The
almost homogeneous condition of the glossary already includes infiniteness.

Each sequence of positive numbers in (c) is indexed by all naturals, so repeated values cover the book's
possibly finite sets of values. The case `n = 0` in (b) is covered as written, since `[H]^0` is always
monochromatic. No hypothesis is added. The freeness of `U` is the standing hypothesis of the item.

The proof of `(a) → (b)` is by induction on the arity. For a colouring of `(n+1)`-sets and each least element
`a`, the induction hypothesis gives a set in `U` on which the colouring of the `n`-sets above `a` is
constant. A pair colouring records whether the larger element of a pair lies in the set attached to the
smaller one; a homogeneous set in `U` for it has that property throughout. Then the colour of an
`(n+1)`-set is the colour attached to its least element, and one fibre of the resulting finite colouring
of the least elements lies in `U`. The proof of `(b) → (c)` chooses a homogeneous set in `U` for each
colouring, passes to decreasing finite intersections of these sets, and applies `(a)` to a pair colouring
built from them; the resulting set is almost contained in each chosen set. The implication `(c) → (b)`
follows by taking constant sequences, and the case `n = 0` is trivial.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A set in a free ultrafilter is infinite. -/
private lemma infinite_of_mem_free {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ} (hs : s ∈ U) :
    s.Infinite :=
  ((isFreeFilter_iff (U : Filter ℕ)).1 hU).1 s hs

/-- A free ultrafilter contains every set with finite complement. -/
private lemma mem_of_finite_compl {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : sᶜ.Finite) : s ∈ U :=
  ((isFreeFilter_iff (U : Filter ℕ)).1 hU).2 s hs

/-- The set of all naturals is homogeneous of arity `0`, since `[H]^0` consists of the empty set alone. -/
private lemma isHomogeneous_zero {κ : Type*} (π : Finset ℕ → κ) (H : Set ℕ) : IsHomogeneous π 0 H :=
  ⟨π ∅, fun x hx => by rw [Finset.card_eq_zero.1 hx.2]⟩

/-- A subset of a homogeneous set is homogeneous. -/
private lemma isHomogeneous_mono {κ : Type*} {π : Finset ℕ → κ} {n : ℕ} {H H' : Set ℕ}
    (h : IsHomogeneous π n H) (hsub : H' ⊆ H) : IsHomogeneous π n H' := by
  obtain ⟨c, hc⟩ := h
  exact ⟨c, fun x hx => hc x ⟨hx.1.trans hsub, hx.2⟩⟩

/-- A finite colouring of the naturals has a colour class in an ultrafilter. -/
private lemma exists_fiber_mem {κ : Type*} [Finite κ] (U : Ultrafilter ℕ) (f : ℕ → κ) :
    ∃ c, {m | f m = c} ∈ U := by
  by_contra h
  simp only [not_exists] at h
  have hall : (⋂ c, {m | f m = c}ᶜ) ∈ U :=
    (Filter.iInter_mem).2 fun c => (Ultrafilter.compl_mem_iff_notMem).2 (h c)
  have hempty : (⋂ c, {m | f m = c}ᶜ) = (∅ : Set ℕ) := by
    refine Set.eq_empty_iff_forall_notMem.2 fun m hm => ?_
    exact (Set.mem_iInter.1 hm (f m)) rfl
  rw [hempty] at hall
  exact U.empty_notMem hall

/-- The decreasing intersections `x 0 ∩ … ∩ x m` of a sequence of sets. -/
private def decrSeq (x : ℕ → Set ℕ) (m : ℕ) : Set ℕ :=
  ⋂ j ∈ Iic m, x j

private lemma decrSeq_mem {U : Ultrafilter ℕ} (x : ℕ → Set ℕ) (hx : ∀ j, x j ∈ U) (m : ℕ) :
    decrSeq x m ∈ U :=
  (Filter.biInter_mem (Set.finite_Iic m)).2 fun j _ => hx j

private lemma decrSeq_sub (x : ℕ → Set ℕ) {j m : ℕ} (h : j ≤ m) : decrSeq x m ⊆ x j :=
  Set.biInter_subset_of_mem (show j ∈ Iic m from h)

open scoped Classical in
/-- The colouring of finite sets used for pairs: a set gets colour `0` when every pair `a < b` inside it
has `b ∈ Z a`, and colour `1` otherwise. -/
private noncomputable def pairColour (Z : ℕ → Set ℕ) (s : Finset ℕ) : Fin 2 :=
  if ∀ a ∈ s, ∀ b ∈ s, a < b → b ∈ Z a then 0 else 1

private lemma pairColour_pair {Z : ℕ → Set ℕ} {a b : ℕ} (hab : a < b) :
    pairColour Z {a, b} = 0 ↔ b ∈ Z a := by
  unfold pairColour
  constructor
  · intro h
    split_ifs at h with hall
    · exact hall a (by simp) b (by simp) hab
    · exact absurd h (by decide)
  · intro hb
    have hcond : ∀ x ∈ ({a, b} : Finset ℕ), ∀ y ∈ ({a, b} : Finset ℕ), x < y → y ∈ Z x := by
      intro x hx y hy hxy
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx hy
      rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> first | exact hb | omega
    split_ifs
    · rfl

private lemma pair_mem_finSubsets {X : Set ℕ} {a b : ℕ} (ha : a ∈ X) (hb : b ∈ X) (hne : a ≠ b) :
    ({a, b} : Finset ℕ) ∈ finSubsets X 2 := by
  show (({a, b} : Finset ℕ) : Set ℕ) ⊆ X ∧ ({a, b} : Finset ℕ).card = 2
  refine ⟨?_, Finset.card_pair hne⟩
  simp only [Finset.coe_insert, Finset.coe_singleton, Set.insert_subset_iff, Set.singleton_subset_iff]
  exact ⟨ha, hb⟩

/-- For a homogeneous set `X` in a free ultrafilter for the pair colouring of `Z`, whose colour is `c`,
the larger element of any pair in `X` lies in the set `Z` attached to the smaller one. -/
private lemma pair_mem_of_homog {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {Z : ℕ → Set ℕ}
    (hZ : ∀ a, Z a ∈ U) {X : Set ℕ} (hXU : X ∈ U) {c : Fin 2}
    (hc : ∀ x ∈ finSubsets X 2, pairColour Z x = c) :
    ∀ a ∈ X, ∀ b ∈ X, a < b → b ∈ Z a := by
  intro a ha b hb hab
  obtain ⟨d, hd, had⟩ := (infinite_of_mem_free hU (Filter.inter_mem hXU (hZ a))).exists_gt a
  have h0 : c = 0 := by
    have h1 := hc {a, d} (pair_mem_finSubsets ha hd.1 (ne_of_lt had))
    rw [(pairColour_pair had).2 hd.2] at h1
    exact h1.symm
  have h2 := hc {a, b} (pair_mem_finSubsets ha hb (ne_of_lt hab))
  rw [h0] at h2
  exact (pairColour_pair hab).1 h2

/-- Halbeisen 11.7 (a) and (b)'s proof: (a) gives (b) for every arity, by induction on the arity. -/
private lemma homog_of_pairs {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hpair : ∀ π : Finset ℕ → Fin 2, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π 2 x) :
    ∀ n : ℕ, ∀ r : ℕ, 0 < r → ∀ π : Finset ℕ → Fin r, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π n x := by
  intro n
  induction n with
  | zero =>
    intro r _ π
    exact ⟨Set.univ, Filter.univ_mem, Set.infinite_univ, isHomogeneous_zero π _⟩
  | succ n ih =>
    intro r hr π
    have hA : ∀ a : ℕ, ∃ H ∈ U, H.Infinite ∧ IsHomogeneous (fun s => π (insert a s)) n H :=
      fun a => ih r hr (fun s => π (insert a s))
    choose H hHU _ hHhom using hA
    have hZ : ∀ a, (H a ∩ Ioi a) ∈ U := fun a =>
      Filter.inter_mem (hHU a) (mem_of_finite_compl hU (by rw [Set.compl_Ioi]; exact Set.finite_Iic a))
    obtain ⟨X, hXU, -, hXhom⟩ := hpair (pairColour (fun a => H a ∩ Ioi a))
    obtain ⟨c, hc⟩ := hXhom
    have hdiag := pair_mem_of_homog hU hZ hXU hc
    have hcol : ∀ a, ∃ c' : Fin r, ∀ s ∈ finSubsets (H a) n, π (insert a s) = c' :=
      fun a => hHhom a
    choose col hcol using hcol
    obtain ⟨c0, hC⟩ := exists_fiber_mem U col
    have hY : X ∩ {m | col m = c0} ∈ U := Filter.inter_mem hXU hC
    refine ⟨X ∩ {m | col m = c0}, hY, infinite_of_mem_free hU hY, c0, fun x hx => ?_⟩
    have hne : x.Nonempty := Finset.card_pos.1 (by rw [hx.2]; exact Nat.succ_pos n)
    obtain ⟨a, ha_def⟩ : ∃ a, a = x.min' hne := ⟨_, rfl⟩
    have ha : a ∈ x := by
      rw [ha_def]
      exact Finset.min'_mem x hne
    have haY := hx.1 ha
    have haX : a ∈ X := haY.1
    have hac : col a = c0 := haY.2
    have hs : (x.erase a).card = n := by
      simp [Finset.card_erase_of_mem ha, hx.2]
    have hsH : x.erase a ∈ finSubsets (H a) n := by
      refine ⟨fun b hb => ?_, hs⟩
      have hbx : b ∈ x := Finset.mem_of_mem_erase hb
      have hba : b ≠ a := Finset.ne_of_mem_erase hb
      have hle : a ≤ b := by
        rw [ha_def]
        exact Finset.min'_le x b hbx
      have hab : a < b := lt_of_le_of_ne hle (Ne.symm hba)
      have hbY := hx.1 hbx
      exact (hdiag a haX b hbY.1 hab).1
    have hfin : insert a (x.erase a) = x := Finset.insert_erase ha
    have hval : π (insert a (x.erase a)) = c0 := (hcol a _ hsH).trans hac
    rw [hfin] at hval
    exact hval

/-- Halbeisen 11.7 (a) and (b). For a free ultrafilter `U`, every colouring of the pairs with two colours has a
homogeneous set in `U` if and only if every colouring of the `n`-element sets with any positive number of
colours has a homogeneous set in `U`. -/
theorem free_ultrafilter_ramsey_iff_homogeneous_all_arities (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    (∀ π : Finset ℕ → Fin 2, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π 2 x) ↔
      ∀ n : ℕ, ∀ r : ℕ, 0 < r → ∀ π : Finset ℕ → Fin r, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π n x := by
  constructor
  · intro h
    exact homog_of_pairs hU h
  · intro h π
    exact h 2 2 two_pos π

/-- Halbeisen 11.7 (b) and (c). For a free ultrafilter `U`, the statement that every colouring of the `n`-element
sets with any positive number of colours has a homogeneous set in `U` holds if and only if, for all sequences of
positive arities and colour numbers and every sequence of colourings of those arities with those numbers of
colours, some set in `U` is almost homogeneous for every colouring of the sequence. -/
theorem free_ultrafilter_homogeneous_all_arities_iff_almost_homogeneous (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    (∀ n : ℕ, ∀ r : ℕ, 0 < r → ∀ π : Finset ℕ → Fin r, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous π n x) ↔
      ∀ r n : ℕ → ℕ, (∀ k, 0 < r k) → (∀ k, 0 < n k) →
        ∀ π : ∀ k, Finset ℕ → Fin (r k), ∃ x ∈ U, ∀ k, IsAlmostHomogeneous (π k) (n k) x := by
  constructor
  · intro hb r n hr hn π
    have hx : ∀ k, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous (π k) (n k) x :=
      fun k => hb (n k) (r k) (hr k) (π k)
    choose x hxU _ hxhom using hx
    have hdecr : ∀ j, decrSeq x j ∈ U := fun j => decrSeq_mem x hxU j
    obtain ⟨X, hXU, -, hXhom⟩ := hb 2 2 two_pos (pairColour (decrSeq x))
    obtain ⟨c, hc⟩ := hXhom
    have hdiag := pair_mem_of_homog hU hdecr hXU hc
    have hXinf := infinite_of_mem_free hU hXU
    refine ⟨X, hXU, fun k => ?_⟩
    obtain ⟨a, haX, hka⟩ : ∃ a ∈ X, k < a := hXinf.exists_gt k
    have hfin : (X \ x k).Finite := by
      refine (Set.finite_Iic a).subset ?_
      intro b hb
      rcases le_or_gt b a with hle | hlt
      · exact Set.mem_Iic.2 hle
      · exfalso
        have hbZ : b ∈ decrSeq x a := hdiag a haX b hb.1 hlt
        exact hb.2 (decrSeq_sub x hka.le hbZ)
    refine ⟨hXinf, X \ x k, hfin, isHomogeneous_mono (hxhom k) ?_⟩
    intro b hb
    by_contra h
    exact hb.2 ⟨hb.1, h⟩
  · intro hc n r hr π
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · exact ⟨Set.univ, Filter.univ_mem, Set.infinite_univ, isHomogeneous_zero π _⟩
    · obtain ⟨x, hxU, hx⟩ := hc (fun _ => r) (fun _ => n) (fun _ => hr) (fun _ => hn) (fun _ => π)
      obtain ⟨-, K, hK, hhom⟩ := hx 0
      have hKU : Kᶜ ∈ U := mem_of_finite_compl hU (by rw [compl_compl]; exact hK)
      have hmem : x \ K ∈ U := Filter.inter_mem hxU hKU
      exact ⟨x \ K, hmem, infinite_of_mem_free hU hmem, hhom⟩

end Halbeisen
