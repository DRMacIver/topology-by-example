/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Arithmetic.Specialize
public import TopologyByExample.Forcing.Cardinals.FiniteUnion
public import TopologyByExample.Forcing.MeasuredQSet.Tests
public import TopologyByExample.Forcing.RandomGuess.Stage

/-!
# One stage in the construction of a random real, a slalom and a function

A stage is given by a set `G` of natural numbers, whose rows code countably many sets. It consists
of a point `y` of the Cantor space which passes all rows of finite weight, of a slalom `S` which
contains almost all values at `y` of each narrow sequence of finite sets given by a row, and of a
function `x` which avoids `S`, the slaloms and functions of all earlier stages and all slaloms given
by rows. The relation between the data and the stage is arithmetical, and stages exist.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PartitionTight CreatureQSet RandomGuess MeasuredQSet Encodable Filter
open scoped ENNReal

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-! ### Small sets of numbers -/

/-- The set has at most `c` elements. -/
@[expose] def Few (A : Set ℕ) (c : ℕ) : Prop :=
  ∀ L : List ℕ, L.Nodup → (∀ v : ℕ, v ∈ L → v ∈ A) → L.length ≤ c

/-- The description by lists. -/
theorem few_iff {A : Set ℕ} {c : ℕ} : Few A c ↔ A.encard ≤ c := by
  classical
  constructor
  · intro h
    by_contra hc
    obtain ⟨B, hB, hBc⟩ := Set.exists_subset_encard_eq (s := A) (k := ((c + 1 : ℕ) : ℕ∞)) (by
      rw [Nat.cast_add_one]
      exact Order.add_one_le_of_lt (not_le.mp hc))
    have hf : B.Finite := Set.finite_of_encard_eq_coe hBc
    have h1 := h hf.toFinset.toList (Finset.nodup_toList _) fun v hv ↦
      hB (hf.mem_toFinset.mp (Finset.mem_toList.mp hv))
    rw [Finset.length_toList] at h1
    rw [hf.encard_eq_coe_toFinset_card] at hBc
    have : hf.toFinset.card = c + 1 := by exact_mod_cast hBc
    omega
  · intro h L hL hA
    have h1 : (L.toFinset : Set ℕ) ⊆ A := fun v hv ↦ hA v (List.mem_toFinset.mp hv)
    have h2 := (Set.encard_le_encard h1).trans h
    rw [Set.encard_coe_eq_coe_finsetCard, List.toFinset_card_of_nodup hL] at h2
    exact_mod_cast h2

/-- Smaller sets have fewer elements. -/
theorem Few.mono {A B : Set ℕ} {c : ℕ} (h : Few B c) (hA : A ⊆ B) : Few A c :=
  fun L hL hv ↦ h L hL fun v hm ↦ hA (hv v hm)

/-- The values at the level `q` and the point `y` which are given by codes of triples. -/
@[expose] def vals (T : Set ℕ) (y : ℕ → Bool) (q : ℕ) : Set ℕ :=
  {v | ∃ k, encode (q, seg y k, v) ∈ T}

/-- The values at `y` are narrow from the place `e` on, with the exponent `e`. -/
@[expose] def Slender (T : Set ℕ) (y : ℕ → Bool) (e : ℕ) : Prop :=
  ∀ q : ℕ, e ≤ q → ∀ L : List ℕ, L.Nodup → (∀ v : ℕ, v ∈ L → v ∈ vals T y q) →
    ∃ l : ℕ, L.length ≤ 2 ^ l ∧ l ^ (e + 1) ≤ Num.k q ^ e

/-- Values in terms of the set of ones of the point. -/
private theorem mem_vals {T Y : Set ℕ} {q v : ℕ} :
    v ∈ vals T (pt Y) q ↔ ∃ c : Str, Pre Y c ∧ encode (q, c, v) ∈ T :=
  ⟨fun ⟨k, h⟩ ↦ ⟨_, pre_iff.mpr (by simp), h⟩, fun ⟨c, hc, h⟩ ↦ ⟨c.length, pre_iff.mp hc ▸ h⟩⟩

/-! ### Stages -/

