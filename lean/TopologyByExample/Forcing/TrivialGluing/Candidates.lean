/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Truth
public import TopologyByExample.Forcing.TrivialGluing.Model

/-!
# Countably many candidates for partial functions copying a generic real

Let `Q` be a poset in a countable transitive model `W`, let `x` be a name for a set of natural
numbers, and let the conditions be covered, up to density, by countably many sets `L n` in `W` such
that two conditions in `L n` never decide the membership of two different large numbers in `x` in
the same way: some generic filter contains both conditions and separates the two numbers. For Cohen
forcing `L n` consists of a single condition, and for random forcing of the conditions which fill
most of a given basic open set.

Let `e` be a name for a sequence of sets of natural numbers. Then there are countably many
one-to-one partial functions in `W`, forming a sequence in `W`, such that the following holds for
each generic filter and each one-to-one partial function `X` in `W`. If two terms of the sequence
`e` give a partial function with values in `{0, 1}` which copies `x` along `X`, and two terms of `e`
copy `x` along the inverse of `X`, then `X` is contained in one of the countably many partial
functions, up to a finite set.

* `MemRel`: the relation between conditions and the numbers which they force into a set.
* `Separates`: the property of the poset.
* `exists_candidates`: the countably many partial functions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.FilterMiller

variable {W : CTM.{u}} {Q : ForcingPoset W.carrier} {x e Ex Ee L p : ZFSet.{u}} {m : ℕ → ℕ}

/-- The set `E` in the model consists of the pairs of a condition and a number which it forces into
the set named by `x`. -/
structure MemRel (Q : ForcingPoset W.carrier) (x E : ZFSet.{u}) : Prop where
  mem : E ∈ W.carrier
  iff : ∀ p z, ZFSet.pair p z ∈ E ↔ p ∈ Q.P ∧ z ∈ ZFSet.omega ∧
    ∀ G, IsGeneric Q G → p ∈ G → z ∈ val G x
  truth : ∀ G, IsGeneric Q G → ∀ z ∈ ZFSet.omega, z ∈ val G x → ∃ p ∈ G, ZFSet.pair p z ∈ E

/-- The forcing relation for membership in a set of numbers is in the model. -/
theorem exists_memRel (hx : x ∈ W.carrier) (hn : IsName Q.P x) : ∃ E, MemRel Q x E := by
  obtain ⟨E, hE, h1, h2⟩ := exists_forcing_relation W Q
    (T := fun _ ρ ↦ ρ 0 ∈ ρ 2) (names := [x]) (consts := []) (Z := ZFSet.omega)
    (PureDelta0.mem 0 2).toPureFormula omega_mem (by simpa using ⟨hx, hn⟩) (by simp)
  exact ⟨E, hE, h1, fun G hG z hz h ↦ (h2 G hG z hz).mp h⟩

/-- Stronger conditions force more numbers into the set. -/
theorem MemRel.down {E q z : ZFSet.{u}} (hE : MemRel Q x E) (h : ZFSet.pair p z ∈ E)
    (hqp : Q.Le q p) : ZFSet.pair q z ∈ E := by
  obtain ⟨hp, hz, h⟩ := (hE.iff _ _).mp h
  exact (hE.iff _ _).mpr ⟨hqp.mem_left, hz, fun G hG hq ↦ h G hG (hG.upward hq hp hqp)⟩

/-- The condition `s` decides the relevant statements about `l` and `n` positively: `n` is in the
row `i` of `e`, and `n` is in the row `i'` of `e` if and only if `l` is in `x`. -/
@[expose] def Copy (Q : ForcingPoset W.carrier) (Ex Ee s : ZFSet.{u}) (i : ℕ × ℕ) (l n : ℕ) :
    Prop :=
  ZFSet.pair s (en (i.1, n)) ∈ Ee ∧ ((ZFSet.pair s (en (i.2, n)) ∈ Ee ∧ ZFSet.pair s (en l) ∈ Ex) ∨
    ∀ t ∈ Q.P, Q.Le t s → ZFSet.pair t (en (i.2, n)) ∉ Ee ∧ ZFSet.pair t (en l) ∉ Ex)

/-- The condition `p` forces that `n` is in the row `i` of `e`, and that `n` is in the row `i'` of
`e` if and only if `l` is in `x`. -/
@[expose] def Copies (Q : ForcingPoset W.carrier) (Ex Ee p : ZFSet.{u}) (i : ℕ × ℕ) (l n : ℕ) :
    Prop :=
  ∀ r ∈ Q.P, Q.Le r p → ∃ s ∈ Q.P, Q.Le s r ∧ Copy Q Ex Ee s i l n

