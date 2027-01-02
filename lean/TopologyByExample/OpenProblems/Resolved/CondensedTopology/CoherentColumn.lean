/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.CoherentOrd
import Mathlib.Tactic.Abel

/-!
# Prescribing values of a coherent pair family

Each column is first constructed on a cofinal set with countable proper initial segments.
At each step the earlier rows impose countably many compatible restrictions modulo finite
error. The values along the prescribed ladder can be changed before the next step.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Order Filter

namespace TopologyByExample.OpenProblems.CondensedTopology.Ladders

variable {V : Type} [AddCommGroup V]

/-- Countably many compatible partial functions glue modulo finite error.
At a shared point only finitely many other domains have priority over a fixed domain. -/
theorem countable_patch {J : Type} [Countable J] (r : J → K) (v : J → K → V)
    (h : ∀ i j, ∀ᶠ x in cofinite, x < r i → x < r j → v i x = v j x) :
    ∃ w : K → V, ∀ i, ∀ᶠ x in cofinite, x < r i → w x = v i x := by
  classical
  obtain ⟨p, hp⟩ := Countable.exists_injective_nat J
  have choice (x : K) : ∃ y, ∀ i, x < r i → ∃ j, p j ≤ p i ∧ x < r j ∧ y = v j x := by
    by_cases hx : ∃ j, x < r j
    · let A := {n | ∃ j, p j = n ∧ x < r j}
      obtain ⟨j, hj⟩ := hx
      have hn : A.Nonempty := ⟨_, j, rfl, hj⟩
      obtain ⟨k, hk, hkx⟩ := wellFounded_lt.min_mem A hn
      refine ⟨v k x, fun i hi ↦ ⟨k, ?_, hkx, rfl⟩⟩
      rw [hk]
      exact le_of_not_gt (wellFounded_lt.not_lt_min A (x := p i) ⟨i, rfl, hi⟩)
    exact ⟨0, fun i hi ↦ (hx ⟨i, hi⟩).elim⟩
  choose w hw using choice
  refine ⟨w, fun i ↦ ?_⟩
  have hf : {j | p j ≤ p i}.Finite := (finite_le_nat _).preimage hp.injOn
  filter_upwards [(eventually_all_finite hf).2 fun j _ ↦ h j i] with x hx hi
  obtain ⟨j, hj, hjx, he⟩ := hw x i hi
  exact he.trans (hx j hj hjx hi)

omit [AddCommGroup V] in
/-- Overwriting on a cofinal sequence affects only finitely many points below
any smaller endpoint. -/
theorem overwrite {z : K} {p : ℕ → K} (hp : StrictMono p) (hz : Summit p z)
    (w : K → V) (data : ℕ → V) :
    ∃ u : K → V, (∀ m, u (p m) = data m) ∧
      ∀ y < z, ∀ᶠ x in cofinite, x < y → u x = w x := by
  classical
  let u (x : K) := if x ∈ range p then data (Function.invFun p x) else w x
  refine ⟨u, fun m ↦ by simp [u, Function.leftInverse_invFun hp.injective m],
    fun y hy ↦ ?_⟩
  obtain ⟨n, hn⟩ := hz.2 y hy
  filter_upwards [((finite_Iio n).image p).eventually_cofinite_notMem] with x hx hxy
  have h : x ∉ range p := by
    rintro ⟨m, rfl⟩
    exact hx ⟨m, hp.lt_iff_lt.mp (hxy.trans_le hn), rfl⟩
  exact ite_eq_right h

/-- Coherence for the columns already constructed, with a zero diagonal. -/
def Earlier (a : K) (f : Iio a → K → K → V) : Prop :=
  (∀ b, f b b = 0) ∧ ∀ b c e : Iio a, b ≤ c → c ≤ e →
    ∀ᶠ x in cofinite, x < b.val → f c b x + f e c x = f e b x

omit [AddCommGroup V] in
/-- The exact values required in a column at a given endpoint. -/
def Prescribes (a : K) (data : T → ℕ → V) (b : K) (u : K → V) : Prop :=
  Tall a → ∀ i, Lim i → row a i = b → ∀ m, u (point a i m) = data i m

