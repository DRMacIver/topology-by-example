/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.MeasureLimit
public import TopologyByExample.Forcing.AlphaModels.SummablePoset

/-!
# Good approximations for the poset of strings

Let `A` be a relation between stems and finite measures. Suppose that each assignment of sets of
finite weight in an arithmetically closed family allows an extension `t` of the stem `s` such that
`A t i` for some `i`. If the good measures contain those given by `A` and are closed under the
limits of `exists_limit`, then some measure is good for `s` (`exists_good`). Indeed otherwise the
one-step extensions with a good measure form sets of finite weight, and avoiding them gives a
contradiction.

The file also shows that the relations between measures which occur here are arithmetical.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open PartitionTight RandomGuess Encodable
open scoped ENNReal

/-- The inequality `net f a + net E a ≤ net g a + 1 / k`, where all denominators are positive. -/
def Lin (f E g : Code) (k : ℕ) (a : Set ℕ) : Prop :=
  0 < f.2 ∧ 0 < E.2 ∧ 0 < g.2 ∧ 0 < k ∧ net f a + net E a ≤ net g a + 1 / k

/-- The code of the zero measure. -/
def zeroCode : Code := ([], 1)

@[simp] theorem net_zeroCode (a : Set ℕ) : net zeroCode a = 0 := by simp [net, zeroCode]

theorem net_congr {f : Code} {a b : Set ℕ} (h : ∀ i ∈ f.1, i ∈ a ↔ i ∈ b) : net f a = net f b := by
  unfold net
  congr 2
  refine List.map_congr_left fun i hi ↦ ?_
  have := h i hi
  by_cases hb : i ∈ b <;> simp [side, this, hb]

theorem Lin.congr {f E g : Code} {k : ℕ} {a b : Set ℕ} (h : Lin f E g k a)
    (h1 : ∀ i ∈ f.1, i ∈ a ↔ i ∈ b) (h2 : ∀ i ∈ E.1, i ∈ a ↔ i ∈ b)
    (h3 : ∀ i ∈ g.1, i ∈ a ↔ i ∈ b) : Lin f E g k b := by
  rwa [Lin, ← net_congr h1, ← net_congr h2, ← net_congr h3]

/-- The number of terms of the first list which belong to the second. -/
def cnt (l a : List ℕ) : ℕ := (l.filter fun i ↦ i ∈ a).length

theorem primrec_cnt : Primrec₂ cnt := by
  have h : PrimrecRel fun (i : ℕ) (a : List ℕ) ↦ i ∈ a := by
    have := PrimrecRel.exists_mem_list (R := fun (j : ℕ) (i : ℕ) ↦ j = i) Primrec.eq
    exact ((this.comp Primrec.snd Primrec.fst).of_eq fun p ↦ by simp)
  exact Primrec.list_length.comp (PrimrecRel.listFilter h)

theorem net_list (f : Code) (a : List ℕ) :
    net f {i | i ∈ a} = (2 * cnt f.1 a - f.1.length) / (2 * f.2) := by
  have (l : List ℕ) : (l.map (side {i | i ∈ a})).sum = (2 * cnt l a - l.length) / 2 := by
    induction l with
    | nil => simp [cnt]
    | cons i l ih =>
      rw [List.map_cons, List.sum_cons, ih]
      by_cases h : i ∈ a
      · simp only [side, Set.mem_ofPred_eq, h, ite_true, cnt, List.filter_cons, decide_true,
          List.length_cons]
        push_cast
        ring
      · simp only [side, Set.mem_ofPred_eq, h, ite_false, cnt, List.filter_cons, decide_false,
          List.length_cons, Bool.false_eq_true]
        push_cast
        ring
  rw [net, this]
  rcases eq_or_ne (f.2 : ℝ) 0 with h | h
  · simp [h]
  · field_simp