section Definable

variable {i : (ℕ → ZFSet.{u}) → ℕ × ℕ} {l n : (ℕ → ZFSet.{u}) → ℕ}

/-- A definable property of the code of a definable element is definable. -/
theorem en_def {N : Set ZFSet.{u}} [TransitiveModel N] {α : Type} [Coded α]
    {t : (ℕ → ZFSet.{u}) → α} (ht : Term N t) {R : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hR : DefinablePred N (fun ρ ↦ R (ρ 0) fun n ↦ ρ (n + 1))) :
    DefinablePred N (fun ρ ↦ R (en (t ρ)) ρ) := by
  have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ y ∈ (ZFSet.omega : ZFSet.{u}),
      de α y = t ρ ∧ R y ρ) :=
    .bex_const trans omega_mem (.and ht hR)
  refine h2.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, en_mem_omega _, de_en _, h⟩⟩
  rintro ⟨y, hy, h3, h4⟩
  rwa [← h3, en_de hy]

/-- Membership of the pair of a set and the code of a definable element is definable. -/
theorem pair_en_def {N : Set ZFSet.{u}} [TransitiveModel N] {α : Type} [Coded α] {E : ZFSet.{u}}
    (hE : E ∈ N) (k : ℕ) {t : (ℕ → ZFSet.{u}) → α} (ht : Term N t) :
    DefinablePred N (fun ρ ↦ ZFSet.pair (ρ k) (en (t ρ)) ∈ E) :=
  en_def ht (R := fun y ρ ↦ ZFSet.pair (ρ k) y ∈ E)
    (((Delta0Pred.pair_mem_const trans nonempty hE (k + 1) 0).toDefinable).of_iff
      fun _ _ ↦ Iff.rfl)

private theorem copy_def (hx : Ex ∈ W.carrier) (he : Ee ∈ W.carrier) (k : ℕ)
    (hi : Term W.carrier i) (hl : Term W.carrier l) (hn : Term W.carrier n) :
    DefinablePred W.carrier (fun ρ ↦ Copy Q Ex Ee (ρ k) (i ρ) (l ρ) (n ρ)) := by
  have h1 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ Q.Le (ρ 0) (ρ (k + 1)) →
      ZFSet.pair (ρ 0) (en ((i fun n ↦ ρ (n + 1)).2, n fun n ↦ ρ (n + 1))) ∉ Ee ∧
        ZFSet.pair (ρ 0) (en (l fun n ↦ ρ (n + 1))) ∉ Ex) :=
    .imp (Q.delta0_le 0 (k + 1)).toDefinable
      (.and (.not (pair_en_def he 0 (.prodMk hi.shift.snd hn.shift)))
        (.not (pair_en_def hx 0 hl.shift)))
  exact .and (pair_en_def he k (.prodMk hi.fst hn))
    (.or (.and (pair_en_def he k (.prodMk hi.snd hn)) (pair_en_def hx k hl))
      (.ball_const trans Q.P_mem h1))

private theorem copies_def (hx : Ex ∈ W.carrier) (he : Ee ∈ W.carrier) (k : ℕ)
    (hi : Term W.carrier i) (hl : Term W.carrier l) (hn : Term W.carrier n) :
    DefinablePred W.carrier (fun ρ ↦ Copies Q Ex Ee (ρ k) (i ρ) (l ρ) (n ρ)) := by
  have h1 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ Q.Le (ρ 0) (ρ 1) ∧
      Copy Q Ex Ee (ρ 0) (i fun n ↦ ρ (n + 2)) (l fun n ↦ ρ (n + 2)) (n fun n ↦ ρ (n + 2))) :=
    .and (Q.delta0_le 0 1).toDefinable (copy_def hx he 0 hi.shift.shift hl.shift.shift
      hn.shift.shift)
  have h2 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ Q.Le (ρ 0) (ρ (k + 1)) →
      ∃ s ∈ Q.P, Q.Le s (ρ 0) ∧ Copy Q Ex Ee s (i fun n ↦ ρ (n + 1)) (l fun n ↦ ρ (n + 1))
        (n fun n ↦ ρ (n + 1))) :=
    .imp (Q.delta0_le 0 (k + 1)).toDefinable (.bex_const trans Q.P_mem h1)
  exact .ball_const trans Q.P_mem h2

end Definable

section Truth