/-- The slaloms which the function should avoid: the rows, the slaloms and the functions of earlier
stages, and the slalom of the stage itself. -/
@[expose] def goals (G S : Set ℕ) (j q : ℕ) : Set ℕ := {v |
  (j.unpair.1 = 0 ∧ v ∈ row (row G j.unpair.2) q) ∨
  (j.unpair.1 = 1 ∧ v ∈ row (row (row G j.unpair.2) 1) q) ∨
  (j.unpair.1 = 2 ∧ v ∈ row (row (row G j.unpair.2) 2) q) ∨ (j.unpair.1 = 3 ∧ v ∈ row S q)}

/-- All the local requirements on a stage apart from the way in which later values
miss the slalom. -/
structure StageData (G U : Set ℕ) : Prop where
  pass : ∀ n : ℕ, weight (strings (row G n)) ≠ ∞ → Passes (ptY U) (strings (row G n))
  catch_ : ∀ n e : ℕ, Slender (row G n) (ptY U) e → ∃ m : ℕ, ∀ q : ℕ, m ≤ q →
    ∀ v : ℕ, v ∈ vals (row G n) (ptY U) q → v ∈ row (row U 1) q
  value : ∀ q : ℕ, ∃ v : ℕ, v < Num.P q ∧ ∀ w : ℕ, w ∈ row (row U 2) q ↔ w = v
  avoid : ∀ j e : ℕ, (∀ q : ℕ, e ≤ q → Few (goals G (row U 1) j q) (Num.s q)) →
    ∃ m : ℕ, ∀ q : ℕ, m ≤ q → ∀ v : ℕ, v ∈ row (row U 2) q → ¬ v ∈ goals G (row U 1) j q

/-- With a small slalom, later values will automatically miss it. -/
structure IsStage (G U : Set ℕ) : Prop extends StageData G U where
  few : ∀ q : ℕ, Few (row (row U 1) q) (Num.s q)

private theorem primrec_code : Primrec fun p : ℕ × Str × ℕ ↦ encode p := Primrec.encode