/-- For finite sets the inequality is one between natural numbers. -/
theorem lin_list (f E g : Code) (k : ℕ) (a : List ℕ) : Lin f E g k {i | i ∈ a} ↔
    0 < f.2 ∧ 0 < E.2 ∧ 0 < g.2 ∧ 0 < k ∧
      2 * cnt f.1 a * (E.2 * g.2 * k) + 2 * cnt E.1 a * (f.2 * g.2 * k) +
        g.1.length * (f.2 * E.2 * k) ≤
      2 * cnt g.1 a * (f.2 * E.2 * k) + f.1.length * (E.2 * g.2 * k) +
        E.1.length * (f.2 * g.2 * k) + 2 * (f.2 * E.2 * g.2) := by
  refine and_congr_right fun h1 ↦ and_congr_right fun h2 ↦ and_congr_right fun h3 ↦
    and_congr_right fun h4 ↦ ?_
  have h1 : (0 : ℝ) < f.2 := by exact_mod_cast h1
  have h2 : (0 : ℝ) < E.2 := by exact_mod_cast h2
  have h3 : (0 : ℝ) < g.2 := by exact_mod_cast h3
  have h4 : (0 : ℝ) < k := by exact_mod_cast h4
  rw [← @Nat.cast_le ℝ, net_list, net_list, net_list, ← sub_nonneg,
    ← mul_nonneg_iff_of_pos_right (show (0 : ℝ) < 2 * f.2 * E.2 * g.2 * k by positivity)]
  conv_rhs => rw [← sub_nonneg]
  refine iff_of_eq (congrArg _ ?_)
  push_cast
  field_simp
  ring