variable {i : ℕ × ℕ} {l n : ℕ} {G : Set ZFSet.{u}}

/-- What a condition forces is true. -/
theorem Copies.eq (hx : MemRel Q x Ex) (he : MemRel Q e Ee) (hG : IsGeneric Q G) (hp : p ∈ G)
    (h : Copies Q Ex Ee p i l n) : (i.1, n) ∈ rd (ℕ × ℕ) (val G e) ∧
      ((i.2, n) ∈ rd (ℕ × ℕ) (val G e) ↔ l ∈ rd ℕ (val G x)) := by
  have hd : Definable1 W.carrier (fun s ↦ Copy Q Ex Ee s i l n) :=
    (copy_def hx.mem he.mem 0 (.const i) (.const l) (.const n)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨s, hs, ⟨h1, h2⟩, -⟩ := hG.meets_definable_denseBelow hp hd fun r hr hrp ↦ by
    obtain ⟨s, hs, hsr, h⟩ := h r hr hrp
    exact ⟨s, hs, hsr, h⟩
  refine ⟨((he.iff _ _).mp h1).2.2 G hG hs, ?_⟩
  rcases h2 with ⟨h2, h3⟩ | h2
  · exact iff_of_true (((he.iff _ _).mp h2).2.2 G hG hs) (((hx.iff _ _).mp h3).2.2 G hG hs)
  · refine iff_of_false (fun h3 ↦ ?_) fun h3 ↦ ?_
    · obtain ⟨r, hr, h4⟩ := he.truth G hG _ (en_mem_omega _) h3
      obtain ⟨t, ht, h5, h6⟩ := hG.directed hs hr
      exact (h2 t (hG.subset ht) h5).1 (he.down h4 h6)
    · obtain ⟨r, hr, h4⟩ := hx.truth G hG _ (en_mem_omega _) h3
      obtain ⟨t, ht, h5, h6⟩ := hG.directed hs hr
      exact (h2 t (hG.subset ht) h5).2 (hx.down h4 h6)

/-- If the statement is true, then it is forced below each condition of the filter. -/
private theorem exists_copy (hx : MemRel Q x Ex) (he : MemRel Q e Ee) (hG : IsGeneric Q G)
    (hp : p ∈ G) (h1 : (i.1, n) ∈ rd (ℕ × ℕ) (val G e))
    (h2 : (i.2, n) ∈ rd (ℕ × ℕ) (val G e) ↔ l ∈ rd ℕ (val G x)) :
    ∃ s ∈ G, Q.Le s p ∧ Copy Q Ex Ee s i l n := by
  obtain ⟨r, hr, h3⟩ := he.truth G hG _ (en_mem_omega _) h1
  obtain ⟨q, hq, hqp, hqr⟩ := hG.directed hp hr
  by_cases h : l ∈ rd ℕ (val G x)
  · obtain ⟨r₁, hr₁, h4⟩ := he.truth G hG _ (en_mem_omega _) (h2.mpr h)
    obtain ⟨r₂, hr₂, h5⟩ := hx.truth G hG _ (en_mem_omega _) h
    obtain ⟨s, hs, h6, h7⟩ := hG.directed hq hr₁
    obtain ⟨t, ht, h8, h9⟩ := hG.directed hs hr₂
    exact ⟨t, ht, (h8.trans h6).trans hqp, he.down h3 ((h8.trans h6).trans hqr),
      .inl ⟨he.down h4 (h8.trans h7), hx.down h5 h9⟩⟩
  -- some condition of the filter has no extension forcing one of the two memberships
  · let R (t : ZFSet.{u}) : Prop := ZFSet.pair t (en (i.2, n)) ∈ Ee ∨ ZFSet.pair t (en l) ∈ Ex
    have hR0 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ R (ρ 0)) :=
      .or (pair_en_def he.mem 0 (.const _)) (pair_en_def hx.mem 0 (.const _))
    have hR1 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ Q.Le (ρ 0) (ρ 1) → ¬ R (ρ 0)) :=
      .imp (Q.delta0_le 0 1).toDefinable hR0.not
    have hR2 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ R (ρ 0) ∨
        ∀ t ∈ Q.P, Q.Le t (ρ 0) → ¬ R t) := .or hR0 (.ball_const trans Q.P_mem hR1)
    obtain ⟨s, hs, h4, hsq⟩ := hG.meets_definable_denseBelow hq
      (Q := fun s ↦ R s ∨ ∀ t ∈ Q.P, Q.Le t s → ¬ R t) (hR2.of_iff fun _ _ ↦ Iff.rfl)
      fun r hr _ ↦ by
        by_cases h5 : ∃ t ∈ Q.P, Q.Le t r ∧ R t
        · obtain ⟨t, ht, h6, h7⟩ := h5
          exact ⟨t, ht, h6, .inl h7⟩
        · push Not at h5
          exact ⟨r, hr, .refl hr, .inr h5⟩
    rcases h4 with (h4 | h4) | h4
    · exact (h (h2.mp (((he.iff _ _).mp h4).2.2 G hG hs))).elim
    · exact (h (((hx.iff _ _).mp h4).2.2 G hG hs)).elim
    · exact ⟨s, hs, hsq.trans hqp, he.down h3 (hsq.trans hqr), .inr fun t ht hts ↦
        ⟨fun h5 ↦ h4 t ht hts (.inl h5), fun h5 ↦ h4 t ht hts (.inr h5)⟩⟩