/-- The common stage requirements are arithmetic uniformly in both codes. -/
theorem uar_stageData : UAr V fun G U (_ : ℕ) ↦ StageData G U := by
  have hp : Primrec₂ Nat.pair := Primrec₂.natPair
  have hP := Primrec.nat_iff.mpr Num.primrec_P
  have hs := Primrec.nat_iff.mpr Num.primrec_s
  have hk : Primrec Num.k := Num.primrec_k'
  have hn := UAr.nodup (V := V) (α := ℕ)
  have hpre : UAr V fun _ U (c : Str) ↦ Pre (row U 0) c := by
    simp only [Pre, row, Set.mem_ofPred_eq]
    uarith [hp]
  have h₁ : UAr V fun G U (_ : ℕ) ↦ ∀ n : ℕ, weight (strings (row G n)) ≠ ∞ →
      Passes (ptY U) (strings (row G n)) := by
    have hrow : UAr V fun G _ (p : ℕ × Str) ↦ p.2 ∈ strings (row G p.1) := by
      simp only [strings, row, Set.mem_ofPred_eq]
      uarith [hp]
    obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr V Q ∧
      ∀ G U s, Pre (row U 0) s ↔ Q G U s := ⟨_, hpre, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨Q', hQ', h'⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × Str → Prop, UAr V Q ∧
      ∀ G U n s, s ∈ strings (row G n) ↔ Q G U (n, s) := ⟨_, hrow, fun _ _ _ _ ↦ Iff.rfl⟩
    have h2 : UAr V fun G U (n : ℕ) ↦ weight (strings (row G n)) ≠ ∞ →
        Passes (ptY U) (strings (row G n)) := by
      refine UAr.imp (uar_small (F := fun G _ n ↦ strings (row G n)) hrow)
        (UAr.of_iff (R := fun G U (n : ℕ) ↦ ∃ m : ℕ, ∀ s : Str, Q G U s → m ≤ s.length →
          ¬ Q' G U (n, s)) ?_ fun G U n ↦ by simp only [ptY, passes_iff, h G U, h' G U])
      uarith [hQ, hQ']
    exact UAr.all (α := ℕ) (P := fun G U _ n ↦ weight (strings (row G n)) ≠ ∞ →
      Passes (ptY U) (strings (row G n))) (h2.comp (α := ℕ × ℕ) .snd)
  have h₃ : UAr V fun G U (_ : ℕ) ↦ ∀ n e : ℕ, Slender (row G n) (ptY U) e → ∃ m : ℕ, ∀ q : ℕ,
      m ≤ q → ∀ v : ℕ, v ∈ vals (row G n) (ptY U) q → v ∈ row (row U 1) q := by
    have h1 : UAr V fun G U (p : ℕ × ℕ × ℕ) ↦ p.2.2 ∈ vals (row G p.1) (ptY U) p.2.1 := by
      obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr V Q ∧
        ∀ G U s, Pre (row U 0) s ↔ Q G U s := ⟨_, hpre, fun _ _ _ ↦ Iff.rfl⟩
      refine UAr.of_iff (R := fun G U (p : ℕ × ℕ × ℕ) ↦ ∃ c : Str, Q G U c ∧
        Nat.pair p.1 (encode (p.2.1, c, p.2.2)) ∈ G) ?_ fun G U p ↦ by
          rw [ptY, mem_vals]
          exact exists_congr fun c ↦ and_congr (h ..).symm Iff.rfl
      uarith [hQ, hp, primrec_code]
    obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × ℕ × ℕ → Prop, UAr V Q ∧
      ∀ G U n q v, v ∈ vals (row G n) (ptY U) q ↔ Q G U (n, q, v) :=
        ⟨_, h1, fun _ _ _ _ _ ↦ Iff.rfl⟩
    simp only [Slender, h]
    simp only [row, row, Set.mem_ofPred_eq]
    uarith [hQ, hp, hn, hk, CreatureQSet.Num.primrec_pow]
  have h₄ : UAr V fun G U (_ : ℕ) ↦ ∀ q : ℕ, ∃ v : ℕ, v < Num.P q ∧
      ∀ w : ℕ, w ∈ row (row U 2) q ↔ w = v := by
    simp only [row, row, Set.mem_ofPred_eq]
    uarith [hp, hP]
  have h₅ : UAr V fun G U (_ : ℕ) ↦ ∀ j e : ℕ,
      (∀ q : ℕ, e ≤ q → Few (goals G (row U 1) j q) (Num.s q)) →
        ∃ m : ℕ, ∀ q : ℕ, m ≤ q → ∀ v : ℕ, v ∈ row (row U 2) q →
          ¬ v ∈ goals G (row U 1) j q := by
    have h1 : UAr V fun G U (p : ℕ × ℕ × ℕ) ↦ p.2.2 ∈ goals G (row U 1) p.1 p.2.1 := by
      simp only [goals, row, row, Set.mem_ofPred_eq]
      uarith [hp, Primrec.unpair]
    obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × ℕ × ℕ → Prop, UAr V Q ∧
      ∀ G U j q v, v ∈ goals G (row U 1) j q ↔ Q G U (j, q, v) := ⟨_, h1, fun _ _ _ _ _ ↦ Iff.rfl⟩
    simp only [Few, h]
    simp only [row, row, Set.mem_ofPred_eq]
    uarith [hQ, hp, hn, hs]
  exact (h₁.and (h₃.and (h₄.and h₅))).of_iff fun G U _ ↦
    ⟨fun ⟨h₁, h₃, h₄, h₅⟩ ↦ ⟨h₁, h₃, h₄, h₅⟩, fun h ↦ ⟨h.pass, h.catch_, h.value, h.avoid⟩⟩

/-- **The relation is definable in the model.** -/
theorem definable_isStage : ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V P ∧
    ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (P (natSet G) (natSet U) ↔ IsStage G U) := by
  have h : UAr V fun _ U (_ : ℕ) ↦ ∀ q : ℕ, Few (row (row U 1) q) (Num.s q) := by
    simp only [Few, row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair, UAr.nodup (V := V) (α := ℕ), Primrec.nat_iff.mpr Num.primrec_s]
  exact UAr.definable ((uar_stageData.and h).of_iff fun G U _ ↦
    ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.toStageData, h.few⟩⟩)

/-! ### Existence -/

private theorem ar_few {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {α : Type*} [Primcodable α]
    {A : α → Set ℕ} (hA : Ar 𝒩 fun p : α × ℕ ↦ p.2 ∈ A p.1) {c : α → ℕ} (hc : Primrec c) :
    Ar 𝒩 fun a ↦ Few (A a) (c a) := by
  have hn := Ar.nodup (α := ℕ) h𝒩
  obtain ⟨Q, hQ, h⟩ : ∃ Q : α × ℕ → Prop, Ar 𝒩 Q ∧ ∀ a v, v ∈ A a ↔ Q (a, v) :=
    ⟨_, hA, fun _ _ ↦ Iff.rfl⟩
  simp only [Few, h]
  arith h𝒩 [hQ, hn, hc]

/-- **A slalom which almost contains countably many narrow ones.** -/
private theorem exists_slot {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {F : ℕ → ℕ → Set ℕ}
    {cap : ℕ → ℕ} (hs : Primrec cap)
    (hcap : ∀ {f}, Narrow f → ∀ᶠ q in atTop, f q ≤ cap q)
    (hF : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ p.2 ∈ F p.1.1 p.1.2) : ∃ S ∈ 𝒩,
      (∀ q, Few (row S q) (cap q)) ∧ ∀ n e : ℕ, (∀ q, e ≤ q → ∀ L : List ℕ, L.Nodup →
        (∀ v : ℕ, v ∈ L → v ∈ F n q) → ∃ l : ℕ, L.length ≤ 2 ^ l ∧ l ^ (e + 1) ≤ Num.k q ^ e) →
          ∃ m, ∀ q, m ≤ q → F n q ⊆ row S q := by
  classical
  have hk : Primrec Num.k := Num.primrec_k'
  let H (n q e : ℕ) : Prop := ∀ q' : ℕ, e ≤ q' → ∀ L : List ℕ, L.Nodup →
    (∀ v : ℕ, v ∈ L → v ∈ F n q') → ∃ l : ℕ, L.length ≤ 2 ^ l ∧ l ^ (e + 1) ≤ Num.k q' ^ e
  let B (m q : ℕ) : Set ℕ := {v | ∃ n : ℕ, n < m ∧ (∃ e : ℕ, e ≤ q ∧ H n q e) ∧ v ∈ F n q}
  have hB : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ p.2 ∈ B p.1.1 p.1.2 := by
    have hn := Ar.nodup (α := ℕ) h𝒩
    obtain ⟨Q, hQ, h⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 Q ∧ ∀ n q v, v ∈ F n q ↔ Q ((n, q), v) :=
      ⟨_, hF, fun _ _ _ ↦ Iff.rfl⟩
    simp only [B, H, h, Set.mem_ofPred_eq]
    arith h𝒩 [hQ, hn, hk, CreatureQSet.Num.primrec_pow]
  let S : Set ℕ := {n | ∃ m : ℕ, m ≤ n.unpair.1 ∧ Few (B m n.unpair.1) (cap n.unpair.1) ∧
    n.unpair.2 ∈ B m n.unpair.1}
  have hS : S ∈ 𝒩 := by
    refine mem_of_ar ?_
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧
        ∀ m q, Few (B m q) (cap q) ↔ Q (m, q) :=
      ⟨_, ar_few h𝒩 (A := fun p : ℕ × ℕ ↦ B p.1 p.2) hB (hs.comp .snd), fun _ _ ↦ Iff.rfl⟩
    obtain ⟨Q', hQ', h'⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 Q ∧
      ∀ n q v, v ∈ B n q ↔ Q ((n, q), v) := ⟨_, hB, fun _ _ _ ↦ Iff.rfl⟩
    simp only [S, Set.mem_ofPred_eq, h, h']
    arith h𝒩 [hQ, hQ', Primrec.unpair]
  have hSm {q v : ℕ} : v ∈ row S q ↔ ∃ m ≤ q, Few (B m q) (cap q) ∧ v ∈ B m q := by
    simp [row, S]
  refine ⟨S, hS, fun q ↦ ?_, fun n e hn ↦ ?_⟩
  · by_cases hq : ∃ m ≤ q, Few (B m q) (cap q)
    · let m := Nat.findGreatest (fun m ↦ Few (B m q) (cap q)) q
      obtain ⟨m', hm', h1⟩ := hq
      have hm : Few (B m q) (cap q) := Nat.findGreatest_spec (P := fun m ↦
        Few (B m q) (cap q)) hm' h1
      refine hm.mono fun v hv ↦ ?_
      obtain ⟨i, hi, h2, k, hk, h3⟩ := hSm.mp hv
      exact ⟨k, hk.trans_le (Nat.le_findGreatest hi h2), h3⟩
    · refine few_iff.mpr ?_
      have : row S q = ∅ := Set.eq_empty_of_forall_notMem fun v hv ↦ by
        obtain ⟨i, hi, h2, -⟩ := hSm.mp hv
        exact hq ⟨i, hi, h2⟩
      simp [this]
  · -- the first `n + 1` sequences together are narrow
    have key (m : ℕ) : ∀ᶠ q in atTop, Few (B m q) (cap q) := by
      have h1 : ∃ f : ℕ → ℕ, Narrow f ∧ ∀ᶠ q in atTop, (B m q).encard ≤ f q := by
        induction m with
        | zero =>
          refine ⟨_, narrow_two_pow 0, .of_forall fun q ↦ ?_⟩
          have : B 0 q = ∅ := Set.eq_empty_of_forall_notMem fun v ⟨n, hn, _⟩ ↦ Nat.not_lt_zero _ hn
          simp [this]
        | succ m ih =>
          obtain ⟨f, hf, hfB⟩ := ih
          have hsub (q : ℕ) : B (m + 1) q ⊆ B m q ∪ {v | (∃ e ≤ q, H m q e) ∧ v ∈ F m q} := by
            rintro v ⟨n, hn, h⟩
            rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hn | rfl
            · exact .inl ⟨n, hn, h⟩
            · exact .inr h
          by_cases hm : ∃ e, H m 0 e
          · obtain ⟨e, he⟩ := hm
            refine ⟨_, hf.add (narrow_width e), ?_⟩
            filter_upwards [hfB, eventually_ge_atTop e] with q h2 h3
            refine (Set.encard_le_encard (hsub q)).trans ((Set.encard_union_le _ _).trans ?_)
            rw [Nat.cast_add]
            refine add_le_add h2 ((Set.encard_le_encard (t := F m q) fun _ ↦ And.right).trans ?_)
            refine few_iff.mp ?_
            exact fun L hL hv ↦ narrowAt_iff.mp (he q h3 L hL hv)
          · refine ⟨f, hf, hfB.mono fun q h2 ↦ (Set.encard_le_encard ?_).trans h2⟩
            intro v hv
            rcases hsub q hv with h | ⟨⟨e, -, he⟩, -⟩
            · exact h
            · exact (hm ⟨e, he⟩).elim
      obtain ⟨f, hf, h1⟩ := h1
      filter_upwards [h1, hcap hf] with q h2 h3
      exact few_iff.mpr (h2.trans (Nat.cast_le.mpr h3))
    obtain ⟨m, hm⟩ := eventually_atTop.mp (key (n + 1))
    refine ⟨max m (max e (n + 1)), fun q hq v hv ↦ hSm.mpr ⟨n + 1, by omega, hm q (by omega), n,
      by omega, ⟨e, by omega, hn⟩, hv⟩⟩

/-- **A function which avoids countably many slaloms.** At each place we can impose an
arithmetic restriction, provided it leaves enough possible values. -/
private theorem exists_avoiding {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {F : ℕ → ℕ → Set ℕ}
    (hF : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ p.2 ∈ F p.1.1 p.1.2)
    {R : ℕ × ℕ → Prop} (hR : Ar 𝒩 R)
    (hr : ∀ q, ↑((q + 1) * Num.s q + 1 : ℕ) ≤ {v | v < Num.P q ∧ R (q, v)}.encard) :
    ∃ x : ℕ → ℕ, (Ar 𝒩 fun p : ℕ × ℕ ↦ x p.1 = p.2) ∧ (∀ q, x q < Num.P q ∧ R (q, x q)) ∧
        ∀ j e : ℕ, (∀ q, e ≤ q → Few (F j q) (Num.s q)) → ∃ m, ∀ q, m ≤ q → x q ∉ F j q := by
  classical
  have hP := Primrec.nat_iff.mpr Num.primrec_P
  have hs := Primrec.nat_iff.mpr Num.primrec_s
  have h1 := ar_few h𝒩 (A := fun p : ℕ × ℕ ↦ F p.1 p.2) hF
    (hs.comp (Primrec.snd : Primrec (Prod.snd : ℕ × ℕ → ℕ)))
  obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ j q, Few (F j q) (Num.s q) ↔ Q (j, q) :=
    ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Q', hQ', h'⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 Q ∧ ∀ n q v, v ∈ F n q ↔ Q ((n, q), v) :=
    ⟨_, hF, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨x, hx, hxs⟩ := exists_fun h𝒩 (R := fun q v : ℕ ↦ (v < Num.P q ∧ R (q, v)) ∧
    ∀ j : ℕ, j ≤ q → Few (F j q) (Num.s q) → ¬ v ∈ F j q)
    (by simp only [h, h']; arith h𝒩 [hQ, hQ', hP, hR]) fun q ↦ by
      by_contra! hc
      have h2 : {v | v < Num.P q ∧ R (q, v)} ⊆ ⋃ i ∈ {i | i < q + 1},
          {v | Few (F i q) (Num.s q) ∧ v ∈ F i q} := by
        rintro v ⟨hv, hv'⟩
        obtain ⟨i, hi, hif, hiF⟩ := hc v ⟨hv, hv'⟩
        exact Set.mem_iUnion₂.mpr ⟨i, Nat.lt_succ_of_le hi, hif, hiF⟩
      have h3 : (((q + 1) * Num.s q + 1 : ℕ) : ℕ∞) ≤ ((q + 1) * Num.s q : ℕ) := by
        refine (hr q).trans ((Set.encard_le_encard h2).trans
          (encard_biUnion_le_mul (Set.Nat.encard_range _).le fun i _ ↦ ?_))
        by_cases hf : Few (F i q) (Num.s q)
        · exact (Set.encard_le_encard (t := F i q) fun _ ↦ And.right).trans (few_iff.mp hf)
        · simp [hf]
      exact Nat.not_succ_le_self _ (Nat.cast_le.mp h3)
  exact ⟨x, hx, fun q ↦ (hxs q).1, fun j e he ↦ ⟨max j e, fun q hq ↦
    (hxs q).2 j (by omega) (he q (by omega))⟩⟩

/-- First choose the random point and a cover of its slender tests. The width of the
cover can be any primitive recursive bound dominating the narrow widths. -/
theorem exists_cover {G : Set ℕ} (hG : G ∈ reals V) {cap : ℕ → ℕ} (hs : Primrec cap)
    (hcap : ∀ {f}, Narrow f → ∀ᶠ q in atTop, f q ≤ cap q) :
    ∃ y : ℕ → Bool, (Ar (reals V) fun n ↦ y n = true) ∧
      (∀ n, weight (strings (row G n)) ≠ ∞ → Passes y (strings (row G n))) ∧
      ∃ S ∈ reals V, (∀ q, Few (row S q) (cap q)) ∧
        ∀ n e, Slender (row G n) y e → ∃ m, ∀ q ≥ m, vals (row G n) y q ⊆ row S q := by
  have hA := arithClosed_reals (V := V)
  have hGA := ar_mem hG
  have hp : Primrec₂ Nat.pair := Primrec₂.natPair
  obtain ⟨y, hy, hyG⟩ := exists_passes hA (F := fun n ↦ strings (row G n)) (by
    simp only [strings, row, Set.mem_ofPred_eq]
    arith hA [hGA, hp])
  let Y : Set ℕ := {i | y i = true}
  have hYy : pt Y = y := pt_ones y
  obtain ⟨S, hS, hSf, hSc⟩ := exists_slot hA (F := fun n ↦ vals (row G n) y) hs hcap (by
    have : Ar (reals V) fun p : (ℕ × ℕ) × ℕ ↦ ∃ c : Str, (∀ i : ℕ, i < c.length →
        (c[i]? = some true → y i = true) ∧ (y i = true → c[i]? = some true)) ∧
        Nat.pair p.1.1 (encode (p.1.2, c, p.2)) ∈ G := by arith hA [hy, hGA, hp, primrec_code]
    refine this.of_iff fun p ↦ ?_
    rw [← hYy, mem_vals]
    exact exists_congr fun c ↦ and_congr (forall₂_congr fun i _ ↦ by
      rw [hYy]
      exact iff_def.symm) Iff.rfl)
  exact ⟨y, hy, hyG, S, hS, hSf, hSc⟩

/-- Choose the avoiding function and code a whole stage. Row three stores optional extra
data that can be used to impose restrictions on the words at later stages. -/
theorem exists_stageData {G S Z : Set ℕ} {y : ℕ → Bool} (hG : G ∈ reals V)
    (hy : Ar (reals V) fun n ↦ y n = true)
    (hyG : ∀ n, weight (strings (row G n)) ≠ ∞ → Passes y (strings (row G n)))
    (hS : S ∈ reals V) (hZ : Z ∈ reals V)
    (hSc : ∀ n e, Slender (row G n) y e → ∃ m, ∀ q ≥ m, vals (row G n) y q ⊆ row S q)
    {R : ℕ × ℕ → Prop} (hR : Ar (reals V) R)
    (hr : ∀ q, ↑((q + 1) * Num.s q + 1 : ℕ) ≤ {v | v < Num.P q ∧ R (q, v)}.encard) :
    ∃ U ∈ reals V, StageData G U ∧ row U 1 = S ∧ row U 3 = Z ∧
      ∀ q v, v ∈ row (row U 2) q → R (q, v) := by
  have hA := arithClosed_reals (V := V)
  have hGA := ar_mem hG
  have hZA := ar_mem hZ
  have hp : Primrec₂ Nat.pair := Primrec₂.natPair
  have hSA := ar_mem hS
  obtain ⟨x, hx, hxP, hxG⟩ := exists_avoiding hA (F := goals G S) (by
    simp only [goals, row, row, Set.mem_ofPred_eq]
    arith hA [hGA, hSA, hp, Primrec.unpair]) hR hr
  let U : Set ℕ := {n | (n.unpair.1 = 0 ∧ y n.unpair.2 = true) ∨
    (n.unpair.1 = 1 ∧ n.unpair.2 ∈ S) ∨
    (n.unpair.1 = 2 ∧ x n.unpair.2.unpair.1 = n.unpair.2.unpair.2) ∨
    (n.unpair.1 = 3 ∧ n.unpair.2 ∈ Z)}
  have hU : U ∈ reals V := by
    refine mem_of_ar ?_
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals V) Q ∧ ∀ q v, x q = v ↔ Q (q, v) :=
      ⟨_, hx, fun _ _ ↦ Iff.rfl⟩
    simp only [U, Set.mem_ofPred_eq, h]
    arith hA [hy, hSA, hZA, hQ, Primrec.unpair]
  have h0 : ptY U = y := by
    refine Eq.trans ?_ (pt_ones y)
    simp [ptY, row, U]
  have h1 : row U 1 = S := by simp [row, U]
  have h2 (q : ℕ) : row (row U 2) q = {x q} := by
    ext v
    change Nat.pair 2 (Nat.pair q v) ∈ U ↔ v = x q
    simp [U, eq_comm (a := v)]
  refine ⟨U, hU, ⟨?_, ?_, ?_, ?_⟩, h1, by simp [row, U], ?_⟩
  · rw [h0]; exact hyG
  · rw [h0, h1]
    exact fun n e h ↦ (hSc n e h).imp fun m hm q hq v hv ↦ hm q hq hv
  · exact fun q ↦ ⟨x q, (hxP q).1, fun w ↦ by rw [h2]; rfl⟩
  · intro j e h
    rw [h1] at h ⊢
    refine (hxG j e h).imp fun m hm q hq v hv ↦ ?_
    rw [h2] at hv
    exact hv ▸ hm q hq
  · intro q v hv
    rw [h2, Set.mem_singleton_iff] at hv
    exact hv ▸ (hxP q).2

/-- **There is a stage for all data in the model.** -/
theorem exists_isStage {G : Set ℕ} (hG : G ∈ reals V) : ∃ U ∈ reals V, IsStage G U := by
  obtain ⟨y, hy, hyG, S, hS, hSf, hSc⟩ := exists_cover hG (Primrec.nat_iff.mpr Num.primrec_s)
    (fun hf ↦ (hf.eventually_pow_le 0).mono fun q hq ↦ by
      rw [pow_zero, pow_one] at hq
      exact hq.trans (Num.s'_mul q ▸ Nat.le_mul_of_pos_left _ (Nat.two_pow_pos _)))
  obtain ⟨U, hU, hd, h1, -⟩ := exists_stageData hG hy hyG hS hS hSc
    (R := fun _ ↦ 0 = (0 : ℕ)) (Ar.eq arithClosed_reals (.const 0) (.const 0)) fun q ↦ by
      simp only [and_true, Set.Nat.encard_range, Nat.cast_le]
      exact lt_of_le_of_lt (Nat.mul_le_mul_left _ (Nat.le_succ _)) (Num.mul_s_lt q)
  exact ⟨U, hU, hd, h1 ▸ hSf⟩

end TopologyByExample.Forcing.MeasuredModel
