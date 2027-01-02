/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Events
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Decreasing sequences given by a new real

Consider an order on the natural numbers with requirements and with partly known entries. Suppose
that every requirement can be met below every number, and that every fresh entry splits. Then every
set `x` of natural numbers gives a decreasing sequence which meets all requirements, and `x` can be
computed from the order and the value of any fresh entry of the sequence. No genericity of `x` is
assumed.

At each step we choose two extensions which disagree about the first entries, and follow the
one given by the next digit of `x`. The value of a fresh entry, the order and a number of the
sequence together determine all later digits. The computation is definable in every transitive
model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel Forcing.FilterMiller RandomAutomorphisms

/-- Four relations between natural numbers. -/
structure Layout where
  /-- The first number extends the second one. -/
  le : Set (ℕ × ℕ)
  /-- The requirement in the first place is met. -/
  req : Set (ℕ × ℕ)
  /-- The entry in the second place is fresh. -/
  fresh : Set (ℕ × ℕ)
  /-- A digit of an entry is known: number, entry, place, digit. -/
  ev : Set (ℕ × ℕ × ℕ × ℕ)

namespace Layout

variable (L : Layout)

/-- Some digit of the entry is not known to any extension. -/
def Blocked (j b : ℕ) : Prop := ∃ n, ∀ b', (b', b) ∈ L.le → ∀ d, d < 2 → (b', j, n, d) ∉ L.ev

/-- Different digits of the entry are known to the two numbers. -/
def Clash (j b c : ℕ) : Prop :=
  ∃ n d e, d < 2 ∧ e < 2 ∧ d ≠ e ∧ (b, j, n, d) ∈ L.ev ∧ (c, j, n, e) ∈ L.ev

/-- The entry cannot have the same value for both numbers. -/
def Part (j b c : ℕ) : Prop := L.Clash j b c ∨ L.Blocked j b ∨ L.Blocked j c

/-- The pairs which may be used at a step. -/
def steps : Set ((ℕ × ℕ) × ℕ × ℕ) :=
  {p | (p.2.1, p.1.2) ∈ L.le ∧ (p.2.2, p.1.2) ∈ L.le ∧ (p.1.1, p.2.1) ∈ L.req ∧
    (p.1.1, p.2.2) ∈ L.req ∧ ∀ j, j < p.1.1 → (p.1.2, j) ∈ L.fresh → L.Part j p.2.1 p.2.2}

/-- The chosen pair of extensions. -/
def next (v : ℕ × ℕ) : ℕ × ℕ := least {q | (v, q) ∈ L.steps}

open Classical in
/-- The sequence given by a set of natural numbers. -/
def along (a : ℕ) (x : Set ℕ) (n : ℕ) : ℕ :=
  Nat.rec (motive := fun _ ↦ ℕ) a (fun k v ↦ if k ∈ x then (L.next (k, v)).2 else
    (L.next (k, v)).1) n

/-- The digits of an entry which are known along the sequence. -/
def known (a : ℕ) (x : Set ℕ) (j : ℕ) : Set (ℕ × ℕ) :=
  {p | p.2 < 2 ∧ ∃ m, (L.along a x m, j, p) ∈ L.ev}

/-- A number which may belong to the sequence, by the value of an entry. -/
def Fits (Y : Set (ℕ × ℕ)) (j b : ℕ) : Prop :=
  (∀ n d, d < 2 → (b, j, n, d) ∈ L.ev → (n, d) ∈ Y) ∧ ¬ L.Blocked j b

open Classical in
/-- The sequence from the place `k` on, computed from the value of an entry. -/
def back (Y : Set (ℕ × ℕ)) (j k a : ℕ) (l : ℕ) : ℕ :=
  Nat.rec (motive := fun _ ↦ ℕ) a (fun i v ↦ if L.Fits Y j (L.next (k + i, v)).2 then
    (L.next (k + i, v)).2 else (L.next (k + i, v)).1) l

/-- The set of natural numbers computed from the value of an entry, a place, the number at this
place and the finitely many earlier members. -/
def recover (Y : Set (ℕ × ℕ)) (j k a : ℕ) (F : Finset ℕ) : Set ℕ :=
  {i | i ∈ F ∨ ∃ l, L.Fits Y j (L.next (k + l, L.back Y j k a l)).2 ∧ i = k + l}

end Layout

/-- An order with requirements and with partly known entries on the natural numbers. -/
structure Scheme extends Layout where
  refl : ∀ a, (a, a) ∈ le
  trans : ∀ a b c, (a, b) ∈ le → (b, c) ∈ le → (a, c) ∈ le
  fresh_mono : ∀ a b j, (a, b) ∈ le → (b, j) ∈ fresh → (a, j) ∈ fresh
  ev_mono : ∀ a b p, (a, b) ∈ le → (b, p) ∈ ev → (a, p) ∈ ev
  meet : ∀ n a, ∃ b, (b, a) ∈ le ∧ (n, b) ∈ req
  req_mono : ∀ n a b, (a, b) ∈ le → (n, b) ∈ req → (n, a) ∈ req
  split : ∀ a j, (a, j) ∈ fresh → ∃ b c, (b, a) ∈ le ∧ (c, a) ∈ le ∧
    ∃ n d e, d < 2 ∧ e < 2 ∧ d ≠ e ∧ (b, j, n, d) ∈ ev ∧ (c, j, n, e) ∈ ev

namespace Scheme

variable (S : Scheme)

variable {S} {a b c b' c' j m n : ℕ}

theorem blocked_mono (h : S.Blocked j b) (hb : (b', b) ∈ S.le) : S.Blocked j b' :=
  h.imp fun _ h a ha ↦ h a (S.trans _ _ _ ha hb)

theorem part_mono (h : S.Part j b c) (hb : (b', b) ∈ S.le) (hc : (c', c) ∈ S.le) :
    S.Part j b' c' := by
  rcases h with ⟨n, d, e, hd, he, hne, h, h'⟩ | h | h
  · exact .inl ⟨n, d, e, hd, he, hne, S.ev_mono _ _ _ hb h, S.ev_mono _ _ _ hc h'⟩
  exacts [.inr (.inl (blocked_mono h hb)), .inr (.inr (blocked_mono h hc))]

/-- Two extensions which differ at finitely many fresh entries. -/
theorem exists_part (S : Scheme) (a m : ℕ) : ∃ b c, (b, a) ∈ S.le ∧ (c, a) ∈ S.le ∧
    ∀ j < m, (a, j) ∈ S.fresh → S.Part j b c := by
  induction m with
  | zero => exact ⟨a, a, S.refl a, S.refl a, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ m ih =>
    obtain ⟨b, c, hb, hc, h⟩ := ih
    suffices H : ∃ b' c', (b', b) ∈ S.le ∧ (c', c) ∈ S.le ∧ ((a, m) ∈ S.fresh → S.Part m b' c') by
      obtain ⟨b', c', hb', hc', h'⟩ := H
      refine ⟨b', c', S.trans _ _ _ hb' hb, S.trans _ _ _ hc' hc, fun j hj hf ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
      exacts [part_mono (h j hj hf) hb' hc', h' hf]
    by_cases hf : (a, m) ∈ S.fresh
    swap
    · exact ⟨b, c, S.refl b, S.refl c, fun h ↦ (hf h).elim⟩
    obtain ⟨b₀, b₁, h₀, h₁, n, d, e, hd, he, hne, hbd, hbe⟩ :=
      S.split b m (S.fresh_mono _ _ _ hb hf)
    by_cases hB : S.Blocked m c
    · exact ⟨b, c, S.refl b, S.refl c, fun _ ↦ .inr (.inr hB)⟩
    unfold Layout.Blocked at hB
    push Not at hB
    obtain ⟨c', hc', k, hk, hck⟩ := hB n
    by_cases hkd : d = k
    · exact ⟨b₁, c', h₁, hc', fun _ ↦ .inl ⟨n, e, k, he, hk, hkd ▸ hne.symm, hbe, hck⟩⟩
    exact ⟨b₀, c', h₀, hc', fun _ ↦ .inl ⟨n, d, k, hd, hk, hkd, hbd, hck⟩⟩

theorem next_mem (S : Scheme) (v : ℕ × ℕ) : (v, S.next v) ∈ S.steps := by
  refine least_mem (S := {q | (v, q) ∈ S.steps}) ?_
  obtain ⟨b, c, hb, hc, h⟩ := S.exists_part v.2 v.1
  obtain ⟨b', hb', hbn⟩ := S.meet v.1 b
  obtain ⟨c', hc', hcn⟩ := S.meet v.1 c
  exact ⟨(b', c'), S.trans _ _ _ hb' hb, S.trans _ _ _ hc' hc, hbn, hcn,
    fun j hj hf ↦ part_mono (h j hj hf) hb' hc'⟩

theorem along_zero (a : ℕ) (x : Set ℕ) : S.along a x 0 = a := rfl

open Classical in
theorem along_succ (a : ℕ) (x : Set ℕ) (n : ℕ) : S.along a x (n + 1) =
    if n ∈ x then (S.next (n, S.along a x n)).2 else (S.next (n, S.along a x n)).1 := rfl

theorem along_step (a : ℕ) (x : Set ℕ) (n : ℕ) :
    (S.along a x (n + 1), S.along a x n) ∈ S.le ∧ (n, S.along a x (n + 1)) ∈ S.req := by
  obtain ⟨h1, h2, h3, h4, -⟩ := S.next_mem (n, S.along a x n)
  rw [along_succ]
  split_ifs
  exacts [⟨h2, h4⟩, ⟨h1, h3⟩]

theorem along_anti (a : ℕ) (x : Set ℕ) (h : m ≤ n) :
    (S.along a x n, S.along a x m) ∈ S.le := by
  induction n, h using Nat.le_induction with
  | base => exact S.refl _
  | succ n _ ih => exact S.trans _ _ _ (along_step a x n).1 ih

/-- The entry has a digit at each place, and no place has two digits. -/
def Total (Y : Set (ℕ × ℕ)) : Prop :=
  (∀ n, ∃ d, (n, d) ∈ Y) ∧ ∀ n d e, (n, d) ∈ Y → (n, e) ∈ Y → d = e

theorem fits_along (x : Set ℕ) (hY : Total (S.known a x j)) (n : ℕ) :
    S.Fits (S.known a x j) j (S.along a x n) := by
  refine ⟨fun k d hd h ↦ ⟨hd, n, h⟩, fun ⟨k, hk⟩ ↦ ?_⟩
  obtain ⟨d, hd, m, hm⟩ := hY.1 k
  exact hk _ (along_anti a x (le_max_right m n)) d hd
    (S.ev_mono _ _ _ (along_anti a x (le_max_left m n)) hm)

/-- The value of a fresh entry determines the next digit. -/
theorem digit (x : Set ℕ) (hY : Total (S.known a x j)) (hj : j < n)
    (hf : (S.along a x n, j) ∈ S.fresh) :
    n ∈ x ↔ S.Fits (S.known a x j) j (S.next (n, S.along a x n)).2 := by
  have h := fits_along x hY (n + 1)
  rw [along_succ] at h
  by_cases hn : n ∈ x
  · rw [ite_eq_left hn] at h
    exact ⟨fun _ ↦ h, fun _ ↦ hn⟩
  rw [ite_eq_right hn] at h
  refine ⟨fun h ↦ (hn h).elim, fun h' ↦ ?_⟩
  obtain ⟨-, -, -, -, hp⟩ := S.next_mem (n, S.along a x n)
  rcases hp j hj hf with ⟨k, d, e, hd, he, hne, h1, h2⟩ | h1 | h1
  exacts [(hne (hY.2 k d e (h.1 k d hd h1) (h'.1 k e he h2))).elim, (h.2 h1).elim, (h'.2 h1).elim]

/-- **Fresh entries determine the set.** -/
theorem exists_recover (x : Set ℕ) (hm : (S.along a x m, j) ∈ S.fresh)
    (hY : Total (S.known a x j)) : ∃ k F, S.recover (S.known a x j) j k (S.along a x k) F = x := by
  classical
  let k := max m (j + 1)
  have hd (i : ℕ) : k + i ∈ x ↔
      S.Fits (S.known a x j) j (S.next (k + i, S.along a x (k + i))).2 :=
    digit x hY ((le_max_right m (j + 1)).trans (Nat.le_add_right _ _))
      (S.fresh_mono _ _ _ (along_anti a x ((le_max_left _ _).trans (Nat.le_add_right _ _))) hm)
  have hw (i : ℕ) : S.back (S.known a x j) j k (S.along a x k) i = S.along a x (k + i) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      change (if S.Fits (S.known a x j) j
          (S.next (k + i, S.back (S.known a x j) j k (S.along a x k) i)).2 then
        (S.next (k + i, S.back (S.known a x j) j k (S.along a x k) i)).2 else
        (S.next (k + i, S.back (S.known a x j) j k (S.along a x k) i)).1) = S.along a x (k + i + 1)
      rw [ih, along_succ]
      exact ite_congr (propext (hd i).symm) (fun _ ↦ rfl) fun _ ↦ rfl
  refine ⟨k, (Finset.range k).filter (· ∈ x), Set.ext fun i ↦ ⟨?_, fun hi ↦ ?_⟩⟩
  · rintro (hi | ⟨l, hl, rfl⟩)
    · exact (Finset.mem_filter.1 hi).2
    rw [hw] at hl
    exact (hd l).2 hl
  rcases lt_or_ge i k with hik | hik
  · exact .inl (Finset.mem_filter.2 ⟨Finset.mem_range.2 hik, hi⟩)
  refine .inr ⟨i - k, ?_, by omega⟩
  rw [hw]
  exact (hd _).1 (by rwa [Nat.add_sub_cancel' hik])

assert_standard_axioms exists_recover

end Scheme

/-! ### Definability -/

namespace Layout

/-- The relations are definable in the model from parameters. -/
structure In (N : Set ZFSet.{u}) (L : (ℕ → ZFSet.{u}) → Layout) : Prop where
  le : STerm N fun ρ ↦ (L ρ).le
  req : STerm N fun ρ ↦ (L ρ).req
  fresh : STerm N fun ρ ↦ (L ρ).fresh
  ev : STerm N fun ρ ↦ (L ρ).ev

variable {N : Set ZFSet.{u}} [TransitiveModel N] {L : (ℕ → ZFSet.{u}) → Layout}

private theorem var (α : Type) [Coded α] (i : ℕ) :
    Term N (fun ρ : ℕ → ZFSet.{u} ↦ de α (ρ i)) := .ofDef (.var i)

theorem In.blocked (h : In N L) : STerm N fun ρ ↦ {p : ℕ × ℕ | (L ρ).Blocked p.1 p.2} :=
  .setOf (ex_coded (all_coded (.imp
    (Term.mem (.prodMk (var ℕ 0) (var (ℕ × ℕ) 2).snd) h.le.shift.shift.shift)
    (all_coded (.imp (Term.lt (var ℕ 0) (.const 2))
      (Term.mem (.prodMk (var ℕ 1) (.prodMk (var (ℕ × ℕ) 3).fst (.prodMk (var ℕ 2) (var ℕ 0))))
        h.ev.shift.shift.shift.shift).not)))))

theorem In.clash (h : In N L) :
    STerm N fun ρ ↦ {p : ℕ × ℕ × ℕ | (L ρ).Clash p.1 p.2.1 p.2.2} := by
  have hp : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 3)) := var _ 3
  have hn : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 2)) := var _ 2
  have hd : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 1)) := var _ 1
  have he : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := var _ 0
  have h1 := h.ev.shift.shift.shift.shift
  have h2 := (Term.mem (.prodMk hp.snd.fst (.prodMk hp.fst (.prodMk hn hd))) h1).and
    (Term.mem (.prodMk hp.snd.snd (.prodMk hp.fst (.prodMk hn he))) h1)
  exact .setOf (ex_coded (ex_coded (ex_coded ((Term.lt hd (.const 2)).and
    ((Term.lt he (.const 2)).and ((Term.eq hd he).not.and h2))))))

theorem In.part (h : In N L) :
    STerm N fun ρ ↦ {p : ℕ × ℕ × ℕ | (L ρ).Part p.1 p.2.1 p.2.2} := by
  have hp : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := var _ 0
  exact .setOf ((Term.mem hp h.clash.shift).or
    ((Term.mem (.prodMk hp.fst hp.snd.fst) h.blocked.shift).or
      (Term.mem (.prodMk hp.fst hp.snd.snd) h.blocked.shift)))

theorem In.steps (h : In N L) : STerm N fun ρ ↦ (L ρ).steps := by
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ((ℕ × ℕ) × ℕ × ℕ) (ρ 0)) := var _ 0
  have hp : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ((ℕ × ℕ) × ℕ × ℕ) (ρ 1)) := var _ 1
  have hj : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := var _ 0
  have h1 := h.le.shift
  have h2 := h.req.shift
  exact .setOf (.and (Term.mem (.prodMk hv.snd.fst hv.fst.snd) h1)
    (.and (Term.mem (.prodMk hv.snd.snd hv.fst.snd) h1)
      (.and (Term.mem (.prodMk hv.fst.fst hv.snd.fst) h2)
        (.and (Term.mem (.prodMk hv.fst.fst hv.snd.snd) h2)
          (all_coded (.imp (Term.lt hj hp.fst.fst) (.imp
            (Term.mem (.prodMk hp.fst.snd hj) h.fresh.shift.shift)
              (Term.mem (.prodMk hj hp.snd) h.part.shift.shift))))))))