/-- A true statement about all members of a set in the model is forced by one condition of the
generic filter. -/
theorem exists_copies (hx : MemRel Q x Ex) (he : MemRel Q e Ee) (hG : IsGeneric Q G)
    {X : Set (ℕ × ℕ)} (hX : Real W.carrier X)
    (h : ∀ q ∈ X, (i.1, q.2) ∈ rd (ℕ × ℕ) (val G e) ∧
      ((i.2, q.2) ∈ rd (ℕ × ℕ) (val G e) ↔ q.1 ∈ rd ℕ (val G x))) :
    ∃ p ∈ G, ∀ q ∈ X, Copies Q Ex Ee p i q.1 q.2 := by
  have hq : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have h1 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ q : ℕ × ℕ, q ∈ X → Copies Q Ex Ee (ρ 0) i q.1 q.2) :=
    all_coded (.imp (Term.mem hq (.const hX)) (copies_def hx.mem he.mem 1 (.const i) hq.fst hq.snd))
  have hq' : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 1)) := .ofDef (.var 1)
  have h2 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ Q.Le (ρ 0) (ρ 2) →
      ¬ Copy Q Ex Ee (ρ 0) i (de (ℕ × ℕ) (ρ 1)).1 (de (ℕ × ℕ) (ρ 1)).2) :=
    .imp (Q.delta0_le 0 2).toDefinable (copy_def hx.mem he.mem 0 (.const i) hq'.fst hq'.snd).not
  have h3 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ ∃ q : ℕ × ℕ, q ∈ X ∧
      ∀ s ∈ Q.P, Q.Le s (ρ 0) → ¬ Copy Q Ex Ee s i q.1 q.2) :=
    ex_coded (.and (Term.mem hq (.const hX)) (.ball_const trans Q.P_mem h2))
  obtain ⟨p, hp, h4 | ⟨q, hq, h4⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ (∀ q : ℕ × ℕ, q ∈ X → Copies Q Ex Ee p i q.1 q.2) ∨ ∃ q : ℕ × ℕ, q ∈ X ∧
      ∀ s ∈ Q.P, Q.Le s p → ¬ Copy Q Ex Ee s i q.1 q.2) ((h1.or h3).of_iff fun _ _ ↦ Iff.rfl)
    fun p hp _ ↦ by
      by_cases h5 : ∀ q : ℕ × ℕ, q ∈ X → Copies Q Ex Ee p i q.1 q.2
      · exact ⟨p, hp, .refl hp, .inl h5⟩
      · unfold Copies at h5
        push Not at h5
        obtain ⟨q, hq, r, hr, hrp, h5⟩ := h5
        exact ⟨r, hr, hrp, .inr ⟨q, hq, h5⟩⟩
  · exact ⟨p, hp, h4⟩
  · obtain ⟨s, hs, hsp, h5⟩ := exists_copy hx he hG hp (h q hq).1 (h q hq).2
    exact (h4 s (hG.subset hs) hsp h5).elim

end Truth