private theorem cofinal_set (a : K) : ∃ B : Set (Iio a),
    IsCofinal B ∧ (∀ j : B, Countable (Iio j)) ∧
      ∀ (ha : Tall a) (i : T), (⟨row a i, row_lt ha i⟩ : Iio a) ∈ B := by
  by_cases ha : Tall a
  · let r (i : T) : Iio a := ⟨row a i, row_lt ha i⟩
    refine ⟨range r, ?_, ?_, fun _ i ↦ mem_range_self i⟩
    · intro x
      obtain ⟨i, hi⟩ := (row_summit ha).2 _ x.property
      exact ⟨_, mem_range_self i, hi⟩
    · rintro ⟨_, i, rfl⟩
      let g (t : T) : range r := ⟨_, mem_range_self t⟩
      refine ((smallT i).image g).mono ?_
      rintro ⟨_, t, rfl⟩ ht
      exact ⟨t, ((row_mono ha).lt_iff_lt.mp ht).le, rfl⟩
  obtain ⟨B, hc, hB⟩ := exists_cof_eq (α := Iio a)
  have : Countable B := mk_le_aleph0_iff.mp (hB.trans_le (le_of_not_gt ha))
  exact ⟨B, hc, fun _ ↦ inferInstance, fun he ↦ (ha he).elim⟩

omit [AddCommGroup V] in
private theorem prescribe (a b : K) (data : T → ℕ → V) (w : K → V) :
    ∃ u : K → V, Prescribes a data b u ∧
      ∀ y < b, ∀ᶠ x in cofinite, x < y → u x = w x := by
  by_cases h : Tall a ∧ ∃ i, Lim i ∧ row a i = b
  · obtain ⟨ha, i, hi, rfl⟩ := h
    obtain ⟨u, hu, hw⟩ := overwrite (points ha hi).1 (points ha hi).2 w (data i)
    refine ⟨u, fun _ j _ he ↦ ?_, hw⟩
    rwa [(row_mono ha).injective he]
  exact ⟨w, fun ha i hi he ↦ (h ⟨ha, i, hi, he⟩).elim,
    fun _ _ ↦ Eventually.of_forall fun _ _ ↦ rfl⟩

private theorem on_cofinal {a : K} {f : Iio a → K → K → V} (hf : Earlier a f)
    (data : T → ℕ → V) (B : Set (Iio a)) (hB : ∀ j : B, Countable (Iio j)) :
    ∃ u : B → K → V, (∀ j, Prescribes a data j.val.val (u j)) ∧
      ∀ b c : B, b ≤ c → ∀ᶠ x in cofinite, x < b.val.val →
        f c.val b.val.val x + u c x = u b x := by
  let P (j : B) (g : Iio j → K → V) (u : K → V) :=
    Prescribes a data j.val.val u ∧ ∀ k : Iio j,
      ∀ᶠ x in cofinite, x < k.val.val.val → f j.val k.val.val.val x + u x = g k x
  suffices h : ∃ u : B → K → V, ∀ j, P j (fun t ↦ u t) (u j) by
    obtain ⟨u, hu⟩ := h
    refine ⟨u, fun j ↦ (hu j).1, fun b c hbc ↦ ?_⟩
    rcases hbc.eq_or_lt with rfl | h
    · exact Eventually.of_forall fun x _ ↦ by simp [hf.1]
    exact (hu c).2 ⟨b, h⟩
  apply recursion P
  intro j g hg
  have := hB j
  let r (k : Iio j) := k.val.val.val
  let v (k : Iio j) (x : K) := g k x - f j.val (r k) x
  have hv (k l : Iio j) (h : k < l) :
      ∀ᶠ x in cofinite, x < r k → v k x = v l x := by
    filter_upwards [(hg l).2 ⟨k.val, h⟩,
      hf.2 k.val.val l.val.val j.val (le_of_lt h) (le_of_lt l.property)] with x h₁ h₂ hx
    unfold v r
    rw [← h₁ hx, ← h₂ hx]
    abel
  have hcomp (k l : Iio j) : ∀ᶠ x in cofinite, x < r k → x < r l → v k x = v l x := by
    rcases lt_trichotomy k l with h | rfl | h
    · exact (hv k l h).mono fun _ he hx _ ↦ he hx
    · exact Eventually.of_forall fun _ _ _ ↦ rfl
    exact (hv l k h).mono fun _ he _ hx ↦ (he hx).symm
  obtain ⟨w, hw⟩ := countable_patch r v hcomp
  obtain ⟨u, hu, he⟩ := prescribe a j.val.val data w
  refine ⟨u, hu, fun k ↦ ?_⟩
  filter_upwards [he (r k) k.property, hw k] with x h₁ h₂ hx
  rw [h₁ hx, h₂ hx]
  exact add_sub_cancel _ _

