/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Definability.Pure

/-!
# The ladder principle and its forcing statement as first-order sentences

The ladder principle speaks about a set `O`, whose elements serve both as tips and as heights,
and a set `Q` of quintuples `(b, a, β, k, n)`, read as follows: on the level `(β, k)` the tip `b`
is the element of depth `n` in the finite chain below the tip `a`. The principle says that the
sets of tips have partial selections of representatives, and that no choice of a level for each tip
is finite-to-one.

The forcing statement asserts the existence of a partial order and of a name for `Q` with the
density properties which make the ladder principle true in every generic extension. Both are
expressed by sentences of set theory.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.LadderCones

open Forcing PureDelta0

/-- Quintuples. -/
noncomputable abbrev tup (b a β k n : ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.pair b (ZFSet.pair a (ZFSet.pair β (ZFSet.pair k n)))

/-- Triples. -/
noncomputable abbrev trip (a β k : ZFSet.{0}) : ZFSet.{0} := ZFSet.pair a (ZFSet.pair β k)

/-- Five place relations on sets. -/
abbrev Rel : Type 1 := ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop

/-- The level `(β, k)` belongs to the ladder of `a`. -/
def OnLev (w : ZFSet.{0}) (R : Rel) (a β k : ZFSet.{0}) : Prop := ∃ n ∈ w, R a a β k n

/-- The element `a` has a ladder. -/
def IsTip (O w : ZFSet.{0}) (R : Rel) (a : ZFSet.{0}) : Prop :=
  ∃ β ∈ O, ∃ k ∈ w, OnLev w R a β k

/-- The chains below the tips on each level cohere. -/
def Coh (O w : ZFSet.{0}) (R : Rel) : Prop :=
  ∀ b ∈ O, ∀ a ∈ O, ∀ β ∈ O, ∀ k ∈ w, ∀ n ∈ w, R b a β k n →
    n ∈ k ∧ OnLev w R a β k ∧ R b b β k n ∧ (∀ b' ∈ O, R b' a β k n → b' = b) ∧
    ∀ c ∈ O, ∀ m ∈ w, (R c b β k m ↔ R c a β k m ∧ (m ∈ n ∨ m = n))

/-- Ladders meet each length bound once, and are unbounded. -/
def Lad (O w : ZFSet.{0}) (R : Rel) : Prop :=
  (∀ a ∈ O, ∀ β ∈ O, ∀ k ∈ w, ∀ β' ∈ O, OnLev w R a β k → OnLev w R a β' k → β' = β) ∧
  ∀ a ∈ O, IsTip O w R a → ∀ l ∈ w, ∃ β ∈ O, ∃ k ∈ w, l ∈ k ∧ OnLev w R a β k

/-- The function `F` selects representatives for the set `S`. -/
def Selects (O w Q S F : ZFSet.{0}) : Prop :=
  (∀ β ∈ O, ∀ k ∈ w, ∀ b ∈ O, ∀ b' ∈ O, trip β k b ∈ F → trip β k b' ∈ F → b' = b) ∧
  ∀ a ∈ O, ∃ l ∈ w, ∀ β ∈ O, ∀ k ∈ w, l ∈ k → OnLev w (fun b a β k n ↦ tup b a β k n ∈ Q) a β k →
    (a ∈ S → ∃ b ∈ O, b ∈ S ∧ trip β k b ∈ F ∧ ∃ n ∈ w, tup b a β k n ∈ Q) ∧
    (a ∉ S → ∀ b ∈ O, trip β k b ∉ F)

/-- If `g` chooses levels for all tips, then some level is chosen unboundedly often. -/
def Unbounded (O w Q g : ZFSet.{0}) : Prop :=
  (∀ a ∈ O, IsTip O w (fun b a β k n ↦ tup b a β k n ∈ Q) a → ∃ β ∈ O, ∃ k ∈ w,
    trip a β k ∈ g ∧ OnLev w (fun b a β k n ↦ tup b a β k n ∈ Q) a β k) →
  ∃ β ∈ O, ∃ k ∈ w, ∀ μ ∈ O, ∃ a ∈ O, μ ∈ a ∧ trip a β k ∈ g

/-- The ladder principle for `O` and `Q`, relative to a class `T`. -/
def LadderAt (T : Set ZFSet.{0}) (w O Q : ZFSet.{0}) : Prop :=
  Coh O w (fun b a β k n ↦ tup b a β k n ∈ Q) ∧ Lad O w (fun b a β k n ↦ tup b a β k n ∈ Q) ∧
  (∀ S ∈ T, ∃ F ∈ T, Selects O w Q S F) ∧ ∀ g ∈ T, Unbounded O w Q g

/-- The ladder principle relative to a class `T`. -/
def LadderIn (T : Set ZFSet.{0}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ O ∈ T, ∃ Q ∈ T, LadderAt T w O Q

/-! ### The forcing statement -/

/-- The order `L` on `P` with top element `o` is a preorder. -/
def IsPre (P L o : ZFSet.{0}) : Prop :=
  o ∈ P ∧ (∀ z ∈ L, ∃ p ∈ P, ∃ q ∈ P, z = ZFSet.pair p q) ∧ (∀ p ∈ P, ZFSet.pair p p ∈ L) ∧
  (∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, ZFSet.pair p q ∈ L → ZFSet.pair q r ∈ L → ZFSet.pair p r ∈ L) ∧
  ∀ p ∈ P, ZFSet.pair p o ∈ L

/-- The relation named by `H` at the condition `r`. -/
def At (H r : ZFSet.{0}) : Rel := fun b a β k n ↦ ZFSet.pair r (tup b a β k n) ∈ H

/-- The name `H` is monotone, coheres at each condition, and determines ladders completely. -/
def NameOK (w P L O H : ZFSet.{0}) : Prop :=
  ∀ r ∈ P, Coh O w (At H r) ∧ Lad O w (At H r) ∧
    ∀ s ∈ P, ZFSet.pair s r ∈ L →
      (∀ b ∈ O, ∀ a ∈ O, ∀ β ∈ O, ∀ k ∈ w, ∀ n ∈ w, At H r b a β k n → At H s b a β k n) ∧
      ∀ a ∈ O, IsTip O w (At H r) a → ∀ β ∈ O, ∀ k ∈ w, ∀ n ∈ w,
        At H s a a β k n → At H r a a β k n

/-- Downward closed names for subsets of `O`. -/
def Down (P L O S : ZFSet.{0}) : Prop :=
  ∀ r ∈ P, ∀ s ∈ P, ZFSet.pair s r ∈ L → ∀ a ∈ O, ZFSet.pair r a ∈ S → ZFSet.pair s a ∈ S

/-- The condition `r` forces the selection `F` to represent `S` correctly at the tip `a`. -/
def Correct (w P L O H S F r a : ZFSet.{0}) : Prop :=
  IsTip O w (At H r) a → ∃ l ∈ w,
    (ZFSet.pair r a ∈ S ∧ ∀ β ∈ O, ∀ k ∈ w, l ∈ k → OnLev w (At H r) a β k →
      ∃ b ∈ O, ZFSet.pair r b ∈ S ∧ ZFSet.pair r (trip β k b) ∈ F ∧
        ∃ n ∈ w, At H r b a β k n) ∨
    ((∀ s ∈ P, ZFSet.pair s r ∈ L → ZFSet.pair s a ∉ S) ∧
      ∀ β ∈ O, ∀ k ∈ w, l ∈ k → OnLev w (At H r) a β k →
        ∀ b ∈ O, ∀ s ∈ P, ZFSet.pair s r ∈ L → ZFSet.pair s (trip β k b) ∉ F)

/-- The name `F` is a monotone name for a partial function which represents `S`. -/
def NameSel (w P L O H S F : ZFSet.{0}) : Prop :=
  (∀ r ∈ P, ∀ β ∈ O, ∀ k ∈ w, ∀ b ∈ O, ZFSet.pair r (trip β k b) ∈ F →
    (∀ s ∈ P, ZFSet.pair s r ∈ L → ZFSet.pair s (trip β k b) ∈ F) ∧
    ∀ b' ∈ O, ZFSet.pair r (trip β k b') ∈ F → b' = b) ∧
  ∀ a ∈ O, ∀ p ∈ P, ∃ r ∈ P, ZFSet.pair r p ∈ L ∧ Correct w P L O H S F r a

/-- The condition `q` forces that `g` avoids the ladder of `a` or has an unbounded fibre. -/
def Catches (w P L O H g q a : ZFSet.{0}) : Prop :=
  IsTip O w (At H q) a ∧ ∀ β ∈ O, ∀ k ∈ w, OnLev w (At H q) a β k →
    (∀ r ∈ P, ZFSet.pair r q ∈ L → ZFSet.pair r (trip a β k) ∉ g) ∨
    ∀ μ ∈ O, ∀ r ∈ P, ZFSet.pair r q ∈ L → ∃ s ∈ P, ZFSet.pair s r ∈ L ∧
      ∃ b ∈ O, μ ∈ b ∧ ZFSet.pair s (trip b β k) ∈ g

/-- Monotone names for sets of pairs of a tip and a level. -/
def DownLev (w P L O g : ZFSet.{0}) : Prop :=
  ∀ r ∈ P, ∀ s ∈ P, ZFSet.pair s r ∈ L → ∀ a ∈ O, ∀ β ∈ O, ∀ k ∈ w,
    ZFSet.pair r (trip a β k) ∈ g → ZFSet.pair s (trip a β k) ∈ g

/-- The forcing statement for given sets. -/
def ForcingAt (T : Set ZFSet.{0}) (w P L o O H : ZFSet.{0}) : Prop :=
  IsPre P L o ∧ NameOK w P L O H ∧
  (∀ S ∈ T, Down P L O S → ∃ F ∈ T, NameSel w P L O H S F) ∧
  ∀ g ∈ T, DownLev w P L O g → ∀ p ∈ P, ∃ q ∈ P, ZFSet.pair q p ∈ L ∧
    ∃ a ∈ O, Catches w P L O H g q a

/-- The forcing statement relative to a class `T`. -/
def ForcingIn (T : Set ZFSet.{0}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ P ∈ T, ∃ L ∈ T, ∃ o ∈ T, ∃ O ∈ T, ∃ H ∈ T, ForcingAt T w P L o O H

/-! ### Definability -/

/-- Assert a property of the second component of a pair. -/
theorem snd_def (v x : ℕ) {P : (ℕ → ZFSet.{0}) → ZFSet.{0} → Prop}
    (hP : PureDelta0 fun ρ ↦ P (fun i ↦ ρ (i + 2)) (ρ 0)) :
    PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ ∃ y, ρ v = ZFSet.pair (ρ x) y ∧ P ρ y := by
  refine (bex v (bex 0 ((isPair (x + 2) 0 (v + 2)).and hP))).of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨u, -, y, -, h, h'⟩
    exact ⟨y, h, h'⟩
  · rintro ⟨y, h, h'⟩
    refine ⟨{ρ x, y}, ?_, y, ZFSet.mem_pair.2 (.inr rfl), h, h'⟩
    rw [h]
    exact ZFSet.mem_pair.2 (.inr rfl)

theorem trip_eq (v a β k : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ ρ v = trip (ρ a) (ρ β) (ρ k) := by
  refine (snd_def v a (P := fun ρ y ↦ y = ZFSet.pair (ρ β) (ρ k))
    (isPair (β + 2) (k + 2) 0)).of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨_, h, rfl⟩; exact h
  · exact fun h ↦ ⟨_, h, rfl⟩

theorem tup_eq (v b a β k n : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ ρ v = tup (ρ b) (ρ a) (ρ β) (ρ k) (ρ n) := by
  refine (snd_def v b (P := fun ρ y ↦ ∃ z, y = ZFSet.pair (ρ a) z ∧ z = ZFSet.pair (ρ β)
    (ZFSet.pair (ρ k) (ρ n))) (snd_def 0 (a + 2) (P := fun ρ z ↦ z = ZFSet.pair (ρ (β + 2))
    (ZFSet.pair (ρ (k + 2)) (ρ (n + 2)))) (trip_eq 0 (β + 4) (k + 4) (n + 4)))).of_iff
    fun ρ ↦ ?_
  constructor
  · rintro ⟨_, h, _, rfl, rfl⟩; exact h
  · exact fun h ↦ ⟨_, h, _, rfl, rfl⟩

theorem trip_mem (a β k Q : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ trip (ρ a) (ρ β) (ρ k) ∈ ρ Q :=
  (bex Q (trip_eq 0 (a + 1) (β + 1) (k + 1))).of_iff fun ρ ↦
    ⟨fun ⟨_, h, h'⟩ ↦ by change _ = trip (ρ a) (ρ β) (ρ k) at h'; subst h'; exact h,
      fun h ↦ ⟨_, h, rfl⟩⟩

theorem tup_mem (b a β k n Q : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ tup (ρ b) (ρ a) (ρ β) (ρ k) (ρ n) ∈ ρ Q :=
  (bex Q (tup_eq 0 (b + 1) (a + 1) (β + 1) (k + 1) (n + 1))).of_iff fun ρ ↦
    ⟨fun ⟨_, h, h'⟩ ↦ by
      change _ = tup (ρ b) (ρ a) (ρ β) (ρ k) (ρ n) at h'; subst h'; exact h,
      fun h ↦ ⟨_, h, rfl⟩⟩

theorem at_trip (r a β k Q : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ ZFSet.pair (ρ r) (trip (ρ a) (ρ β) (ρ k)) ∈ ρ Q := by
  refine (bex Q (snd_def 0 (r + 1) (P := fun ρ y ↦ y = trip (ρ (a + 1)) (ρ (β + 1)) (ρ (k + 1)))
    (trip_eq 0 (a + 3) (β + 3) (k + 3)))).of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨x, h, _, h', rfl⟩
    change x = ZFSet.pair (ρ r) (trip (ρ a) (ρ β) (ρ k)) at h'
    subst h'; exact h
  · exact fun h ↦ ⟨_, h, _, rfl, rfl⟩

theorem at_def (H r b a β k n : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ At (ρ H) (ρ r) (ρ b) (ρ a) (ρ β) (ρ k) (ρ n) := by
  refine (bex H (snd_def 0 (r + 1) (P := fun ρ y ↦ y = tup (ρ (b + 1)) (ρ (a + 1)) (ρ (β + 1))
    (ρ (k + 1)) (ρ (n + 1))) (tup_eq 0 (b + 3) (a + 3) (β + 3) (k + 3) (n + 3)))).of_iff
    fun ρ ↦ ?_
  constructor
  · rintro ⟨x, h, _, h', rfl⟩
    change x = ZFSet.pair (ρ r) (tup (ρ b) (ρ a) (ρ β) (ρ k) (ρ n)) at h'
    subst h'; exact h
  · exact fun h ↦ ⟨_, h, _, rfl, rfl⟩

/-- A definable family of five place relations, stable under adding variables. -/
def RelDef (R : (ℕ → ZFSet.{0}) → Rel) : Prop :=
  ∀ s b a β k n : ℕ, PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    R (fun i ↦ ρ (i + s)) (ρ b) (ρ a) (ρ β) (ρ k) (ρ n)

theorem relDef_mem (Q : ℕ) :
    RelDef fun ρ b a β k n ↦ tup b a β k n ∈ ρ Q := fun s b a β k n ↦ tup_mem b a β k n (Q + s)

theorem relDef_at (H r : ℕ) : RelDef fun ρ ↦ At (ρ H) (ρ r) :=
  fun s b a β k n ↦ at_def (H + s) (r + s) b a β k n

section

variable {R : (ℕ → ZFSet.{0}) → Rel} (hR : RelDef R)

include hR

theorem onLev_def (s w a β k : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    OnLev (ρ w) (R fun i ↦ ρ (i + s)) (ρ a) (ρ β) (ρ k) :=
  bex w (hR (s + 1) (a + 1) (a + 1) (β + 1) (k + 1) 0)

theorem isTip_def (s O w a : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    IsTip (ρ O) (ρ w) (R fun i ↦ ρ (i + s)) (ρ a) :=
  bex O (bex (w + 1) (onLev_def hR (s + 2) (w + 2) (a + 2) 1 0))

theorem coh_def (s O w : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    Coh (ρ O) (ρ w) (R fun i ↦ ρ (i + s)) :=
  ball O (ball (O + 1) (ball (O + 2) (ball (w + 3) (ball (w + 4)
    ((hR (s + 5) 4 3 2 1 0).imp ((mem 0 1).and ((onLev_def hR (s + 5) (w + 5) 3 2 1).and
      ((hR (s + 5) 4 4 2 1 0).and ((ball (O + 5) ((hR (s + 6) 0 4 3 2 1).imp (eq 0 5))).and
        (ball (O + 5) (ball (w + 6) ((hR (s + 7) 1 6 4 3 0).iff
          ((hR (s + 7) 1 5 4 3 0).and ((mem 0 2).or (eq 0 2)))))))))))))))

theorem lad_def (s O w : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    Lad (ρ O) (ρ w) (R fun i ↦ ρ (i + s)) :=
  (ball O (ball (O + 1) (ball (w + 2) (ball (O + 3)
    ((onLev_def hR (s + 4) (w + 4) 3 2 1).imp ((onLev_def hR (s + 4) (w + 4) 3 0 1).imp
      (eq 0 2))))))).and
  (ball O ((isTip_def hR (s + 1) (O + 1) (w + 1) 0).imp (ball (w + 1) (bex (O + 2) (bex (w + 3)
    ((mem 2 0).and (onLev_def hR (s + 4) (w + 4) 3 1 0)))))))

end

theorem selects_def (O w Q S F : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    Selects (ρ O) (ρ w) (ρ Q) (ρ S) (ρ F) :=
  (ball O (ball (w + 1) (ball (O + 2) (ball (O + 3) ((trip_mem 3 2 1 (F + 4)).imp
    ((trip_mem 3 2 0 (F + 4)).imp (eq 0 1))))))).and
  (ball O (bex (w + 1) (ball (O + 2) (ball (w + 3) ((mem 2 0).imp
    ((onLev_def (relDef_mem Q) 4 (w + 4) 3 1 0).imp
      (((mem 3 (S + 4)).imp (bex (O + 4) ((mem 0 (S + 5)).and ((trip_mem 2 1 0 (F + 5)).and
        (bex (w + 5) (tup_mem 1 5 3 2 0 (Q + 6))))))).and
      ((mem 3 (S + 4)).not.imp (ball (O + 4) (trip_mem 2 1 0 (F + 5)).not)))))))))

theorem unbounded_def (O w Q g : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    Unbounded (ρ O) (ρ w) (ρ Q) (ρ g) :=
  (ball O ((isTip_def (relDef_mem Q) 1 (O + 1) (w + 1) 0).imp (bex (O + 1) (bex (w + 2)
    ((trip_mem 2 1 0 (g + 3)).and (onLev_def (relDef_mem Q) 3 (w + 3) 2 1 0)))))).imp
  (bex O (bex (w + 1) (ball (O + 2) (bex (O + 3) ((mem 1 0).and (trip_mem 0 3 2 (g + 4)))))))

theorem ladderAt_def (w O Q : ℕ) : PureFormula fun (T : Set ZFSet.{0}) ρ ↦
    LadderAt T (ρ w) (ρ O) (ρ Q) :=
  (coh_def (relDef_mem Q) 0 O w).toPureFormula.and
    ((lad_def (relDef_mem Q) 0 O w).toPureFormula.and
      ((PureFormula.all (PureFormula.ex
        (selects_def (O + 2) (w + 2) (Q + 2) 1 0).toPureFormula)).and
        (PureFormula.all (unbounded_def (O + 1) (w + 1) (Q + 1) 0).toPureFormula)))

theorem ladderIn_def : PureFormula fun (T : Set ZFSet.{0}) _ ↦ LadderIn T :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex (PureFormula.ex (ladderAt_def 2 1 0))))

theorem isPre_def (P L o : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    IsPre (ρ P) (ρ L) (ρ o) :=
  (mem o P).and ((ball L (bex (P + 1) (bex (P + 2) (isPair 1 0 2)))).and
    ((ball P (pair_mem 0 0 (L + 1))).and
    ((ball P (ball (P + 1) (ball (P + 2) ((pair_mem 2 1 (L + 3)).imp
      ((pair_mem 1 0 (L + 3)).imp (pair_mem 2 0 (L + 3))))))).and
    (ball P (pair_mem 0 (o + 1) (L + 1))))))

theorem nameOK_def (w P L O H : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    NameOK (ρ w) (ρ P) (ρ L) (ρ O) (ρ H) :=
  ball P ((coh_def (relDef_at (H + 1) 0) 0 (O + 1) (w + 1)).and
    ((lad_def (relDef_at (H + 1) 0) 0 (O + 1) (w + 1)).and
      (ball (P + 1) ((pair_mem 0 1 (L + 2)).imp
        ((ball (O + 2) (ball (O + 3) (ball (O + 4) (ball (w + 5) (ball (w + 6)
          ((at_def (H + 7) 6 4 3 2 1 0).imp (at_def (H + 7) 5 4 3 2 1 0))))))).and
        (ball (O + 2) ((isTip_def (relDef_at (H + 1) 0) 2 (O + 3) (w + 3) 0).imp
          (ball (O + 3) (ball (w + 4) (ball (w + 5) ((at_def (H + 6) 4 3 3 2 1 0).imp
            (at_def (H + 6) 5 3 3 2 1 0))))))))))))

theorem down_def (P L O S : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    Down (ρ P) (ρ L) (ρ O) (ρ S) :=
  ball P (ball (P + 1) ((pair_mem 0 1 (L + 2)).imp (ball (O + 2)
    ((pair_mem 2 0 (S + 3)).imp (pair_mem 1 0 (S + 3))))))

theorem correct_def (w P L O H S F r a : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    Correct (ρ w) (ρ P) (ρ L) (ρ O) (ρ H) (ρ S) (ρ F) (ρ r) (ρ a) :=
  (isTip_def (relDef_at H r) 0 O w a).imp (bex w
    (((pair_mem (r + 1) (a + 1) (S + 1)).and (ball (O + 1) (ball (w + 2) ((mem 2 0).imp
      ((onLev_def (relDef_at H r) 3 (w + 3) (a + 3) 1 0).imp
        (bex (O + 3) ((pair_mem (r + 4) 0 (S + 4)).and ((at_trip (r + 4) 2 1 0 (F + 4)).and
          (bex (w + 4) (at_def (H + 5) (r + 5) 1 (a + 5) 3 2 0)))))))))).or
    ((ball (P + 1) ((pair_mem 0 (r + 2) (L + 2)).imp (pair_mem 0 (a + 2) (S + 2)).not)).and
      (ball (O + 1) (ball (w + 2) ((mem 2 0).imp
        ((onLev_def (relDef_at H r) 3 (w + 3) (a + 3) 1 0).imp
          (ball (O + 3) (ball (P + 4) ((pair_mem 0 (r + 5) (L + 5)).imp
            (at_trip 0 3 2 1 (F + 5)).not))))))))))

theorem nameSel_def (w P L O H S F : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    NameSel (ρ w) (ρ P) (ρ L) (ρ O) (ρ H) (ρ S) (ρ F) :=
  (ball P (ball (O + 1) (ball (w + 2) (ball (O + 3) ((at_trip 3 2 1 0 (F + 4)).imp
    ((ball (P + 4) ((pair_mem 0 4 (L + 5)).imp (at_trip 0 3 2 1 (F + 5)))).and
    (ball (O + 4) ((at_trip 4 3 2 0 (F + 5)).imp (eq 0 1))))))))).and
  (ball O (ball (P + 1) (bex (P + 2) ((pair_mem 0 1 (L + 3)).and
    (correct_def (w + 3) (P + 3) (L + 3) (O + 3) (H + 3) (S + 3) (F + 3) 0 2)))))

theorem catches_def (w P L O H g q a : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    Catches (ρ w) (ρ P) (ρ L) (ρ O) (ρ H) (ρ g) (ρ q) (ρ a) :=
  (isTip_def (relDef_at H q) 0 O w a).and (ball O (ball (w + 1)
    ((onLev_def (relDef_at H q) 2 (w + 2) (a + 2) 1 0).imp
      ((ball (P + 2) ((pair_mem 0 (q + 3) (L + 3)).imp (at_trip 0 (a + 3) 2 1 (g + 3)).not)).or
      (ball (O + 2) (ball (P + 3) ((pair_mem 0 (q + 4) (L + 4)).imp
        (bex (P + 4) ((pair_mem 0 1 (L + 5)).and (bex (O + 5) ((mem 3 0).and
          (at_trip 1 0 5 4 (g + 6)))))))))))))

theorem downLev_def (w P L O g : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    DownLev (ρ w) (ρ P) (ρ L) (ρ O) (ρ g) :=
  ball P (ball (P + 1) ((pair_mem 0 1 (L + 2)).imp (ball (O + 2) (ball (O + 3) (ball (w + 4)
    ((at_trip 4 2 1 0 (g + 5)).imp (at_trip 3 2 1 0 (g + 5))))))))

theorem forcingAt_def (w P L o O H : ℕ) : PureFormula fun (T : Set ZFSet.{0}) ρ ↦
    ForcingAt T (ρ w) (ρ P) (ρ L) (ρ o) (ρ O) (ρ H) :=
  (isPre_def P L o).toPureFormula.and ((nameOK_def w P L O H).toPureFormula.and
    ((PureFormula.all ((down_def (P + 1) (L + 1) (O + 1) 0).toPureFormula.imp
      (PureFormula.ex (nameSel_def (w + 2) (P + 2) (L + 2) (O + 2) (H + 2) 1 0).toPureFormula))).and
    (PureFormula.all ((downLev_def (w + 1) (P + 1) (L + 1) (O + 1) 0).imp
      (ball (P + 1) (bex (P + 2) ((pair_mem 0 1 (L + 3)).and (bex (O + 3)
        (catches_def (w + 4) (P + 4) (L + 4) (O + 4) (H + 4) 3 1 0)))))).toPureFormula)))

theorem forcingIn_def : PureFormula fun (T : Set ZFSet.{0}) _ ↦ ForcingIn T :=
  PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.ex (PureFormula.ex (PureFormula.ex
    (PureFormula.ex (PureFormula.ex (forcingAt_def 5 4 3 2 1 0)))))))

/-- A uniformly definable statement without parameters is given by a sentence. -/
theorem exists_sentence_of_def {H : Set ZFSet.{0} → Prop}
    (h : PureFormula fun (T : Set ZFSet.{0}) _ ↦ H T) : ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ H N) := by
  obtain ⟨φ, hφ⟩ := h.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun N _ ↦ ?_⟩
  exact realize_closeAll (TransitiveModel.nonempty (M := N)) φ.freeBound φ (H N)
    (hφ N TransitiveModel.trans) (fun _ ↦ ∅) (fun _ ↦ TransitiveModel.empty_mem N)

/-- The ladder principle is expressed by a sentence. -/
theorem exists_ladder_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ LadderIn N) :=
  exists_sentence_of_def ladderIn_def

/-- The forcing statement is expressed by a sentence. -/
theorem exists_forcing_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ ForcingIn N) :=
  exists_sentence_of_def forcingIn_def

end TopologyByExample.LadderCones
