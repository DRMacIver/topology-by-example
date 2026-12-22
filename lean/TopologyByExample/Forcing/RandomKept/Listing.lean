/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomKept.Choose
public import TopologyByExample.Forcing.RandomKept.Rows
public import TopologyByExample.Forcing.MeasuredQSet.Tests
public import TopologyByExample.Forcing.RandomGuess.Tables
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A list of all names of sequences of tests in a submodel

All names of sequences of small tests in a countable elementary submodel are listed in one table in
the ambient model, after the rows of a given table. For each number `κ` the names of the open sets
which depend on the first `κ` rows only belong to the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight ProperIteration PPointLimit RandomGuess MeasuredQSet Encodable

variable {M : Set ZFSet.{u}} [TransitiveModel M] {θ N D K p q s t v : ZFSet.{u}}
  {I : Info.{u}} {r : ℕ → ℕ} {Row : ℕ → ZFSet.{u}} {κ : ℕ}

/-! ### Finitely many decided tests suffice -/

/-- The tests in a finite list. -/
def Listed (L : List (ℕ × ℕ × Test)) (e m : ℕ) (t : Test) : Prop := (e, m, t) ∈ L

/-- A string is hit because of finitely many decided tests in the considered rows. -/
theorem Hit.exists_list {dec : ℕ → ℕ → Test → Prop} (hu : Unique dec) {j : Index} {w : Str}
    (h : Hit dec j w) : ∃ L : List (ℕ × ℕ × Test),
      (∀ x ∈ L, x.1 < j.1.length ∧ dec x.1 x.2.1 x.2.2) ∧ Hit (Listed L) j w := by
  classical
  rcases h with ⟨e, n, m, t, s, h1, h2, h3, h4⟩ | ⟨q, l, h1, h2, h3⟩
  · exact ⟨[(e, m, t)], by simpa using ⟨(List.getElem?_eq_some_iff.mp h1).1, h3⟩,
      .inl ⟨e, n, m, t, s, h1, h2, by simp [Listed], h4⟩⟩
  let f (e m : ℕ) : List (ℕ × ℕ × Test) := if h : ∃ t, dec e m t then [(e, m, h.choose)] else []
  have hf {e m : ℕ} {x : ℕ × ℕ × Test} : x ∈ f e m ↔ x.1 = e ∧ x.2.1 = m ∧ dec e m x.2.2 := by
    unfold f
    obtain ⟨e', m', t⟩ := x
    split_ifs with h
    · rw [List.mem_singleton, Prod.mk.injEq, Prod.mk.injEq]
      refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, fun h4 ↦ ?_⟩
      · rintro rfl
        exact h.choose_spec
      · exact hu _ _ _ _ h4 h.choose_spec
    · exact iff_of_false List.not_mem_nil fun h4 ↦ h ⟨_, h4.2.2⟩
  let L := (List.range j.1.length).flatMap fun e ↦ (List.range (q + 1)).flatMap (f e)
  have hL {e m : ℕ} {t : Test} : Listed L e m t ↔ e < j.1.length ∧ m ≤ q ∧ dec e m t := by
    simp only [Listed, L, List.mem_flatMap, List.mem_range, hf]
    constructor
    · rintro ⟨e', h4, m', h5, rfl, rfl, h6⟩
      exact ⟨h4, by omega, h6⟩
    · exact fun ⟨h4, h5, h6⟩ ↦ ⟨e, h4, m, by omega, rfl, rfl, h6⟩
  refine ⟨L, fun ⟨e, m, t⟩ hx ↦ ?_, .inr ⟨q, l, h1, fun e n m h4 h5 h6 ↦ ?_, ?_⟩⟩
  · obtain ⟨h4, -, h5⟩ := hL.mp hx
    exact ⟨h4, h5⟩
  · obtain ⟨t, h7, h8⟩ := h2 e n m h4 h5 h6
    exact ⟨t, hL.mpr ⟨(List.getElem?_eq_some_iff.mp h4).1, h6, h7⟩, h8⟩
  · have h4 : Vals (Listed L) j.1 q w = Vals dec j.1 q w := by
      ext v
      refine exists_congr fun e ↦ exists_congr fun n ↦ exists_congr fun m ↦ exists_congr fun t ↦
        and_congr_right fun h4 ↦ and_congr_right fun _ ↦ and_congr_right fun h6 ↦
          and_congr_left fun _ ↦ hL.trans ?_
      exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨(List.getElem?_eq_some_iff.mp h4).1, h6, h⟩⟩
    rwa [h4]