private theorem column {a : K} {f : Iio a → K → K → V} (hf : Earlier a f)
    (data : T → ℕ → V) :
    ∃ u : K → K → V, u a = 0 ∧ (∀ b : Iio a, Prescribes a data b (u b)) ∧
      ∀ b c : Iio a, b ≤ c → ∀ᶠ x in cofinite, x < b.val →
        f c b x + u c x = u b x := by
  classical
  obtain ⟨B, hc, hB, hr⟩ := cofinal_set a
  obtain ⟨v, hv, hco⟩ := on_cofinal hf data B hB
  have hex (b : Iio a) : ∃ j : B, b ≤ j.val ∧ ∀ k : B, b ≤ k.val → j ≤ k := by
    obtain ⟨t, ht, hbt⟩ := hc b
    let A : Set B := {j | b ≤ j.val}
    have hn : A.Nonempty := ⟨⟨t, ht⟩, hbt⟩
    exact ⟨_, wellFounded_lt.min_mem A hn, fun k hk ↦
      le_of_not_gt (wellFounded_lt.not_lt_min A (x := k) hk)⟩
  choose r hbr hmin using hex
  let u (b : K) (x : K) := if h : b < a then
    f (r ⟨b, h⟩).val b x + v (r ⟨b, h⟩) x else 0
  have hu (b : Iio a) (x : K) : u b x = f (r b).val b x + v (r b) x :=
    dite_eq_left b.property
  have he (b : Iio a) (j : B) (hb : b ≤ j.val) :
      ∀ᶠ x in cofinite, x < b.val → u b x = f j.val b x + v j x := by
    have hj := hmin b j hb
    filter_upwards [hco (r b) j hj, hf.2 b (r b).val j.val (hbr b) hj] with x h₁ h₂ hx
    rw [hu, ← h₁ (lt_of_lt_of_le hx (hbr b)), ← add_assoc, h₂ hx]
  refine ⟨u, funext fun x ↦ by simp [u], ?_, ?_⟩
  · intro b ha i hi hrow m
    let k : B := ⟨⟨row a i, row_lt ha i⟩, hr ha i⟩
    have hb : k.val = b := Subtype.ext hrow
    have h : (r b).val = b := le_antisymm
      (le_trans (show (r b).val ≤ k.val from hmin b k hb.ge) hb.le) (hbr b)
    rw [hu, h, hf.1, Pi.zero_apply, zero_add]
    exact hv (r b) ha i hi (by rw [h, hrow]) m
  · intro b c hbc
    filter_upwards [he b (r c) (hbc.trans (hbr c)), hf.2 b c (r c).val hbc (hbr c)]
      with x h₁ h₂ hx
    rw [hu, h₁ hx, ← add_assoc, h₂ hx]

/-- Total functions with the upper endpoint first. Only arguments below the lower
endpoint are used, and equal endpoints give the zero row. -/
def Coherent (f : K → K → K → V) : Prop :=
  (∀ a, f a a = 0) ∧ ∀ b c e : K, b ≤ c → c ≤ e →
    ∀ᶠ x in cofinite, x < b → f c b x + f e c x = f e b x

/-- Prescribe arbitrary values along every chosen sequence in every tall column. -/
theorem prescription (data : K → T → ℕ → V) :
    ∃ f : K → K → K → V, Coherent f ∧ ∀ a, Tall a → ∀ i, Lim i →
      ∀ m, f a (row a i) (point a i m) = data a i m := by
  let P (a : K) (f : Iio a → K → K → V) (u : K → K → V) :=
    u a = 0 ∧ (∀ b : Iio a, Prescribes a (data a) b (u b)) ∧
      ∀ b c : Iio a, b ≤ c → ∀ᶠ x in cofinite, x < b.val →
        f c b x + u c x = u b x
  have hex : ∃ f : K → K → K → V, ∀ a, P a (fun t ↦ f t.val) (f a) := by
    apply recursion P
    intro a f hf
    apply column
    refine ⟨fun b ↦ (hf b).1, fun b c e hbc hce ↦ ?_⟩
    rcases hce.eq_or_lt with rfl | h
    · exact Eventually.of_forall fun x _ ↦ by simp [(hf c).1]
    exact (hf e).2.2 ⟨b, hbc.trans_lt h⟩ ⟨c, h⟩ hbc
  obtain ⟨f, hf⟩ := hex
  refine ⟨f, ⟨fun a ↦ (hf a).1, fun b c e hbc hce ↦ ?_⟩, fun a ha i hi ↦
    (hf a).2.1 ⟨_, row_lt ha i⟩ ha i hi rfl⟩
  rcases hce.eq_or_lt with rfl | h
  · exact Eventually.of_forall fun x _ ↦ by simp [(hf c).1]
  exact (hf e).2.2 ⟨b, hbc.trans_lt h⟩ ⟨c, h⟩ hbc

end TopologyByExample.OpenProblems.CondensedTopology.Ladders