theorem In.next (h : In N L) {v : (ℕ → ZFSet.{u}) → ℕ × ℕ} (hv : Term N v) :
    Term N fun ρ ↦ (L ρ).next (v ρ) :=
  Term.least (.setOf (Term.mem (.prodMk hv.shift (var _ 0)) h.steps.shift))

theorem In.along (h : In N L) {a n : (ℕ → ZFSet.{u}) → ℕ} {x : (ℕ → ZFSet.{u}) → Set ℕ}
    (ha : Term N a) (hx : STerm N x) (hn : Term N n) :
    Term N fun ρ ↦ (L ρ).along (a ρ) (x ρ) (n ρ) := by
  classical
  have h1 : In N fun ρ ↦ L fun n ↦ ρ (n + 2) :=
    ⟨h.le.shift.shift, h.req.shift.shift, h.fresh.shift.shift, h.ev.shift.shift⟩
  have h2 := h1.next (.prodMk (var ℕ 0) (var ℕ 1))
  exact Term.natRec (s := fun k v ρ ↦ if k ∈ x ρ then ((L ρ).next (k, v)).2 else
    ((L ρ).next (k, v)).1) ha (.ite (Term.mem (var ℕ 0) hx.shift.shift) h2.snd h2.fst) hn

theorem In.fits (h : In N L) {Y : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} {j b : (ℕ → ZFSet.{u}) → ℕ}
    (hY : STerm N Y) (hj : Term N j) (hb : Term N b) :
    DefinablePred N fun ρ ↦ (L ρ).Fits (Y ρ) (j ρ) (b ρ) := by
  refine .and (all_coded (all_coded (.imp (Term.lt (var ℕ 0) (.const 2)) (.imp (Term.mem
    (.prodMk hb.shift.shift (.prodMk hj.shift.shift (.prodMk (var ℕ 1) (var ℕ 0))))
      h.ev.shift.shift) (Term.mem (.prodMk (var ℕ 1) (var ℕ 0)) hY.shift.shift))))) ?_
  exact (Term.mem (.prodMk hj hb) h.blocked).not