/-- The set `L` in the model is a sequence of sets of conditions whose union is dense. If `p` and
`q` belong to the term `n`, and `l` and `l'` are different numbers which are at least `m n`, then a
generic filter contains `p` and `q`, and the set named by `x` contains `l` and not `l'`. -/
structure Separates (Q : ForcingPoset W.carrier) (x L : ZFSet.{u}) (m : ℕ → ℕ) : Prop where
  name_mem : x ∈ W.carrier
  isName : IsName Q.P x
  mem : L ∈ W.carrier
  bound : Real W.carrier {q : ℕ × ℕ | q.2 = m q.1}
  dense : ∀ p ∈ Q.P, ∃ r ∈ Q.P, Q.Le r p ∧ ∃ n : ℕ, ZFSet.pair r (en n) ∈ L
  split : ∀ (n : ℕ) p q, p ∈ Q.P → q ∈ Q.P → ZFSet.pair p (en n) ∈ L → ZFSet.pair q (en n) ∈ L →
    ∀ l l' : ℕ, m n ≤ l → m n ≤ l' → l ≠ l' →
      ∃ G, IsGeneric Q G ∧ p ∈ G ∧ q ∈ G ∧ l ∈ rd ℕ (val G x) ∧ l' ∉ rd ℕ (val G x)

/-- The candidate with index `k`: the pairs of large numbers for which a condition in the term `k.1`
of `L` forces that the rows `k.2.1` of `e` copy the first number to the second one, and the rows
`k.2.2` the second number to the first one. -/
@[expose] def candidate (Q : ForcingPoset W.carrier) (L : ZFSet.{u}) (m : ℕ → ℕ) (Ex Ee : ZFSet.{u})
    (k : ℕ × (ℕ × ℕ) × ℕ × ℕ) : Set (ℕ × ℕ) :=
  {q | m k.1 ≤ q.1 ∧ m k.1 ≤ q.2 ∧ ∃ p ∈ Q.P, ZFSet.pair p (en k.1) ∈ L ∧
    Copies Q Ex Ee p k.2.1 q.1 q.2 ∧ Copies Q Ex Ee p k.2.2 q.2 q.1}