/-- The list with a given code. -/
def testList (n : ℕ) : List (ℕ × ℕ × Test) := (decode n).getD []

/-- Decoding lists of tests is primitive recursive. -/
theorem primrec_testList : Primrec testList := Primrec.option_getD.comp .decode (.const _)

/-- The number `c` codes a string which is hit by the tests in the list, for an index with at most
`κ` rows. -/
def HitCode (κ n c : ℕ) : Prop := ∃ (j : Index) (w : Str), encode (encode j, w) = c ∧
  j.1.length ≤ κ ∧ (∀ x ∈ testList n, x.1 < κ) ∧ Hit (Listed (testList n)) j w

private theorem ar_hitCode {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ HitCode p.1 p.2.1 p.2.2 := by
  have h1 := primrec_testList
  unfold HitCode Hit Long Vals fib Listed
  simp only [Set.mem_ofPred_eq, iff_def]
  arith h𝒩 [h1]

/-! ### Names of open sets -/

/-- The decided tests in the row `e` of `D` are given by the table `Row e`. -/
def IsList (Row : ℕ → ZFSet.{u}) (D : ZFSet.{u}) : Prop := ∀ (p : ZFSet.{u}) (e m : ℕ) (t : Test),
  Dec D p e m t ↔ ZFSet.pair p (ZFSet.pair (zfNat m) (zfNat (encode t))) ∈ Row e

/-- The set of codes of tests. -/
def tests : ZFSet.{u} := natSet {n | ∃ t : Test, encode t = n}

/-- Members are codes of tests. -/
theorem mem_tests {z : ZFSet.{u}} : z ∈ tests ↔ ∃ t : Test, z = zfNat (encode t) :=
  mem_valueTests_A (V := Set.univ) (a := fun _ ↦ false) (S := fun _ ↦ ∅) (d := ∅)

/-- A list of tables satisfies the conditions for tables of rows. -/
theorem IsList.rows (h : IsList Row D)
    (hR : ∀ e, Table (laverPoset M) ZFSet.omega tests (rate (r e)) (Row e)) : Rows M r D where
  down p q e m t hq hp := (h _ _ _ _).mpr ((hR e).down hq ((h _ _ _ _).mp hp))
  unique p e m t t' h1 h2 := encode_injective (zfNat_injective ((hR e).unique ((h _ _ _ _).mp h1)
    ((h _ _ _ _).mp h2)))
  small p e m t h1 := mem_rate.mp ((hR e).small ((h _ _ _ _).mp h1))
  dense p hp e m := by
    obtain ⟨q, a, hq, h1⟩ := (hR e).dense p hp _ (zfNat_mem_omega m)
    obtain ⟨t, rfl⟩ := mem_tests.mp ((hR e).mem h1).2.2
    exact ⟨q, hq, t, (h _ _ _ _).mpr h1⟩

/-- The definition of the names of open sets, in terms of finite lists of tests. -/
theorem mem_nm (hD : ∀ p, Unique (Dec D p)) {c : ℕ} : ZFSet.pair p (zfNat c) ∈ nm M D κ ↔
    p ∈ laverP M ∧ ∃ n : ℕ, (∀ x ∈ testList n, ZFSet.pair p (zfNat (encode x)) ∈ D) ∧
      HitCode κ n c := by
  refine pair_mem_pairSep.trans ⟨?_, ?_⟩
  · rintro ⟨h1, -, j, w, h, h2, h3⟩
    obtain rfl := zfNat_injective h
    obtain ⟨L, h4, h5⟩ := h3.exists_list (hD p)
    refine ⟨h1, encode L, ?_, j, w, rfl, h2, ?_, ?_⟩ <;> simp only [testList, encodek,
      Option.getD_some]
    · exact fun x hx ↦ (h4 x hx).2
    · exact fun x hx ↦ (h4 x hx).1.trans_le h2
    · exact h5
  · rintro ⟨h1, n, h2, j, w, rfl, h3, -, h4⟩
    exact ⟨h1, zfNat_mem_omega _, j, w, rfl, h3, h4.mono (hD p) fun e m t h ↦ h2 _ h⟩