theorem In.back (h : In N L) {Y : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)}
    {j k a l : (ℕ → ZFSet.{u}) → ℕ} (hY : STerm N Y) (hj : Term N j) (hk : Term N k)
    (ha : Term N a) (hl : Term N l) :
    Term N fun ρ ↦ (L ρ).back (Y ρ) (j ρ) (k ρ) (a ρ) (l ρ) := by
  classical
  have h1 : In N fun ρ ↦ L fun n ↦ ρ (n + 2) :=
    ⟨h.le.shift.shift, h.req.shift.shift, h.fresh.shift.shift, h.ev.shift.shift⟩
  have h2 := h1.next (.prodMk (.add hk.shift.shift (var ℕ 0)) (var ℕ 1))
  exact Term.natRec (s := fun i v ρ ↦ if (L ρ).Fits (Y ρ) (j ρ) ((L ρ).next (k ρ + i, v)).2 then
    ((L ρ).next (k ρ + i, v)).2 else ((L ρ).next (k ρ + i, v)).1) ha
      (.ite (h1.fits hY.shift.shift hj.shift.shift h2.snd) h2.snd h2.fst) hl

/-- **The computation is definable.** -/
theorem In.recover (h : In N L) {Y : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)}
    {j k a : (ℕ → ZFSet.{u}) → ℕ} {F : (ℕ → ZFSet.{u}) → Finset ℕ} (hY : STerm N Y)
    (hj : Term N j) (hk : Term N k) (ha : Term N a) (hF : Term N F) :
    STerm N fun ρ ↦ (L ρ).recover (Y ρ) (j ρ) (k ρ) (a ρ) (F ρ) := by
  have h1 : In N fun ρ ↦ L fun n ↦ ρ (n + 2) :=
    ⟨h.le.shift.shift, h.req.shift.shift, h.fresh.shift.shift, h.ev.shift.shift⟩
  have hk' := Term.add hk.shift.shift (var ℕ 0)
  exact .setOf (.or (Term.finMem (var ℕ 0) hF.shift) (ex_coded (.and
    (h1.fits hY.shift.shift hj.shift.shift (h1.next (.prodMk hk' (h1.back hY.shift.shift
      hj.shift.shift hk.shift.shift ha.shift.shift (var ℕ 0)))).snd)
    (Term.eq (var ℕ 1) hk'))))

assert_standard_axioms In.recover

end Layout

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
