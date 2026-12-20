/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SparseTwin033
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A strategically Rothberger product with no two-Markov Menger strategy

In the product of the fortissimo spaces on the first two uncountable cardinals,
the second player can cover the corner and then handle the countably many
exceptional fibres. With two-cover memory even finite selections fail.
Alternating covers by rows and columns allow a fixed pair to escape every reply.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.FortissimoProduct

open CoverGames FortissimoCardinalities

/-- The product of the fortissimo spaces on the first two uncountable cardinals. -/
abbrev Space := Fortissimo OmegaOne × Fortissimo AlephTwo

private abbrev Columns := {B : Set AlephTwo // B.Countable}

private def forced (f : OmegaOne → Set OmegaOne) : Set OmegaOne :=
  {x | ∀ a, x ≤ a → x ∈ f a}

private theorem finite_forced (f : OmegaOne → Set OmegaOne) (hf : ∀ a, (f a).Finite) :
    (forced f).Finite := by
  by_contra h
  obtain ⟨T, ht, hc, hi⟩ := (show (forced f).Infinite from h).exists_subset_countable_infinite
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hc
  exact hi ((hf a).subset fun x hx ↦ ht hx a (ha hx))

private def blocked (S : Columns → Set OmegaOne) (H : OmegaOne → Columns → Set AlephTwo)
    (x a : OmegaOne) : Set AlephTwo :=
  {y | ∀ B : Columns, y ∈ B.val → x ∉ S B → y ∈ H a B}

private theorem finite_exceptions (S : Columns → Set OmegaOne)
    (H : OmegaOne → Columns → Set AlephTwo)
    (hs : ∀ B, (S B).Finite) (hh : ∀ a B, (H a B).Finite) :
    {x | ∃ a, (blocked S H x a).Infinite}.Finite := by
  classical
  by_contra h
  obtain ⟨T, ht, hc, hi⟩ :=
    (show {x | ∃ a, (blocked S H x a).Infinite}.Infinite from h).exists_subset_countable_infinite
  have : Countable T := hc.to_subtype
  choose a ha using fun x : T ↦ ht x.property
  choose Y hy hyc hyi using fun x ↦ (ha x).exists_subset_countable_infinite
  let B : Columns := ⟨⋃ x, Y x, countable_iUnion hyc⟩
  apply hi
  refine (hs B).subset fun x hx ↦ ?_
  by_contra hxB
  let i : T := ⟨x, hx⟩
  exact hyi i ((hh (a i) B).subset fun y h ↦ hy i h B (mem_iUnion.mpr ⟨i, h⟩) hxB)

open Cardinal in
private theorem outside (D : ℕ → OmegaOne → Set AlephTwo) (hd : ∀ n a, (D n a).Finite) :
    ∃ y, ∀ n a, y ∉ D n a := by
  let C (a : OmegaOne) := ⋃ n, D n a
  have hc (a) : (C a).Countable := countable_iUnion fun n ↦ (hd n a).countable
  have hcard : #OmegaOne = ℵ₁ := by
    change #AlephOne = ℵ₁
    rw [mk_toType, Ordinal.card_omega]
  have hsmall : #(⋃ a, C a) ≤ ℵ₁ := by
    refine (mk_iUnion_le C).trans ?_
    rw [hcard]
    have hle : (⨆ a, #(C a)) ≤ ℵ₁ := ciSup_le fun a ↦
      (le_aleph0_iff_set_countable.mpr (hc a)).trans aleph0_lt_aleph_one.le
    exact (mul_le_mul' le_rfl hle).trans_eq (mul_eq_self aleph0_lt_aleph_one.le)
  by_contra! h
  have hall : (⋃ a, C a) = Set.univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨n, a, ha⟩ := h y
    exact mem_iUnion.mpr ⟨a, mem_iUnion.mpr ⟨n, ha⟩⟩
  rw [hall, mk_univ] at hsmall
  change #(Ordinal.omega (2 : Ordinal.{0})).ToType ≤ aleph 1 at hsmall
  rw [mk_toType, Ordinal.card_omega, aleph_le_aleph] at hsmall
  exact (show (1 : Ordinal.{0}) < 2 by norm_num).not_ge hsmall

private def emptyColumns : Columns := ⟨∅, countable_empty⟩

private theorem escape (E : ℕ → Columns → OmegaOne → Set OmegaOne)
    (H : ℕ → OmegaOne → Columns → Set AlephTwo)
    (he : ∀ n B a, (E n B a).Finite) (hh : ∀ n a B, (H n a B).Finite) :
    ∃ (x : OmegaOne) (y : AlephTwo) (a : ℕ → OmegaOne) (B : ℕ → Columns),
      x ∉ E 0 emptyColumns (a 0) ∧ ∀ n,
        x ≤ a n ∧ y ∈ (B n).val ∧ y ∉ H n (a n) (B n) ∧ x ∉ E (n + 1) (B n) (a (n + 1)) := by
  classical
  let S (n : ℕ) (B : Columns) := forced (E n B)
  have hs (n B) : (S n B).Finite := finite_forced _ (he n B)
  let D (n : ℕ) := blocked (S (n + 1)) (H n)
  have hd (n : ℕ) : {x | ∃ a, (D n x a).Infinite}.Finite :=
    finite_exceptions _ _ (hs _) (hh _)
  have hc := (hs 0 emptyColumns).countable.union (countable_iUnion fun n ↦ (hd n).countable)
  obtain ⟨w, hw⟩ := OmegaOne.bddAbove_of_countable hc
  obtain ⟨x, hx⟩ := exists_gt w
  have h0 : x ∉ S 0 emptyColumns := fun h ↦ hx.not_ge (hw (Or.inl h))
  have hr : x ∉ ⋃ n, {u | ∃ a, (D n u a).Infinite} := fun h ↦ hx.not_ge (hw (Or.inr h))
  obtain ⟨y, hy⟩ := outside (fun n ↦ D n x) (by
    intro n a
    by_contra h
    exact hr (mem_iUnion.mpr ⟨n, a, h⟩))
  have step (n : ℕ) (a : OmegaOne) : ∃ (B : Columns) (b : OmegaOne),
      y ∈ B.val ∧ y ∉ H n a B ∧ x ≤ b ∧ x ∉ E (n + 1) B b := by
    have h : ¬∀ B : Columns, y ∈ B.val → x ∉ S (n + 1) B → y ∈ H n a B := hy n a
    push Not at h
    obtain ⟨B, hB, hs', hh'⟩ := h
    change ¬∀ b, x ≤ b → x ∈ E (n + 1) B b at hs'
    push Not at hs'
    obtain ⟨b, hb, he'⟩ := hs'
    exact ⟨B, b, hB, hh', hb, he'⟩
  choose B b hB hH hb hE using step
  change ¬∀ a, x ≤ a → x ∈ E 0 emptyColumns a at h0
  push Not at h0
  obtain ⟨a0, ha0, he0⟩ := h0
  let a : ℕ → OmegaOne := Nat.rec a0 b
  refine ⟨x, y, a, fun n ↦ B n (a n), he0, fun n ↦
    ⟨?_, hB n _, hH n _, hE n _⟩⟩
  cases n with
  | zero => exact ha0
  | succ n => exact hb n (a n)

private def strip {T : Type} (p : Space → Fortissimo T) (x : T) :=
  p ⁻¹' {Fortissimo.some x}

private def moves {T : Type} (p : Space → Fortissimo T) (A : Set T) : Set (Set Space) :=
  insert (p ⁻¹' (Fortissimo.some '' A)ᶜ) (range (strip p))

private theorem legal_moves {T : Type} {p : Space → Fortissimo T} (hp : Continuous p)
    {A : Set T} (ha : A.Countable) : Legal .point (moves p A) := by
  refine ⟨insert_nonempty _ _, ?_, fun h ↦ (h rfl).elim, ?_⟩
  · rintro _ (rfl | ⟨x, rfl⟩)
    · exact (Fortissimo.isClosed_and_isDiscrete_of_countable ha).1.isOpen_compl.preimage hp
    exact (Fortissimo.isOpen_singleton_some x).preimage hp
  rintro _ ⟨z, rfl⟩
  by_cases h : p z ∈ Fortissimo.some '' A
  · obtain ⟨x, _, hx⟩ := h
    exact ⟨_, Or.inr (mem_range_self x), singleton_subset_iff.mpr hx.symm⟩
  exact ⟨_, mem_insert _ _, singleton_subset_iff.mpr h⟩

private theorem finite_selected {T : Type} {p : Space → Fortissimo T}
    (hp : Function.Surjective p) {V : Set (Set Space)} (hv : V.Finite) :
    (strip p ⁻¹' V).Finite := by
  refine hv.preimage (Function.Injective.injOn ?_)
  intro x y h
  obtain ⟨z, hz⟩ := hp (Fortissimo.some x)
  have h' : z ∈ strip p x := hz
  rw [h] at h'
  exact Fortissimo.some_injective (hz.symm.trans h')

private theorem selected {T : Type} {p : Space → Fortissimo T} {V : Set (Set Space)}
    {A : Set T} (hv : V ⊆ moves p A) (z : Space) {x : T} (hz : p z = Fortissimo.some x)
    (hx : x ∈ A) {u : Set Space} (hu : u ∈ V) (hzu : z ∈ u) : x ∈ strip p ⁻¹' V := by
  rcases hv hu with h | ⟨y, rfl⟩
  · rw [show u = _ from h] at hzu
    exact (hzu ⟨x, hx, hz.symm⟩).elim
  · have hxy : x = y := Fortissimo.some_injective (hz.symm.trans hzu)
    exact hxy.symm ▸ hu

private noncomputable def rows (a : OmegaOne) := moves Prod.fst (Iic a)

private def cols (B : Columns) := moves Prod.snd B.val

private theorem row_legal (a : OmegaOne) : Legal .point (rows a) :=
  legal_moves continuous_fst (OmegaOne.countable_Iic a)

private theorem col_legal (B : Columns) : Legal .point (cols B) :=
  legal_moves continuous_snd B.property

private def testPlay (n : ℕ) (P Q : Set (Set Space)) (i : ℕ) := if i < n then P else Q

private theorem test_legal {P Q : Set (Set Space)} (hP : Legal .point P)
    (hQ : Legal .point Q) (n i : ℕ) : Legal .point (testPlay n P Q i) := by
  unfold testPlay
  split <;> assumption

private noncomputable def alternate (a : ℕ → OmegaOne) (B : ℕ → Columns) (i : ℕ) :=
  if i % 2 = 0 then rows (a (i / 2)) else cols (B (i / 2))

private theorem even_move (a : ℕ → OmegaOne) (B : ℕ → Columns) (n : ℕ) :
    alternate a B (2 * n) = rows (a n) := by
  rw [alternate, ite_eq_left (by omega), show 2 * n / 2 = n by omega]

private theorem odd_move (a : ℕ → OmegaOne) (B : ℕ → Columns) (n : ℕ) :
    alternate a B (2 * n + 1) = cols (B n) := by
  rw [alternate, ite_eq_right (by omega), show (2 * n + 1) / 2 = n by omega]

private theorem cases_parity (i : ℕ) : ∃ n, i = 2 * n ∨ i = 2 * n + 1 :=
  ⟨i / 2, by omega⟩

/-- The second player cannot win the Menger game using only the inning number
and the latest two open covers. -/
theorem not_twoMarkov : ¬Wins .point .fin .two Space := by
  rintro ⟨F, agree, wins⟩
  let E (n : ℕ) (B : Columns) (a : OmegaOne) :=
    strip Prod.fst ⁻¹' F (testPlay (2 * n) (cols B) (rows a)) (2 * n)
  let H (n : ℕ) (a : OmegaOne) (B : Columns) :=
    strip Prod.snd ⁻¹' F (testPlay (2 * n + 1) (rows a) (cols B)) (2 * n + 1)
  have he (n B a) : (E n B a).Finite :=
    finite_selected (fun x ↦ ⟨(x, Fortissimo.point), rfl⟩)
      ((wins _ (test_legal (col_legal B) (row_legal a) _)).1 _).2
  have hh (n a B) : (H n a B).Finite :=
    finite_selected (fun y ↦ ⟨(Fortissimo.point, y), rfl⟩)
      ((wins _ (test_legal (row_legal a) (col_legal B) _)).1 _).2
  obtain ⟨x, y, a, B, h0, h⟩ := escape E H he hh
  let z : Space := (Fortissimo.some x, Fortissimo.some y)
  have hl (i : ℕ) : Legal .point (alternate a B i) := by
    unfold alternate
    split
    · exact row_legal _
    exact col_legal _
  obtain ⟨hs, hc⟩ := wins _ hl
  obtain ⟨u, hu, hz⟩ := hc {z} ⟨z, rfl⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hu
  have hpair (n : ℕ) (P Q : Set (Set Space)) (hQ : alternate a B n = Q)
      (hP : ∀ j, j + 1 = n → alternate a B j = P) :
      F (alternate a B) n = F (testPlay n P Q) n := by
    apply agree
    intro j hj
    rcases hj with rfl | hj
    · exact hQ.trans (ite_eq_right (lt_irrefl _)).symm
    exact (hP j hj).trans (ite_eq_left (by omega : j < n)).symm
  have hsub := (hs i).1
  obtain ⟨n, rfl | rfl⟩ := cases_parity i
  · rw [even_move] at hsub
    have hx := selected hsub z (x := x) rfl (h n).1 hi (hz (mem_singleton _))
    cases n with
    | zero =>
      rw [hpair _ (cols emptyColumns) _ (even_move a B 0) (by omega)] at hx
      exact h0 hx
    | succ n =>
      rw [hpair _ (cols (B n)) _ (even_move a B (n + 1)) (by
        intro j hj
        rw [show j = 2 * n + 1 by omega, odd_move])] at hx
      exact (h n).2.2.2 hx
  · rw [odd_move] at hsub
    have hy := selected hsub z (x := y) rfl (h n).2.1 hi (hz (mem_singleton _))
    rw [hpair _ (rows (a n)) _ (odd_move a B n) (by
      intro j hj
      rw [show j = 2 * n by omega, even_move])] at hy
    exact (h n).2.2.1 hy

private theorem countable_compl {T : Type} {U : Set (Fortissimo T)} (hu : IsOpen U)
    (hp : Fortissimo.point ∈ U) : Uᶜ.Countable := by
  refine ((Fortissimo.isOpen_iff.mp hu hp).image Fortissimo.some).mono ?_
  intro x hx
  cases x with
  | point => exact (hx hp).elim
  | coe y => exact ⟨y, hx, rfl⟩

private def corner : Space := (Fortissimo.point, Fortissimo.point)

private def same_fibre (e z : Space) :=
  e = (z.1, Fortissimo.point) ∨ e = (Fortissimo.point, z.2)

private theorem edges (U : Set Space) (hu : IsOpen U) (hp : corner ∈ U) :
    ∃ g : ℕ → Space, ∀ z ∉ U, ∃ i, same_fibre (g i) z := by
  obtain ⟨V, W, hv, hw, hpv, hpw, hs⟩ := isOpen_prod_iff.mp hu _ _ hp
  have h1 := (countable_compl hv hpv).image
    (fun x ↦ ((x, Fortissimo.point) : Space))
  have h2 := (countable_compl hw hpw).image
    (fun y ↦ ((Fortissimo.point, y) : Space))
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp (h1.union h2)
  refine ⟨g, fun z hz ↦ ?_⟩
  by_cases h : z.1 ∈ V
  · have hy : z.2 ∉ W := fun h' ↦ hz (hs ⟨h, h'⟩)
    obtain ⟨i, hi⟩ := hg (Or.inr ⟨z.2, hy, rfl⟩)
    exact ⟨i, Or.inr hi⟩
  obtain ⟨i, hi⟩ := hg (Or.inl ⟨z.1, h, rfl⟩)
  exact ⟨i, Or.inl hi⟩

private theorem leaves (e : Space) (U : Set Space) (hu : IsOpen U) (he : e ∈ U) :
    ∃ g : ℕ → Space, ∀ z, same_fibre e z → z ∉ U → ∃ i, g i = z := by
  obtain ⟨V, W, hv, hw, hev, hew, hs⟩ := isOpen_prod_iff.mp hu e.1 e.2 he
  have hc₁ : {z : Space | e = (z.1, Fortissimo.point) ∧ z ∉ U}.Countable := by
    by_cases hp : e.2 = Fortissimo.point
    · refine ((countable_compl hw (hp ▸ hew)).image (Prod.mk e.1)).mono ?_
      rintro ⟨x, y⟩ ⟨h, hy⟩
      have hx : e.1 = x := congrArg Prod.fst h
      exact ⟨y, fun h' ↦ hy (hs ⟨hx ▸ hev, h'⟩), Prod.ext hx rfl⟩
    exact countable_empty.mono fun _ h ↦ (hp (congrArg Prod.snd h.1)).elim
  have hc₂ : {z : Space | e = (Fortissimo.point, z.2) ∧ z ∉ U}.Countable := by
    by_cases hp : e.1 = Fortissimo.point
    · refine ((countable_compl hv (hp ▸ hev)).image (fun x ↦ (x, e.2))).mono ?_
      rintro ⟨x, y⟩ ⟨h, hx⟩
      have hy : e.2 = y := congrArg Prod.snd h
      exact ⟨x, fun h' ↦ hx (hs ⟨h', hy ▸ hew⟩), Prod.ext rfl hy⟩
    exact countable_empty.mono fun _ h ↦ (hp (congrArg Prod.fst h.1)).elim
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp (hc₁.union hc₂)
  refine ⟨g, fun z h hz ↦ hg ?_⟩
  exact h.imp (fun h ↦ ⟨h, hz⟩) (fun h ↦ ⟨h, hz⟩)

/-- The second player has a full-history winning Rothberger strategy. -/
theorem strategic : Wins .point .one .history Space := by
  classical
  choose! f hf hmem using CoverGames.pick (X := Space)
  choose! g hg using edges
  choose! r hr using leaves
  let edge (U : ℕ → Set (Set Space)) (i : ℕ) := g (f corner (U 0)) i
  let leaf (U : ℕ → Set (Set Space)) (i j : ℕ) :=
    r (edge U i) (f (edge U i) (U (2 * i + 1))) j
  let target (U : ℕ → Set (Set Space)) : ℕ → Space
    | 0 => corner
    | k + 1 => if k % 2 = 0 then edge U (k / 2)
      else leaf U (k / 2).unpair.1 (k / 2).unpair.2
  refine ⟨fun U n ↦ {f (target U n) (U n)}, ?_, fun U hu ↦ ?_⟩
  · intro U V n he
    have ht : target U n = target V n := by
      cases n with
      | zero => rfl
      | succ k =>
        have hp : 2 * (k / 2).unpair.1 + 1 ≤ k + 1 := by
          have := Nat.unpair_left_le (k / 2)
          omega
        simp only [target, leaf, edge, he 0 (Nat.zero_le _), he _ hp]
    simp only [ht, he n le_rfl]
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf _ _ (hu n)), _, rfl⟩, ?_⟩
  rintro _ ⟨z, rfl⟩
  suffices ∃ n, z ∈ f (target U n) (U n) by
    obtain ⟨n, hn⟩ := this
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩
  by_cases h0 : z ∈ f corner (U 0)
  · exact ⟨0, h0⟩
  have ho (x n) := (hu n).2.1 _ (hf x _ (hu n))
  obtain ⟨i, hi⟩ := hg _ (ho corner 0) (hmem _ _ (hu 0)) z h0
  have hi' : same_fibre (edge U i) z := hi
  by_cases h1 : z ∈ f (edge U i) (U (2 * i + 1))
  · refine ⟨2 * i + 1, ?_⟩
    simp only [target, show 2 * i % 2 = 0 by omega, ite_true,
      show 2 * i / 2 = i by omega]
    exact h1
  obtain ⟨j, hj⟩ := hr _ _ (ho (edge U i) (2 * i + 1)) (hmem _ _ (hu _)) z hi' h1
  have he : leaf U i j = z := hj
  let t := Nat.pair i j
  refine ⟨2 * t + 1 + 1, ?_⟩
  simp only [target, show (2 * t + 1) % 2 = 1 by omega, Nat.one_ne_zero, ite_false,
    show (2 * t + 1) / 2 = t by omega,
    show t.unpair = (i, j) from Nat.unpair_pair _ _, he]
  exact hmem _ _ (hu _)

end TopologyByExample.FortissimoProduct