/-- The names of the open sets form a set in the model, uniformly in the number of rows. -/
theorem exists_nm_rel (hDM : D ∈ M) (hD : ∀ p, Unique (Dec D p)) : ∃ W ∈ M, ∀ (κ : ℕ) p c,
    ZFSet.pair (zfNat κ) (ZFSet.pair p c) ∈ W ↔ ZFSet.pair p c ∈ nm M D κ := by
  have hA := arithClosed_reals (V := M)
  have h1 := primrec_testList
  obtain ⟨ρ, hρ, hρ'⟩ := exists_rel (M := M) (R := fun n x _ ↦ ∃ y ∈ testList n, encode y = x)
    (by arith hA [h1])
  obtain ⟨σ, hσ, hσ'⟩ := exists_rel (M := M) (ar_hitCode hA)
  have hω := omega_mem (M := M)
  have hP := laverP_mem (M := M)
  refine ⟨_, sep_mem_of_definable (P := fun z ↦ ∃ k ∈ ZFSet.omega, ∃ p ∈ laverP M,
    ∃ c ∈ ZFSet.omega, z = ZFSet.pair k (ZFSet.pair p c) ∧ ∃ n ∈ ZFSet.omega,
      (∀ x ∈ ZFSet.omega, ZFSet.pair n (ZFSet.pair x x) ∈ ρ → ZFSet.pair p x ∈ D) ∧
        ZFSet.pair k (ZFSet.pair n c) ∈ σ) (by zfdef)
    (prod_mem hω (prod_mem hP hω)), fun κ p c ↦ ?_⟩
  have key {n : ℕ} : (∀ x ∈ ZFSet.omega, ZFSet.pair (zfNat n) (ZFSet.pair x x) ∈ ρ →
      ZFSet.pair p x ∈ D) ↔ ∀ x ∈ testList n, ZFSet.pair p (zfNat (encode x)) ∈ D := by
    constructor
    · exact fun h x hx ↦ h _ (zfNat_mem_omega _) ((hρ' _ _ _).mpr ⟨x, hx, rfl⟩)
    · intro h x hx h2
      obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨y, hy, rfl⟩ := (hρ' _ _ _).mp h2
      exact h y hy
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, k, hk, p', hp, c', hc, he, n, hn, h2, h3⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    exact (mem_nm hD).mpr ⟨hp, n, key.mp h2, (hσ' _ _ _).mp h3⟩
  · intro h
    obtain ⟨h2, h3, -⟩ := pair_mem_pairSep.mp h
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp h3
    obtain ⟨-, n, h4, h5⟩ := (mem_nm hD).mp h
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega κ, ZFSet.pair_mem_prod.mpr ⟨h2, h3⟩⟩, _,
      zfNat_mem_omega κ, p, h2, _, h3, rfl, _, zfNat_mem_omega n, key.mpr h4, (hσ' _ _ _).mpr h5⟩

/-- **The names which depend on finitely many rows belong to the submodel.** -/
theorem LaverModel.nm_mem (h : LaverModel M θ N I) (hL : IsList Row D) (hRow : ∀ e, Row e ∈ N)
    (hD : ∀ p, Unique (Dec D p)) (κ : ℕ) : nm M D κ ∈ N := by
  have hm := h.arith.model
  have hne := h.arith.nonempty
  have hω := h.arith.omega
  have hP := h.cond
  have hA := h.arith.arithClosed
  -- the first rows
  have hcut (κ : ℕ) : ∃ D' ∈ N, ∀ p (x : ℕ × ℕ × Test), ZFSet.pair p (zfNat (encode x)) ∈ D' ↔
      p ∈ laverP M ∧ x.1 < κ ∧ ZFSet.pair p (zfNat (encode x)) ∈ D := by
    induction κ with
    | zero =>
      refine ⟨_, sep_mem_model hm hω (R := fun z ↦ ¬ z = z) (by bdef hne), fun p x ↦ ?_⟩
      rw [ZFSet.mem_sep]
      exact iff_of_false (fun h ↦ h.2 rfl) fun h ↦ Nat.not_lt_zero _ h.2.1
    | succ κ ih =>
      obtain ⟨D', hD', ih⟩ := ih
      obtain ⟨ρ, hρ, hρ'⟩ := exists_rel_model h.arith (R := fun m a n ↦ ∃ t : Test,
        encode t = a ∧ encode (κ, m, t) = n) (by arith hA)
      have hR := hRow κ
      refine ⟨_, sep_mem_model hm (prod_mem_submodel hm hP hω) (R := fun z ↦ z ∈ D' ∨
        ∃ p ∈ laverP M, ∃ n ∈ ZFSet.omega, z = ZFSet.pair p n ∧ ∃ m ∈ ZFSet.omega,
          ∃ a ∈ ZFSet.omega, ZFSet.pair m (ZFSet.pair a n) ∈ ρ ∧
            ZFSet.pair p (ZFSet.pair m a) ∈ Row κ) (by bdef hne), fun p ⟨e, m, t⟩ ↦ ?_⟩
      rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ih]
      constructor
      · rintro ⟨⟨h1, -⟩, ⟨-, h2, h3⟩ | ⟨p', -, n, -, he, m', hm', a, ha, h2, h3⟩⟩
        · exact ⟨h1, h2.trans (Nat.lt_succ_self _), h3⟩
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm'
          obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
          obtain ⟨t', rfl, h4⟩ := (hρ' _ _ _).mp h2
          obtain ⟨rfl, h5⟩ := Prod.mk.inj (encode_injective h4)
          obtain ⟨rfl, rfl⟩ := Prod.mk.inj h5
          exact ⟨h1, Nat.lt_succ_self _, (hL _ _ _ _).mpr h3⟩
      · rintro ⟨h1, h2, h3⟩
        refine ⟨⟨h1, zfNat_mem_omega _⟩, ?_⟩
        rcases (Nat.lt_succ_iff_lt_or_eq.mp h2) with h4 | h4
        · exact .inl ⟨h1, h4, h3⟩
        · dsimp only at h4
          subst h4
          exact .inr ⟨p, h1, _, zfNat_mem_omega _, rfl, _, zfNat_mem_omega m, _, zfNat_mem_omega _,
            (hρ' _ _ _).mpr ⟨t, rfl, rfl⟩, (hL _ _ _ _).mp h3⟩
  obtain ⟨D', hD', hD'i⟩ := hcut κ
  have h1 := primrec_testList
  obtain ⟨ρ, hρ, hρ'⟩ := exists_rel_model h.arith (R := fun n x _ ↦ ∃ y ∈ testList n, encode y = x)
    (by arith hA [h1])
  obtain ⟨σ, hσ, hσ'⟩ := exists_rel_model h.arith (ar_hitCode hA)
  have hk := h.arith.nat κ
  have h2 := sep_mem_model hm (prod_mem_submodel hm hP hω) (R := fun z ↦ ∃ p ∈ laverP M,
    ∃ c ∈ ZFSet.omega, z = ZFSet.pair p c ∧ ∃ n ∈ ZFSet.omega,
      (∀ x ∈ ZFSet.omega, ZFSet.pair n (ZFSet.pair x x) ∈ ρ → ZFSet.pair p x ∈ D') ∧
        ZFSet.pair (zfNat κ) (ZFSet.pair n c) ∈ σ) (by bdef hne)
  refine Eq.mp (congrArg (· ∈ N) (ZFSet.ext fun z ↦ ?_)) h2
  have key {p : ZFSet.{u}} (hp : p ∈ laverP M) {n c : ℕ} : ((∀ x ∈ ZFSet.omega,
      ZFSet.pair (zfNat n) (ZFSet.pair x x) ∈ ρ → ZFSet.pair p x ∈ D') ∧
        ZFSet.pair (zfNat κ) (ZFSet.pair (zfNat n) (zfNat c)) ∈ σ) ↔
      (∀ x ∈ testList n, ZFSet.pair p (zfNat (encode x)) ∈ D) ∧ HitCode κ n c := by
    rw [hσ']
    refine and_congr_left fun ⟨_, _, _, _, hlt, _⟩ ↦ ?_
    constructor
    · exact fun h x hx ↦ ((hD'i _ _).mp (h _ (zfNat_mem_omega _)
        ((hρ' _ _ _).mpr ⟨x, hx, rfl⟩))).2.2
    · intro h x hx h2
      obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨y, hy, rfl⟩ := (hρ' _ _ _).mp h2
      exact (hD'i _ _).mpr ⟨hp, hlt y hy, h y hy⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, p, hp, c, hc, rfl, n, hn, h3⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    exact (mem_nm hD).mpr ⟨hp, n, (key hp).mp h3⟩
  · intro hz
    obtain ⟨p, hp, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨-, n, h3⟩ := (mem_nm hD).mp hz
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hc⟩, p, hp, _, hc, rfl, _, zfNat_mem_omega n,
      (key hp).mpr h3⟩

/-! ### The list -/

private theorem table_empty : Table (laverPoset M) ZFSet.omega tests (rate 0)
    (ZFSet.prod (laverP M) (ZFSet.prod ZFSet.omega {zfNat (encode (([], []) : Test))})) := by
  have key {p m a : ZFSet.{u}} : ZFSet.pair p (ZFSet.pair m a) ∈ ZFSet.prod (laverP M)
      (ZFSet.prod ZFSet.omega {zfNat (encode (([], []) : Test))}) ↔
        p ∈ laverP M ∧ m ∈ ZFSet.omega ∧ a = zfNat (encode (([], []) : Test)) := by
    rw [ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  refine ⟨fun z hz ↦ ?_, fun {p q x} hq hx ↦ ?_, fun h1 h2 ↦ ?_, fun h1 ↦ ?_, fun p hp m hm ↦ ?_⟩
  · obtain ⟨p, hp, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨m, hm, a, ha, rfl⟩ := ZFSet.mem_prod.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hm,
      mem_tests.mpr ⟨_, ZFSet.mem_singleton.mp ha⟩⟩⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨hq.mem_left, (ZFSet.pair_mem_prod.mp hx).2⟩
  · exact (key.mp h1).2.2.trans (key.mp h2).2.2.symm
  · obtain ⟨-, hm, rfl⟩ := key.mp h1
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact mem_rate.mpr (small_empty 0 m)
  · exact ⟨p, _, .refl hp, key.mpr ⟨hp, hm, rfl⟩⟩

/-- The row `e` of a table of names of double sequences. -/
def rowOf (M : Set ZFSet.{u}) [TransitiveModel M] (D₀ : ZFSet.{u}) (e : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ laverP M, ∃ m ∈ ZFSet.omega, ∃ a ∈ tests,
    (∃ y ∈ z, ∃ x ∈ y, x = ZFSet.pair m a ∧ z = ZFSet.pair p x) ∧
      ∃ x ∈ grid, x = ZFSet.pair (zfNat e) m ∧ ZFSet.pair p (ZFSet.pair x a) ∈ D₀)
    (ZFSet.prod (laverP M) (ZFSet.prod ZFSet.omega tests))

private theorem mem_rowOf {W₀ D₀ a : ZFSet.{u}} (h : Table (laverPoset M) grid tests W₀ D₀) {e : ℕ}
    {m : ZFSet.{u}} : ZFSet.pair p (ZFSet.pair m a) ∈ rowOf M D₀ e ↔
      ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) m) a) ∈ D₀ := by
  rw [rowOf, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, p', -, m', -, a', -, ⟨y, -, x, -, rfl, he⟩, x', -, rfl, h1⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact h1
  · intro h1
    obtain ⟨hp, hx, ha⟩ := h.mem h1
    obtain ⟨he, hm⟩ := ZFSet.pair_mem_prod.mp hx
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hm, ha⟩⟩, p, hp, m, hm, a, ha,
      ⟨{p, ZFSet.pair m a}, by simp [ZFSet.pair], _, ZFSet.mem_pair.mpr (.inr rfl), rfl, rfl⟩,
      _, hx, rfl, h1⟩

private theorem table_rowOf {W₀ D₀ ρ : ZFSet.{u}} (h : Table (laverPoset M) grid tests W₀ D₀)
    {e : ℕ} (hρ : ∀ m a, ZFSet.pair (ZFSet.pair (zfNat e) m) a ∈ W₀ → ZFSet.pair m a ∈ ρ) :
    Table (laverPoset M) ZFSet.omega tests ρ (rowOf M D₀ e) := by
  refine ⟨ZFSet.sep_subset, fun {p q x} hq hx ↦ ?_, fun h1 h2 ↦ ?_, fun h1 ↦ ?_, fun p hp m hm ↦ ?_⟩
  · obtain ⟨-, y, hy, rfl⟩ : p ∈ laverP M ∧ ∃ y ∈ ZFSet.prod ZFSet.omega tests, x = y := by
      have := ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hx)
      exact ⟨this.1, x, this.2, rfl⟩
    obtain ⟨m, -, a, -, rfl⟩ := ZFSet.mem_prod.mp hy
    exact (mem_rowOf h).mpr (h.down hq ((mem_rowOf h).mp hx))
  · exact h.unique ((mem_rowOf h).mp h1) ((mem_rowOf h).mp h2)
  · exact hρ _ _ (h.small ((mem_rowOf h).mp h1))
  · obtain ⟨q, a, hq, h1⟩ := h.dense p hp (ZFSet.pair (zfNat e) m)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, hm⟩)
    exact ⟨q, a, hq, (mem_rowOf h).mpr h1⟩

/-- **The list of all names of sequences of tests in the submodel.** The first `c` rows are those of
a given table. -/
theorem LaverModel.exists_list (h : LaverModel M θ N I) (hA : tests ∈ N) (hR : rates ∈ N)
    {W₀ D₀ : ZFSet.{u}} (hD₀ : D₀ ∈ N) (hT : Table (laverPoset M) grid tests W₀ D₀)
    (hW : Rated rates W₀) (c : ℕ) : ∃ D ∈ M, ∃ (Row : ℕ → ZFSet.{u}) (r : ℕ → ℕ), IsList Row D ∧
      (∀ e, Row e ∈ N ∧ Table (laverPoset M) ZFSet.omega tests (rate (r e)) (Row e)) ∧
      (∀ e < c, Row e = rowOf M D₀ e) ∧ ∀ ρ ∈ rates, ∀ K ∈ N,
        Table (laverPoset M) ZFSet.omega tests ρ K → ∃ e ≥ c, Row e = K := by
  classical
  have hm := h.arith.model
  have hne := h.arith.nonempty
  have hω := h.arith.omega
  have hP := h.cond
  have hle := h.le
  have hgr := prod_mem_submodel hm hω hω
  have hJ := prod_mem_submodel hm hP (prod_mem_submodel hm hω hA)
  have hPM := hm.trans hP
  have hlM := hm.trans hle
  have hωM := hm.trans hω
  have hAM := hm.trans hA
  have hRM := hm.trans hR
  have hDM := hm.trans hD₀
  have hgM := hm.trans hgr
  have hJM := hm.trans hJ
  have hNM := hm.elem.1
  let S := ZFSet.sep (fun K ↦ ∃ ρ ∈ rates, TableB (laverP M) (laverPoset M).le
    (ZFSet.prod (laverP M) (ZFSet.prod ZFSet.omega tests)) ZFSet.omega tests ρ K) N
  have hS : S ∈ M := sep_mem_of_definable (by unfold TableB; zfdef) hNM
  have hSi {K : ZFSet.{u}} : K ∈ S ↔ K ∈ N ∧ ∃ e, Table (laverPoset M) ZFSet.omega tests (rate e)
      K := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨?_, ?_⟩)
    · rintro ⟨ρ, hρ, h1⟩
      obtain ⟨e, rfl⟩ := mem_rates.mp hρ
      exact ⟨e, tableB_iff.mp h1⟩
    · exact fun ⟨e, h1⟩ ↦ ⟨_, mem_rates.mpr ⟨e, rfl⟩, tableB_iff.mpr h1⟩
  have hSne : ZFSet.prod (laverP M) (ZFSet.prod ZFSet.omega
      {zfNat (encode (([], []) : Test))}) ∈ S := by
    refine hSi.mpr ⟨prod_mem_submodel hm hP (prod_mem_submodel hm hω ?_), 0, table_empty⟩
    have h0 := h.arith.nat (encode (([], []) : Test))
    have h1 := sep_mem_model hm hω (R := fun z ↦ z = zfNat (encode (([], []) : Test)))
      (by bdef hne)
    refine Eq.mp (congrArg (· ∈ N) (ZFSet.ext fun z ↦ ?_)) h1
    rw [ZFSet.mem_sep, ZFSet.mem_singleton]
    exact and_iff_right_of_imp fun h ↦ h ▸ zfNat_mem_omega _
  obtain ⟨f, hf, hff, hfs⟩ := ((isCountableIn_iff_empty_or_surj hS).mp
    (isCountableIn_of_subset hS hNM ZFSet.sep_subset hm.elem.2.1)).resolve_left
      fun h0 ↦ ZFSet.notMem_empty _ (h0 ▸ hSne)
  have hfn := isFunction_of_isFunc hff
  have hfS (j : ℕ) := apply_mem_codomain hff (zfNat_mem_omega j)
  have hfj (j : ℕ) : ZFSet.pair (zfNat j) (apply f (zfNat j)) ∈ f :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega j)
  let Row (e : ℕ) : ZFSet.{u} := if e < c then rowOf M D₀ e else apply f (zfNat (e - c))
  have h1 (e : ℕ) : ∃ r, Row e ∈ N ∧ Table (laverPoset M) ZFSet.omega tests (rate r) (Row e) := by
    unfold Row
    split_ifs with he
    · obtain ⟨ρ, hρ, h2⟩ := hW _ (zfNat_mem_omega e)
      obtain ⟨r, rfl⟩ := mem_rates.mp hρ
      have he' := h.arith.nat e
      exact ⟨r, sep_mem_model hm hJ (by bdef hne), table_rowOf hT h2⟩
    · obtain ⟨h2, r, h3⟩ := hSi.mp (hfS (e - c))
      exact ⟨r, h2, h3⟩
  choose r hr using h1
  have hA' := arithClosed_reals (V := M)
  obtain ⟨ρ, hρ, hρ'⟩ := exists_rel (M := M) (R := fun e x n ↦ ∃ (m : ℕ) (t : Test),
    encode (m, t) = x ∧ encode (e, m, t) = n) (by arith hA')
  obtain ⟨σ, hσ, hσ'⟩ := exists_rel (M := M) (R := fun m a x ↦ ∃ t : Test,
    encode t = a ∧ encode (m, t) = x) (by arith hA')
  obtain ⟨τ, hτ, hτ'⟩ := exists_rel (M := M) (R := fun c j e ↦ e = c + j) (by arith hA')
  have hcM : zfNat c ∈ M := hm.trans (h.arith.nat c)
  refine ⟨_, sep_mem_of_definable (P := fun z ↦ ∃ p ∈ laverP M, ∃ n ∈ ZFSet.omega,
    z = ZFSet.pair p n ∧ ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega,
      ∃ x ∈ ZFSet.omega, ZFSet.pair e (ZFSet.pair x n) ∈ ρ ∧ ZFSet.pair m (ZFSet.pair a x) ∈ σ ∧
        ((e ∈ zfNat c ∧ ZFSet.pair p (ZFSet.pair (ZFSet.pair e m) a) ∈ D₀) ∨
          ∃ j ∈ ZFSet.omega, ZFSet.pair (zfNat c) (ZFSet.pair j e) ∈ τ ∧ ∃ K ∈ S,
            ZFSet.pair j K ∈ f ∧ ZFSet.pair p (ZFSet.pair m a) ∈ K)) (by zfdef)
    (prod_mem hPM hωM), Row, r, fun p e m t ↦ ?_, hr, fun e he ↦ ite_eq_left he,
      fun ρ hρ K hK hKt ↦ ?_⟩
  · have h2 : ZFSet.pair p (ZFSet.pair (zfNat m) (zfNat (encode t))) ∈ Row e ↔
        (zfNat.{u} e ∈ zfNat.{u} c ∧
          ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat (encode t))) ∈ D₀) ∨
        ∃ j ∈ ZFSet.omega, ZFSet.pair (zfNat c) (ZFSet.pair j (zfNat e)) ∈ τ ∧ ∃ K ∈ S,
            ZFSet.pair j K ∈ f ∧ ZFSet.pair p (ZFSet.pair (zfNat m) (zfNat (encode t))) ∈ K := by
      unfold Row
      split_ifs with he
      · rw [mem_rowOf hT]
        refine ⟨fun h2 ↦ .inl ⟨zfNat_mem_iff.mpr he, h2⟩, ?_⟩
        rintro (h2 | ⟨j, hj, h2, -⟩)
        · exact h2.2
        · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
          have := (hτ' _ _ _).mp h2
          omega
      · constructor
        · exact fun h2 ↦ .inr ⟨_, zfNat_mem_omega (e - c), (hτ' _ _ _).mpr (by omega), _, hfS _,
            hfj _, h2⟩
        · rintro (h2 | ⟨j, hj, h2, K, -, h3, h4⟩)
          · exact (he (zfNat_mem_iff.mp h2.1)).elim
          · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
            obtain rfl : j = e - c := by
              have := (hτ' _ _ _).mp h2
              omega
            rwa [← hfn.2 _ _ _ h3 (hfj _)]
    rw [h2, Dec, ZFSet.mem_sep]
    constructor
    · rintro ⟨-, p', -, n, hn, he, e', he', m', hm', a, ha, x, hx, h3, h4, h5⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨e', rfl⟩ := mem_omega_iff.mp he'
      obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm'
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨m₁, t₁, rfl, h6⟩ := (hρ' _ _ _).mp h3
      obtain ⟨t₂, rfl, h7⟩ := (hσ' _ _ _).mp h4
      obtain ⟨rfl, h8⟩ := Prod.mk.inj (encode_injective h6)
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj h8
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective h7)
      exact h5
    · intro h3
      have hp : p ∈ laverP M := by
        rcases h3 with h3 | ⟨j, -, -, K, hK, -, h3⟩
        · exact (hT.mem h3.2).1
        · obtain ⟨-, r, h4⟩ := hSi.mp hK
          exact (h4.mem h3).1
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, zfNat_mem_omega _⟩, p, hp, _, zfNat_mem_omega _, rfl, _,
        zfNat_mem_omega e, _, zfNat_mem_omega m, _, zfNat_mem_omega _, _,
        zfNat_mem_omega (encode (m, t)), (hρ' _ _ _).mpr ⟨m, t, rfl, rfl⟩,
        (hσ' _ _ _).mpr ⟨t, rfl, rfl⟩, h3⟩
  · obtain ⟨e, rfl⟩ := mem_rates.mp hρ
    obtain ⟨j, hj, h2⟩ := hfs K (hSi.mpr ⟨hK, e, hKt⟩)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    refine ⟨c + j, Nat.le_add_right _ _, ?_⟩
    unfold Row
    rw [ite_eq_right (by omega), Nat.add_sub_cancel_left]
    exact hfn.2 _ _ _ (hfj j) h2

end TopologyByExample.Forcing.RandomKept