/-- The inequality for finite sets is primitive recursive. -/
theorem primrec_lin : PrimrecPred fun p : (Code × Code × Code) × ℕ × List ℕ ↦
    Lin p.1.1 p.1.2.1 p.1.2.2 p.2.1 {i | i ∈ p.2.2} := by
  have hf : Primrec fun p : (Code × Code × Code) × ℕ × List ℕ ↦ p.1.1 := by
    exact Primrec.fst.comp .fst
  have hE : Primrec fun p : (Code × Code × Code) × ℕ × List ℕ ↦ p.1.2.1 :=
    Primrec.fst.comp (Primrec.snd.comp .fst)
  have hg : Primrec fun p : (Code × Code × Code) × ℕ × List ℕ ↦ p.1.2.2 :=
    Primrec.snd.comp (Primrec.snd.comp .fst)
  have hk : Primrec fun p : (Code × Code × Code) × ℕ × List ℕ ↦ p.2.1 := Primrec.fst.comp .snd
  have ha : Primrec fun p : (Code × Code × Code) × ℕ × List ℕ ↦ p.2.2 := Primrec.snd.comp .snd
  have q {F : (Code × Code × Code) × ℕ × List ℕ → Code} (h : Primrec F) :
      Primrec fun p ↦ (F p).2 := Primrec.snd.comp h
  have l {F : (Code × Code × Code) × ℕ × List ℕ → Code} (h : Primrec F) :
      Primrec fun p ↦ (F p).1.length := Primrec.list_length.comp (Primrec.fst.comp h)
  have c {F : (Code × Code × Code) × ℕ × List ℕ → Code} (h : Primrec F) :
      Primrec fun p ↦ 2 * cnt (F p).1 p.2.2 :=
    Primrec.nat_mul.comp (.const 2) (primrec_cnt.comp (Primrec.fst.comp h) ha)
  have m {F G : (Code × Code × Code) × ℕ × List ℕ → ℕ} (h : Primrec F) (h' : Primrec G) :
      Primrec fun p ↦ F p * G p := Primrec.nat_mul.comp h h'
  have s {F G : (Code × Code × Code) × ℕ × List ℕ → ℕ} (h : Primrec F) (h' : Primrec G) :
      Primrec fun p ↦ F p + G p := Primrec.nat_add.comp h h'
  have z : Primrec fun _ : (Code × Code × Code) × ℕ × List ℕ ↦ 0 := Primrec.const 0
  refine PrimrecPred.of_eq ?_ fun p ↦ (lin_list _ _ _ _ _).symm
  refine (Primrec.nat_lt.comp z (q hf)).and ((Primrec.nat_lt.comp z (q hE)).and
    ((Primrec.nat_lt.comp z (q hg)).and ((Primrec.nat_lt.comp z hk).and
      (Primrec.nat_le.comp ?_ ?_))))
  · exact s (s (m (c hf) (m (m (q hE) (q hg)) hk)) (m (c hE) (m (m (q hf) (q hg)) hk)))
      (m (l hg) (m (m (q hf) (q hE)) hk))
  · exact s (s (s (m (c hg) (m (m (q hf) (q hE)) hk)) (m (l hf) (m (m (q hE) (q hg)) hk)))
      (m (l hE) (m (m (q hf) (q hg)) hk))) (m (.const 2) (m (m (q hf) (q hE)) (q hg)))

/-- The inequality for arbitrary sets is given by a bounded formula. -/
theorem par_lin : PAr.{u} fun G _ (p : (Code × Code × Code) × ℕ) ↦
    Lin p.1.1 p.1.2.1 p.1.2.2 p.2 G := by
  have h1 : PAr.{u} fun _ _ (p : ((Code × Code × Code) × ℕ) × List ℕ) ↦
      Lin p.1.1.1 p.1.1.2.1 p.1.1.2.2 p.1.2 {i | i ∈ p.2} :=
    (PAr.prim primrec_lin).comp (f := fun p : ((Code × Code × Code) × ℕ) × List ℕ ↦
      (p.1.1, p.1.2, p.2)) (by parith)
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → ((Code × Code × Code) × ℕ) × List ℕ → Prop,
      PAr.{u} Q ∧ ∀ G U p a, Lin p.1.1 p.1.2.1 p.1.2.2 p.2 {i | i ∈ a} ↔ Q G U (p, a) :=
    ⟨_, h1, fun _ _ _ _ ↦ Iff.rfl⟩
  have h2 : PAr.{u} fun G U (p : (Code × Code × Code) × ℕ) ↦ ∃ a : List ℕ,
      (∀ i : ℕ, i ∈ a → i ∈ G) ∧ (∀ i : ℕ, i ∈ p.1.1.1 ++ p.1.2.1.1 ++ p.1.2.2.1 → i ∈ G → i ∈ a) ∧
        Q G U (p, a) := by
    parith [hQ]
  refine h2.of_iff fun G U p ↦ ?_
  classical
  constructor
  · rintro ⟨a, ha, h3, h4⟩
    refine ((h G U p a).mpr h4).congr ?_ ?_ ?_ <;>
    exact fun i hi ↦ ⟨ha i, h3 i (by simp [hi])⟩
  · intro h3
    refine ⟨(p.1.1.1 ++ p.1.2.1.1 ++ p.1.2.2.1).filter fun i ↦ i ∈ G, fun i hi ↦ by
      simpa using (List.mem_filter.mp hi).2,
      fun i hi hG ↦ List.mem_filter.mpr ⟨hi, by simpa⟩, (h G U p _).mp (h3.congr ?_ ?_ ?_)⟩ <;>
    · intro i hi
      simp only [Set.mem_ofPred_eq, List.mem_filter, decide_eq_true_eq, List.mem_append, hi,
        true_or, or_true, true_and]

/-- The codes of measures on a final segment are given by a bounded formula. -/
theorem par_isCode : PAr.{u} fun _ _ (p : ℕ × Code) ↦ IsCode p.1 p.2 := by
  unfold IsCode
  parith

/-- The codes of measures on a final segment are arithmetical. -/
theorem ar_isCode {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × Code ↦ IsCode p.1 p.2 := by
  unfold IsCode
  arith h𝒩

/-! ### Limits of measures -/

/-- The measures in the list `c` have `f + E` as a limit up to `1 / (2 K)`, even if a set of strings
of small weight is excluded. -/
def Ok (f E : Code) (K : ℕ) (c : List (Str × Code)) : Prop :=
  ∀ (a : Set ℕ) (d : Set Str), weight d ≤ 2⁻¹ ^ (K + 4) → ∃ p ∈ c, p.1 ∉ d ∧ Lin f E p.2 (2 * K) a

/-- Finite sets suffice to test the property. -/
theorem ok_iff (f E : Code) (K : ℕ) (c : List (Str × Code)) : Ok f E K c ↔
    ∀ (a : List ℕ) (d : List Str), RandomGuess.Le {s | s ∈ d} (K + 4) →
      ∃ p, p ∈ c ∧ ¬ p.1 ∈ d ∧ Lin f E p.2 (2 * K) {i | i ∈ a} := by
  classical
  constructor
  · intro h a d hd
    obtain ⟨p, hp, h1, h2⟩ := h {i | i ∈ a} {s | s ∈ d} (le_iff.mp hd)
    exact ⟨p, hp, h1, h2⟩
  · intro h a d hd
    obtain ⟨p, hp, h1, h2⟩ := h
      ((f.1 ++ E.1 ++ c.flatMap fun p ↦ p.2.1).filter fun i ↦ i ∈ a)
      ((c.map Prod.fst).filter fun s ↦ s ∈ d)
      (le_iff.mpr ((weight_mono fun s hs ↦ by
        simpa using (List.mem_filter.mp hs).2).trans hd))
    refine ⟨p, hp, fun hd ↦ h1 (List.mem_filter.mpr ⟨List.mem_map_of_mem hp, by simpa⟩),
      h2.congr ?_ ?_ ?_⟩
    · intro i hi
      simp only [Set.mem_ofPred_eq, List.mem_filter, decide_eq_true_eq, List.mem_append, hi,
        true_or, true_and]
    · intro i hi
      simp only [Set.mem_ofPred_eq, List.mem_filter, decide_eq_true_eq, List.mem_append, hi,
        true_or, or_true, true_and]
    · intro i hi
      have : i ∈ c.flatMap fun p ↦ p.2.1 := List.mem_flatMap.mpr ⟨p, hp, hi⟩
      simp only [Set.mem_ofPred_eq, List.mem_filter, decide_eq_true_eq, List.mem_append, this,
        or_true, true_and]

variable {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩)
include h𝒩

/-- The property is arithmetical. -/
theorem ar_ok : Ar 𝒩 fun p : (Code × Code) × ℕ × List (Str × Code) ↦
    Ok p.1.1 p.1.2 p.2.1 p.2.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : (Code × Code × Code) × ℕ × List ℕ → Prop, Ar 𝒩 Q ∧
      ∀ f E g k a, Lin f E g k {i | i ∈ a} ↔ Q ((f, E, g), k, a) :=
    ⟨_, Ar.prim h𝒩 primrec_lin, fun _ _ _ _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒩 fun p : List Str × ℕ ↦ RandomGuess.Le {s | s ∈ p.1} p.2 :=
    ar_le h𝒩 (F := fun d : List Str ↦ {s | s ∈ d}) (by
      simp only [Set.mem_ofPred_eq]
      arith h𝒩)
  obtain ⟨Q', hQ', h'⟩ : ∃ Q : List Str × ℕ → Prop, Ar 𝒩 Q ∧
      ∀ d n, RandomGuess.Le {s | s ∈ d} n ↔ Q (d, n) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
  simp only [ok_iff, h, h']
  arith h𝒩 [hQ, hQ', Primrec.nat_mul]

/-- A stem, the row, a measure and the denominator of the error. -/
abbrev Ask : Type := (List Str × ℕ) × Code × ℕ

omit h𝒩 in
/-- The measure `E` is a correction term for a limit of good measures at the one-step extensions
by strings of length at least `W`. -/
def Next (g : Ask → Prop) (m : ℕ) (v : List Str) (K : ℕ) (f : Code) (W : ℕ) (E : Code) : Prop :=
  ∃ c : List (Str × Code), (∀ p, p ∈ c → W ≤ p.1.length ∧ g ((v ++ [p.1], m), p.2, 4 * K)) ∧
    Ok f E K c

/-- The correction terms form an arithmetical relation. -/
theorem ar_next {g : Ask → Prop} (hg : Ar 𝒩 g) (m : ℕ) (v : List Str) (K : ℕ) (f : Code) :
    Ar 𝒩 fun p : ℕ × Code ↦ Next g m v K f p.1 p.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : (Code × Code) × ℕ × List (Str × Code) → Prop, Ar 𝒩 Q ∧
      ∀ f E K c, Ok f E K c ↔ Q ((f, E), K, c) := ⟨_, ar_ok h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
  simp only [Next, h]
  arith h𝒩 [hQ, hg]

/-- If the good measures contain those given by `A` and are closed under limits, then there is a
good measure for each stem from which `A` cannot be avoided. -/
theorem exists_good {g : Ask → Prop} (hg : Ar 𝒩 g) {A : List Str → Code → Prop} {m : ℕ}
    (hcode : ∀ v f k, g ((v, m), f, k) → IsCode m f)
    (hbase : ∀ v f k, 0 < k → IsCode m f → A v f → g ((v, m), f, k))
    (hstep : ∀ v f K, 0 < K → IsCode m f → (∀ W, ∃ E, IsCode W E ∧ Next g m v K f W E) →
      g ((v, m), f, K)) {K₀ : ℕ} (hK₀ : 0 < K₀) {s : List Str}
    (hex : ∀ φ : List Str → Set Str, Ar 𝒩 (fun a : List Str × Str ↦ a.2 ∈ φ a.1) →
      (∀ u, weight (φ u) ≠ ∞) → ∃ t i, Reach φ s t ∧ IsCode m i ∧ A t i) :
    ∃ f k, K₀ ≤ k ∧ g ((s, m), f, k) := by
  classical
  by_contra! hno
  let κ (v : List Str) : ℕ := K₀ * 4 ^ v.length
  have hκ (v) : 0 < κ v := by positivity
  have hκ' (v : List Str) (i : Str) : κ (v ++ [i]) = 4 * κ v := by
    simp only [κ, List.length_append, List.length_singleton, pow_succ]
    ring
  let P (v : List Str) : Set Str := {i | ∃ f, g ((v ++ [i], m), f, κ v + κ v + κ v + κ v)}
  have hP : Ar 𝒩 fun a : List Str × Str ↦ a.2 ∈ P a.1 := by
    have hκp : Primrec κ := Primrec.nat_mul.comp (.const _)
      ((primrec_two_pow.comp (Primrec.nat_mul.comp (.const 2) .list_length)).of_eq fun v ↦ by
        rw [pow_mul]; norm_num)
    simp only [P, Set.mem_ofPred_eq]
    arith h𝒩 [hg, hκp]
  let φ (v : List Str) : Set Str := {i | i ∈ P v ∧ weight (P v) ≠ ∞}
  have hφ : Ar 𝒩 fun a : List Str × Str ↦ a.2 ∈ φ a.1 := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : List Str × Str → Prop, Ar 𝒩 Q ∧ ∀ v i, i ∈ P v ↔ Q (v, i) :=
      ⟨_, hP, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨Q', hQ', h'⟩ : ∃ Q : List Str → Prop, Ar 𝒩 Q ∧ ∀ v, weight (P v) ≠ ∞ ↔ Q v :=
      ⟨_, ar_small h𝒩 hP, fun _ ↦ Iff.rfl⟩
    simp only [φ, Set.mem_ofPred_eq, h']
    simp only [h]
    arith h𝒩 [hQ, hQ']
  obtain ⟨t, i, ⟨hst, hr⟩, hi, hA⟩ := hex φ hφ fun v ↦ by
    by_cases h : weight (P v) = ∞
    · have : φ v = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun i hi ↦ hi.2 h
      simp [this, weight]
    · exact ne_top_of_le_ne_top h (weight_mono fun i hi ↦ hi.1)
  -- no measure is good along the way to `t`
  suffices h : ∀ w u, u = s ++ w → u <+: t → ∀ f, ¬ g ((u, m), f, κ u) by
    obtain ⟨w, rfl⟩ := hst
    exact h w _ rfl List.prefix_rfl i (hbase _ _ _ (hκ _) hi hA)
  intro w
  induction w using List.reverseRecOn with
  | nil =>
    rintro u rfl - f hf
    rw [List.append_nil] at hf
    exact hno f _ (Nat.le_mul_of_pos_right _ (by positivity)) hf
  | append_singleton w k ih =>
    rintro u rfl hu f hf
    rw [← List.append_assoc] at hu hf
    have hv := ih (s ++ w) rfl ((List.prefix_append _ _).trans hu)
    set v := s ++ w with hvd
    have h4 : κ v + κ v + κ v + κ v = 4 * κ v := by ring
    have hkP : k ∈ P v := ⟨f, by rw [h4, ← hκ']; exact hf⟩
    refine hr v k (List.prefix_append _ _) hu ⟨hkP, fun hinf ↦ ?_⟩
    choose! e he using fun i (hi : i ∈ P v) ↦ hi
    obtain ⟨f', hf', hl⟩ := exists_limit hinf (fun i hi ↦ hcode _ _ _ (he i hi)) (hκ v)
    refine hv f' (hstep _ _ _ (hκ v) hf' fun W ↦ ?_)
    obtain ⟨c, E, hE, hc, h⟩ := hl W
    refine ⟨E, hE, c.toList.map fun i ↦ (i, e i), fun p hp ↦ ?_, fun a d hd ↦ ?_⟩
    · obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hp
      obtain ⟨hiP, hiW⟩ := hc i (Finset.mem_toList.mp hi)
      exact ⟨hiW, h4 ▸ he i hiP⟩
    · have hle : (2⁻¹ : ℝ≥0∞) ^ (κ v + 4) ≤ .ofReal (1 / (16 * κ v)) := by
        have h1 : (0 : ℝ) < κ v := by exact_mod_cast hκ v
        rw [show (2⁻¹ : ℝ≥0∞) = .ofReal 2⁻¹ by
          rw [ENNReal.ofReal_inv_of_pos two_pos, ENNReal.ofReal_ofNat],
          ← ENNReal.ofReal_pow (by positivity)]
        refine ENNReal.ofReal_le_ofReal ?_
        rw [inv_pow, one_div]
        refine inv_anti₀ (by positivity) ?_
        have : (κ v : ℝ) ≤ 2 ^ κ v := by exact_mod_cast (Nat.lt_two_pow_self).le
        rw [pow_add]
        linarith
      obtain ⟨i, hi, hid, hn⟩ := h a d (hd.trans hle)
      refine ⟨_, List.mem_map.mpr ⟨i, Finset.mem_toList.mpr hi, rfl⟩, hid, hf'.1, hE.1,
        (hcode _ _ _ (he i (hc i hi).1)).1, by have := hκ v; omega, ?_⟩
      push_cast
      linarith

end TopologyByExample.Forcing.SummableLaver