/-- Two conditions in one term of `L` do not force different numbers to be copied to one number. -/
private theorem copies_unique (hS : Separates Q x L m) (hx : MemRel Q x Ex) (he : MemRel Q e Ee)
    {a : ℕ} {q : ZFSet.{u}} (hp : p ∈ Q.P) (hq : q ∈ Q.P) (hpL : ZFSet.pair p (en a) ∈ L)
    (hqL : ZFSet.pair q (en a) ∈ L) {i : ℕ × ℕ} {l l' n : ℕ} (hl : m a ≤ l) (hl' : m a ≤ l')
    (h : Copies Q Ex Ee p i l n) (h' : Copies Q Ex Ee q i l' n) : l = l' := by
  by_contra hne
  obtain ⟨G, hG, hpG, hqG, h1, h2⟩ := hS.split a p q hp hq hpL hqL l l' hl hl' hne
  exact h2 ((h'.eq hx he hG hqG).2.mp ((h.eq hx he hG hpG).2.mpr h1))

/-- **Countably many candidates.** Let the poset `Q` in `W` have a sequence of sets of conditions
separating the numbers in the set named by `x`, and let `e` be a name for a sequence of sets of
numbers. Then there is a sequence in `W` of one-to-one partial functions such that each one-to-one
partial function `X` in `W` for which, for some generic filter, rows of `e` copy `x` along `X` and
along its inverse is contained in a term of the sequence up to a finite set. -/
theorem exists_candidates (hS : Separates Q x L m) (he : e ∈ W.carrier) (hen : IsName Q.P e) :
    ∃ h : ℕ → Set (ℕ × ℕ), Real W.carrier {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1} ∧
      (∀ k, PartialInj (h k)) ∧ ∀ G, IsGeneric Q G → ∀ X, Real W.carrier X → PartialInj X →
        (∃ i i' : ℕ, ∀ q ∈ X, (i, q.2) ∈ rd (ℕ × ℕ) (val G e) ∧
          ((i', q.2) ∈ rd (ℕ × ℕ) (val G e) ↔ q.1 ∈ rd ℕ (val G x))) →
        (∃ i i' : ℕ, ∀ q ∈ X, (i, q.1) ∈ rd (ℕ × ℕ) (val G e) ∧
          ((i', q.1) ∈ rd (ℕ × ℕ) (val G e) ↔ q.2 ∈ rd ℕ (val G x))) →
        ∃ k, (X \ h k).Finite := by
  obtain ⟨Ex, hEx⟩ := exists_memRel hS.name_mem hS.isName
  obtain ⟨Ee, hEe⟩ := exists_memRel he hen
  refine ⟨fun c ↦ candidate Q L m Ex Ee (Coded.dec c), ?_, fun c ↦ ?_, fun G hG X hX hXi h1 h2 ↦ ?_⟩
  · have hq : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    have hq' : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 1)) := .ofDef (.var 1)
    have hk : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦
      (Coded.dec (de (ℕ × ℕ × ℕ) (ρ 0)).1 : ℕ × (ℕ × ℕ) × ℕ × ℕ)) := .dec hq.fst
    have hk' : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦
      (Coded.dec (de (ℕ × ℕ × ℕ) (ρ 1)).1 : ℕ × (ℕ × ℕ) × ℕ × ℕ)) := .dec hq'.fst
    have hm := seq_def hS.bound hk.fst
    have h1 := (pair_en_def hS.mem 0 hk'.fst).and
      ((copies_def (Q := Q) hEx.mem hEe.mem 0 hk'.snd.fst hq'.snd.fst hq'.snd.snd).and
        (copies_def (Q := Q) hEx.mem hEe.mem 0 hk'.snd.snd hq'.snd.snd hq'.snd.fst))
    have h2 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦
        (de (ℕ × ℕ × ℕ) (ρ 0)).2 ∈ candidate Q L m Ex Ee (Coded.dec (de (ℕ × ℕ × ℕ) (ρ 0)).1)) :=
      .and (Term.le hm hq.snd.fst) (.and (Term.le hm hq.snd.snd) (.bex_const trans Q.P_mem h1))
    exact STerm.real (.setOf h2)
  · rintro ⟨l, j⟩ ⟨h1, h2, p, hp, hpL, h3, h4⟩ ⟨l', j'⟩ ⟨h1', h2', q, hq, hqL, h3', h4'⟩
    constructor
    · rintro (rfl : l = l')
      exact copies_unique hS hEx hEe hp hq hpL hqL h2 h2' h4 h4'
    · rintro (rfl : j = j')
      exact copies_unique hS hEx hEe hp hq hpL hqL h1 h1' h3 h3'
  · obtain ⟨i, i', h1⟩ := h1
    obtain ⟨j, j', h2⟩ := h2
    have hY : Real W.carrier {q : ℕ × ℕ | (q.2, q.1) ∈ X} := by
      have hq : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
      exact STerm.real (.setOf (Term.mem (.prodMk hq.snd hq.fst) (.const hX)))
    obtain ⟨p, hp, h3⟩ := exists_copies (i := (i, i')) hEx hEe hG hX h1
    obtain ⟨p', hp', h4⟩ := exists_copies (i := (j, j')) hEx hEe hG hY fun q hq ↦ h2 (q.2, q.1) hq
    obtain ⟨r, hr, hrp, hrp'⟩ := hG.directed hp hp'
    -- a condition of the filter in some term of `L`
    have hd : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦
        ∃ n : ℕ, ZFSet.pair (ρ 0) (en n) ∈ L) :=
      ex_coded (pair_en_def hS.mem 1 (.ofDef (.var 0)))
    obtain ⟨s, hs, ⟨n, hn⟩, hsr⟩ := hG.meets_definable_denseBelow hr
      (Q := fun s ↦ ∃ n : ℕ, ZFSet.pair s (en n) ∈ L) (hd.of_iff fun _ _ ↦ Iff.rfl)
      fun q hq _ ↦ hS.dense q hq
    refine ⟨Coded.enc (n, (i, i'), j, j'), ?_⟩
    simp only [Coded.dec_enc]
    have hf (f : ℕ × ℕ → ℕ) (hf : InjOn f X) : {q ∈ X | f q < m n}.Finite :=
      Finite.of_finite_image ((finite_Iio (m n)).subset (by rintro _ ⟨q, hq, rfl⟩; exact hq.2))
        (hf.mono fun q hq ↦ hq.1)
    refine ((hf Prod.fst fun q hq q' hq' h ↦ Prod.ext h ((hXi q hq q' hq').mp h)).union
      (hf Prod.snd fun q hq q' hq' h ↦ Prod.ext ((hXi q hq q' hq').mpr h) h)).subset ?_
    rintro ⟨l, a⟩ ⟨hq, hno⟩
    by_contra hlt
    simp only [mem_union, mem_ofPred_eq, not_or, not_and, not_lt] at hlt
    exact hno ⟨hlt.1 hq, hlt.2 hq, s, hG.subset hs, hn,
      fun t ht hts ↦ h3 (l, a) hq t ht (hts.trans (hsr.trans hrp)),
      fun t ht hts ↦ h4 (a, l) hq t ht (hts.trans (hsr.trans hrp'))⟩

end TopologyByExample.TrivialGluing
