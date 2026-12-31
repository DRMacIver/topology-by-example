/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.NameAut
import TopologyByExample.Forcing.RandomAutomorphisms.Averaging

/-!
# Comparison of random strings

Let `Z` represent an automorphism, as in `NameAut`, and let `θ k` be random strings of length `l k`
which describe `Z` on the sets `J j`, with a small constant error.

* `Points`: this property of the random strings.
* `Points.wrong`: if `Z` moves a random set on each `J j`, then for almost all `j` some string `θ k`
  with `k ∈ J j` is not the initial segment of the sequence of digits, with a positive probability.
* `Points.converge`: for each `m` and almost all `j`, all strings `θ k` with `k ∈ J j` begin with
  the first `m` digits, except on a small set.
* `Points.compare`: random strings for two families of sets and lengths are extensions of each
  other, except on a small set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller MeasureTheory Filter

variable {N : Set ZFSet.{u}} {Ω : Type v}

/-! ### Restriction of strings -/

/-- The first `m` digits of a string. -/
def res (m n : ℕ) : ℕ := Coded.enc ((Coded.dec n : Finset ℕ).filter (· < m))

theorem res_trace {Y : ℕ → Set Ω} {m l : ℕ} (h : m ≤ l) (ω : Ω) :
    res m (Coded.enc (trace Y l ω)) = Coded.enc (trace Y m ω) := by
  rw [res, Coded.dec_enc]
  congr 1
  ext i
  rw [Finset.mem_filter, mem_trace, mem_trace]
  have : i < m → i < l := fun h' ↦ h'.trans_le h
  tauto

theorem res_mem_codes (m n : ℕ) : res m n ∈ codes m := mem_codes.mpr fun i hi ↦ by
  rw [res, Coded.dec_enc] at hi
  exact (Finset.mem_filter.mp hi).2

theorem res_res {m l : ℕ} (h : m ≤ l) (n : ℕ) : res m (res l n) = res m n := by
  rw [res, res, Coded.dec_enc, res]
  congr 1
  ext i
  rw [Finset.mem_filter, Finset.mem_filter, Finset.mem_filter]
  have : i < m → i < l := fun h' ↦ h'.trans_le h
  tauto

section Definable

variable [TransitiveModel N]

theorem Term.res {m n : (ℕ → ZFSet.{u}) → ℕ} (hm : Term N m) (hn : Term N n) :
    Term N (fun ρ ↦ res (m ρ) (n ρ)) := by
  have h : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
      de ℕ (ρ 0) ∈ (Coded.dec (n fun i ↦ ρ (i + 1)) : Finset ℕ) ∧
        de ℕ (ρ 0) < m fun i ↦ ρ (i + 1)) :=
    .and (Term.finMem (.ofDef (.var 0)) (Term.dec hn.shift)) (Term.lt (.ofDef (.var 0)) hm.shift)
  refine Term.enc (α := Finset ℕ) (.finset (h.of_iff fun ρ _ ↦ ?_))
  rw [Finset.mem_filter]

variable {J : ℕ → Finset ℕ} {l : ℕ → ℕ}

omit [TransitiveModel N] in
private theorem mem_pairs (P : ℕ → ℕ → Prop) [∀ k, DecidablePred (P k)] {s : Finset ℕ}
    {k n : ℕ} (hk : k ∈ s) (hn : n ∈ codes (l k)) :
    Coded.enc ((k, n) : ℕ × ℕ) ∈
      (s.biUnion fun k ↦ ((codes (l k)).filter (P k)).image (Nat.pair k)) ↔
      P k n := by
  change Nat.pair k n ∈ _ ↔ P k n
  simp only [Finset.mem_biUnion, Finset.mem_image, Finset.mem_filter]
  constructor
  · rintro ⟨k', -, n', ⟨-, h⟩, h'⟩
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp h'
    exact h
  · exact fun h ↦ ⟨k, hk, n, ⟨hn, h⟩, rfl⟩

/-- A relation in the model as a sequence of finite sets of pairs. -/
theorem exists_family (hJ : RealFun N J) (hl : RealFun N l) {P : ℕ → ℕ → Prop}
    (hP : Real N {p : ℕ × ℕ | P p.1 p.2}) : ∃ b : ℕ → Finset ℕ, RealFun N b ∧
      ∀ j k n, k ∈ J j → n ∈ codes (l k) → (Nat.pair k n ∈ b j ↔ P k n) := by
  classical
  have w (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) := .ofDef (.var i)
  have p (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ i)) := .ofDef (.var i)
  have hS : Real N {x : ℕ × Finset ℕ | ∀ k, k ∈ J x.1 → ∀ n, n ∈ codes (l k) →
      (Coded.enc ((k, n) : ℕ × ℕ) ∈ x.2 ↔ (k, n) ∈ {p : ℕ × ℕ | P p.1 p.2})} := by
    refine STerm.real (.setOf (all_coded (.imp (Term.finMem (w 0) (Term.app hJ (p 1).fst))
      (all_coded (.imp (Term.finMem (w 0) (Term.codes (Term.app hl (w 1)))) (.iff
        (Term.finMem (Term.enc (α := ℕ × ℕ) (.prodMk (w 1) (w 0))) (p 2).snd)
        (Term.mem (.prodMk (w 1) (w 0)) (.const hP))))))))
  obtain ⟨b, hb, h⟩ := exists_real_choice hS
  exact ⟨b, hb, fun j k n hk hn ↦ h j ⟨_, fun k hk n hn ↦ mem_pairs (s := J j) P hk hn⟩ k hk n hn⟩

omit [TransitiveModel N] in
/-- Almost all sets of a disjoint family are far out. -/
theorem eventually_forall_ge (hd : ∀ i j k, k ∈ J i → k ∈ J j → i = j) (m : ℕ) :
    ∀ᶠ j in atTop, ∀ k ∈ J j, m ≤ k := by
  have h1 : ∀ᶠ j in atTop, ∀ k ∈ Finset.range m, k ∉ J j := by
    rw [eventually_all_finset]
    intro k _
    by_cases hk : ∃ i, k ∈ J i
    · obtain ⟨i, hi⟩ := hk
      filter_upwards [eventually_gt_atTop i] with j hj hkj
      exact hj.ne (hd _ _ _ hi hkj)
    · exact .of_forall fun j hj ↦ hk ⟨j, hj⟩
  filter_upwards [h1] with j hj k hk
  exact not_lt.mp fun h ↦ hj k (Finset.mem_range.mpr h) hk

end Definable

theorem differ_mono {s s' : Finset ℕ} (h : s ⊆ s') (A B : ℕ → Set Ω) :
    differ s A B ⊆ differ s' A B := fun _ ⟨k, hk, h'⟩ ↦ ⟨k, h hk, h'⟩

/-! ### Random strings which describe an automorphism -/

variable [MeasurableSpace Ω] {μ : Measure Ω}

/-- The random strings `θ k` of length `l k` describe the map `Z` on the sets `J j`, with an error
of the order `1 / q`. -/
structure Points (E : EventModel N μ) (Y : ℕ → Set Ω) (Z : (ℕ → Set Ω) → ℕ → Set Ω)
    (J : ℕ → Finset ℕ) (l : ℕ → ℕ) (θ : ℕ → Ω → ℕ) (q : ℕ) : Prop where
  realJ : RealFun N J
  reall : RealFun N l
  disjoint : ∀ i j k, k ∈ J i → k ∈ J j → i = j
  mem : ∀ k ω, θ k ω ∈ codes (l k)
  fam : E.Fam (fun a : ℕ × ℕ ↦ {ω | θ a.1 ω = a.2})
  approx : ∀ b, RealFun N b → ∀ᶠ j in atTop, q * μ.real (differ (J j)
    (fun k ↦ {ω | Nat.pair k (θ k ω) ∈ b j}) (Z (lev Y J l b))) ≤ 702

/-- Two sequences of a class have a common sequence from which the same events are definable. -/
theorem EventModel.exists_common [TransitiveModel N] (E : EventModel N μ) {e e' : ℕ → Set Ω}
    (he : e ∈ E.seqs) (he' : e' ∈ E.seqs) : ∃ d ∈ E.seqs, (∀ X, EvTerm N e X → EvTerm N d X) ∧
      ∀ X, EvTerm N e' X → EvTerm N d X := by
  obtain ⟨d, hd, h1, h2⟩ := E.merge e he e' he'
  exact ⟨d, hd, fun X hX ↦ hX.half zero_le_one h1, fun X hX ↦ hX.half le_rfl h2⟩

namespace Points

variable {E : EventModel N μ} {Y : ℕ → Set Ω} {Z : (ℕ → Set Ω) → ℕ → Set Ω}
  {J J' : ℕ → Finset ℕ} {l l' : ℕ → ℕ} {θ θ' : ℕ → Ω → ℕ} {q : ℕ}

theorem measurableSet (h : Points E Y Z J l θ q) (k : ℕ) (Q : ℕ → Prop) :
    MeasurableSet {ω | Q (θ k ω)} := by
  have h1 : {ω | Q (θ k ω)} = ⋃ n : {n // Q n}, {ω | θ k ω = n.val} := by
    ext ω
    simp
  rw [h1]
  exact .iUnion fun n ↦ EventModel.Fam.measurableSet E h.fam (k, n.val)

variable [TransitiveModel N]

/-- Definable properties of the random strings. -/
theorem evTerm (h : Points E Y Z J l θ q) {Q : ℕ → (ℕ → ZFSet.{u}) → Prop}
    (hQ : DefinablePred N (fun ρ ↦ Q (de ℕ (ρ 0)) (fun n ↦ ρ (n + 1))))
    {k : (ℕ → ZFSet.{u}) → ℕ} (hk : Term N k) :
    EvTerm N (fun n ↦ {ω | θ (Coded.dec n : ℕ × ℕ).1 ω = (Coded.dec n : ℕ × ℕ).2})
      (fun ρ ↦ {ω | Q (θ (k ρ) ω) ρ}) := by
  have h1 := EvTerm.exists_mem (e := fun n ↦
      {ω | θ (Coded.dec n : ℕ × ℕ).1 ω = (Coded.dec n : ℕ × ℕ).2})
    (A := fun s ρ ↦ {ω | θ (k ρ) ω = s} ∩ {_ω | Q s ρ}) (Term.codes (Term.app h.reall hk))
    ((EventModel.Fam.evTerm (A := fun a : ℕ × ℕ ↦ {ω | θ a.1 ω = a.2})
      (.prodMk hk.shift (.ofDef (.var 0)))).inter (EvTerm.prop hQ))
  refine h1.congr fun ρ ↦ ?_
  ext ω
  constructor
  · rintro ⟨s, -, h2, h3⟩
    have h2' : θ (k ρ) ω = s := h2
    rw [Set.mem_ofPred_eq, h2']
    exact h3
  · exact fun h2 ↦ ⟨_, h.mem _ ω, rfl, h2⟩

variable [IsFiniteMeasure μ]

omit [IsFiniteMeasure μ] in
/-- The description of the map `Z` for a relation in the model. -/
theorem family (h : Points E Y Z J l θ q) {P : ℕ → ℕ → Prop}
    (hP : Real N {p : ℕ × ℕ | P p.1 p.2}) : ∃ B ∈ gen N Y,
      (∀ j, ∀ k ∈ J j, B k = {ω | P k (Coded.enc (trace Y (l k) ω))}) ∧
      (∀ k, (∀ j, k ∉ J j) → B k = ∅) ∧
      ∀ᶠ j in atTop, q * μ.real (differ (J j) (fun k ↦ {ω | P k (θ k ω)}) (Z B)) ≤ 702 := by
  obtain ⟨b, hb, hbP⟩ := exists_family h.realJ h.reall hP
  refine ⟨_, lev_mem (Y := Y) h.realJ h.reall hb, fun j k hk ↦ ?_, fun k hk ↦ ?_, ?_⟩
  · ext ω
    rw [mem_lev h.disjoint hk, hbP j k _ hk (trace_mem_codes _ _ _)]
    rfl
  · ext ω
    simp only [lev, hk, false_and, exists_false, Set.ofPred_false]
  · filter_upwards [h.approx b hb] with j hj
    refine le_of_eq_of_le (congrArg (fun A ↦ q * μ.real A) ?_) hj
    ext ω
    refine exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
    simp only [Set.mem_ofPred_eq, hbP j k _ hk (h.mem k ω)]

private theorem var (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) := .ofDef (.var i)

private theorem varP (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ i)) := .ofDef (.var i)

/-- **Wrong strings.** If the map `Z` moves a random set on each `J j`, then some of the random
strings are not initial segments of the sequence of digits. -/
theorem wrong (h : Points E Y Z J l θ q) (hcover : ∀ k, ∃ j, k ∈ J j) {t : ℕ → ℕ × Finset ℕ}
    (ht : RealFun N t) (htl : ∀ k, (t k).1 ≤ l k) {δ : ℝ}
    (hδ : ∀ j, δ ≤ μ.real (differ (J j) (Z fun k ↦ combo Y (t k)) (fun k ↦ combo Y (t k)))) :
    ∀ᶠ j in atTop, q * δ ≤
      702 + q * μ.real {ω | ∃ k ∈ J j, θ k ω ≠ Coded.enc (trace Y (l k) ω)} := by
  have hP : Real N {p : ℕ × ℕ | res (t p.1).1 p.2 ∈ (t p.1).2} :=
    STerm.real (.setOf (Term.finMem (Term.res (Term.app ht (varP 0).fst).fst (varP 0).snd)
      (Term.app ht (varP 0).fst).snd))
  obtain ⟨B, -, hB, -, h1⟩ := h.family (P := fun k n ↦ res (t k).1 n ∈ (t k).2) hP
  have hBA : B = fun k ↦ combo Y (t k) := by
    funext k
    obtain ⟨j, hj⟩ := hcover k
    rw [hB j k hj]
    ext ω
    simp only [Set.mem_ofPred_eq, res_trace (htl k), combo]
  subst hBA
  filter_upwards [h1] with j hj
  have h2 : differ (J j) (Z fun k ↦ combo Y (t k)) (fun k ↦ combo Y (t k)) ⊆
      differ (J j) (fun k ↦ {ω | res (t k).1 (θ k ω) ∈ (t k).2}) (Z fun k ↦ combo Y (t k)) ∪
        {ω | ∃ k ∈ J j, θ k ω ≠ Coded.enc (trace Y (l k) ω)} := by
    rintro ω ⟨k, hk, hne⟩
    by_cases h3 : θ k ω = Coded.enc (trace Y (l k) ω)
    · refine .inl ⟨k, hk, fun h4 ↦ hne (h4.symm.trans ?_)⟩
      simp only [Set.mem_ofPred_eq, h3, res_trace (htl k), combo]
    · exact .inr ⟨k, hk, h3⟩
  have h3 := (hδ j).trans ((measureReal_mono (μ := μ) h2).trans (measureReal_union_le _ _))
  have h4 := mul_le_mul_of_nonneg_left h3 (Nat.cast_nonneg (α := ℝ) q)
  rw [mul_add] at h4
  linarith

private theorem mul_small {x : ℝ} (h : x ≤ 1 / (q + 1)) : q * x ≤ 1 := by
  have h5 : (q : ℝ) * (1 / (q + 1)) ≤ 1 := by
    rw [mul_one_div, div_le_one (by positivity)]
    linarith
  exact (mul_le_mul_of_nonneg_left h q.cast_nonneg).trans h5

/-- **Convergence.** The random strings begin with the first `m` digits, except on small sets. -/
theorem converge (hZ : NameAut E Y Z) (h : Points E Y Z J l θ q) (hq : 0 < q)
    (hkl : ∀ k, k ≤ l k) (m : ℕ) : ∀ᶠ j in atTop,
      q * μ.real {ω | ∃ k ∈ J j, res m (θ k ω) ≠ Coded.enc (trace Y m ω)} ≤ 1406 := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hge := eventually_forall_ge h.disjoint m
  have h1 : ∀ β ∈ (codes m).powerset, ∀ᶠ j in atTop,
      μ.real {ω | ∃ k ∈ J j, ¬ (res m (θ k ω) ∈ β ↔ Coded.enc (trace Y m ω) ∈ β)} ≤ 703 / q := by
    intro β _
    have hP : Real N {p : ℕ × ℕ | res m p.2 ∈ β} :=
      STerm.real (.setOf (Term.finMem (Term.res (.const m) (varP 0).snd) (.const β)))
    obtain ⟨B, hBg, hB, -, h1⟩ := h.family (P := fun _ n ↦ res m n ∈ β) hP
    let L : Set ℕ := {k | m ≤ l k ∧ ∃ j, k ∈ J j}
    have hL : Real N L := STerm.real (.setOf (.and (Term.le (.const m) (Term.app h.reall (var 0)))
      (ex_coded (Term.finMem (var 1) (Term.app h.realJ (var 0))))))
    have hc : (fun _ ↦ combo Y (m, β)) ∈ gen N Y := ⟨fun _ ↦ (m, β),
      STerm.real (.setOf (Term.eq (Term.snd (.ofDef (.var 0))) (.const _))), rfl⟩
    have h2 := (hZ.cut hBg hc hL fun k ⟨hk, j, hj⟩ ↦ by
      rw [hB j k hj]
      ext ω
      simp only [Set.mem_ofPred_eq, res_trace hk, combo]).trans
      ((hZ.const (m, β)).op (Close.of_eq fun _ ↦ rfl : Close μ (rConst L) (rConst L))
        (C' := rInter (fun _ ↦ combo Y (m, β)) (rConst L))
        fun k ω a1 _ ↦ by simp only [rInter, Set.mem_inter_iff, a1])
    filter_upwards [h1, h2.eventually h.disjoint (ε := 1 / ((q : ℝ) + 1)) (by positivity), hge]
      with j g1 g2 g3
    rw [NameAut.differ_eq_of_cut (L := L) fun k hk ↦ ⟨(g3 k hk).trans (hkl k), j, hk⟩] at g2
    have g4 := differ_le (μ := μ) (J j) (fun k ↦ {ω | res m (θ k ω) ∈ β}) (Z B)
      (fun _ ↦ combo Y (m, β))
    have g5 := mul_le_mul_of_nonneg_left g4 hq'.le
    have g6 := mul_small g2
    rw [mul_add] at g5
    rw [le_div_iff₀ hq', mul_comm]
    exact g5.trans (by linarith)
  filter_upwards [(eventually_all_finset _).mpr h1] with j hj
  have h2 := measure_ne_le (μ := μ) (J := J j) (T := codes m) (p := fun k ω ↦ res m (θ k ω))
    (p' := fun _ ω ↦ Coded.enc (trace Y m ω)) (fun _ _ _ ↦ res_mem_codes _ _)
    (fun _ ω _ ↦ trace_mem_codes _ _ _) (fun k n ↦ h.measurableSet k fun s ↦ res m s = n)
    (fun _ n ↦ measurableSet_trace (E.meas _ hZ.base_mem) m fun v ↦ Coded.enc v = n)
    fun β hβ ↦ hj β (Finset.mem_powerset.mpr hβ)
  have h3 := mul_le_mul_of_nonneg_left h2 hq'.le
  refine h3.trans (le_of_eq ?_)
  field_simp
  norm_num

/-- The strings for two families give the same answers for each sequence in the model. -/
private theorem compare_aux (hZ : NameAut E Y Z) (h : Points E Y Z J l θ q)
    (h' : Points E Y Z J' l' θ' q) {f : ℕ → ℕ} (hf : RealFun N f) (hfm : StrictMono f)
    (hJJ : ∀ M, ∀ᶠ i in atTop, ∃ n, M ≤ n ∧ J (f i) ⊆ J' n)
    (hll : ∀ n, ∀ k ∈ J' n, l k ≤ l' k ∧ ∃ j, k ∈ J j) {b : ℕ → Finset ℕ} (hb : RealFun N b) :
    ∀ᶠ i in atTop, q * μ.real (differ (J (f i))
      (fun k ↦ {ω | Nat.pair k (res (l k) (θ' k ω)) ∈ b i})
      (fun k ↦ {ω | Nat.pair k (θ k ω) ∈ b i})) ≤ (1405 : ℕ) := by
  let P : ℕ → ℕ → Prop := fun k n ↦ ∃ i, k ∈ J (f i) ∧ Nat.pair k n ∈ b i
  have hPd {k n : (ℕ → ZFSet.{u}) → ℕ} (hk : Term N k) (hn : Term N n) :
      DefinablePred N (fun ρ ↦ P (k ρ) (n ρ)) :=
    ex_coded (.and (Term.finMem hk.shift (Term.app h.realJ (Term.app hf (var 0))))
      (Term.finMem (Term.enc (α := ℕ × ℕ) (.prodMk hk.shift hn.shift)) (Term.app hb (var 0))))
  obtain ⟨B, hBg, hB, -, h1⟩ := h.family (P := P)
    (STerm.real (.setOf (hPd (varP 0).fst (varP 0).snd)))
  obtain ⟨B', hBg', hB', -, h1'⟩ := h'.family (P := fun k n ↦ P k (res (l k) n))
    (STerm.real (.setOf (hPd (varP 0).fst (Term.res (Term.app h.reall (varP 0).fst) (varP 0).snd))))
  let L : Set ℕ := {k | ∃ n, k ∈ J' n}
  have hL : Real N L := STerm.real (.setOf (ex_coded
    (Term.finMem (var 1) (Term.app h'.realJ (var 0)))))
  have h2 := hZ.cut hBg hBg' hL fun k ⟨n, hn⟩ ↦ by
    obtain ⟨h3, j, hj⟩ := hll n k hn
    rw [hB j k hj, hB' n k hn]
    ext ω
    simp only [Set.mem_ofPred_eq, res_trace h3]
  obtain ⟨M, hM⟩ := eventually_atTop.mp h1'
  filter_upwards [hfm.tendsto_atTop.eventually h1, hfm.tendsto_atTop.eventually
    (h2.eventually h.disjoint (ε := 1 / ((q : ℝ) + 1)) (by positivity)), hJJ M] with i g1 g2 g3
  obtain ⟨n, hn, hJn⟩ := g3
  rw [NameAut.differ_eq_of_cut (L := L) fun k hk ↦ ⟨n, hJn hk⟩] at g2
  have hPi : ∀ k ∈ J (f i), ∀ x, Nat.pair k x ∈ b i ↔ P k x := fun k hk x ↦
    ⟨fun h3 ↦ ⟨i, hk, h3⟩, fun ⟨i', h3, h4⟩ ↦ by
      rwa [← hfm.injective (h.disjoint _ _ _ h3 hk)]⟩
  have g4 : differ (J (f i)) (fun k ↦ {ω | Nat.pair k (res (l k) (θ' k ω)) ∈ b i})
      (fun k ↦ {ω | Nat.pair k (θ k ω) ∈ b i}) =
      differ (J (f i)) (fun k ↦ {ω | P k (res (l k) (θ' k ω))}) (fun k ↦ {ω | P k (θ k ω)}) := by
    ext ω
    refine exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
    simp only [Set.mem_ofPred_eq, hPi k hk]
  rw [g4]
  have g5 := differ_le (μ := μ) (J (f i)) (fun k ↦ {ω | P k (res (l k) (θ' k ω))}) (Z B')
    (fun k ↦ {ω | P k (θ k ω)})
  have g6 := differ_le (μ := μ) (J (f i)) (Z B') (Z B) (fun k ↦ {ω | P k (θ k ω)})
  have g7 := (measureReal_mono (μ := μ) (differ_mono hJn
    (fun k ↦ {ω | P k (res (l k) (θ' k ω))}) (Z B')))
  have g8 := hM n hn
  rw [differ_comm _ (Z B) (Z B')] at g2
  rw [differ_comm _ (Z B) (fun k ↦ {ω | P k (θ k ω)})] at g6
  have g9 := mul_small g2
  have hq : (0 : ℝ) ≤ q := q.cast_nonneg
  have g10 := mul_le_mul_of_nonneg_left (g5.trans (add_le_add g7 g6)) hq
  simp only [mul_add] at g10
  push_cast
  linarith

/-- **Comparison.** Random strings for longer lengths extend the strings for shorter lengths,
except on small sets. -/
theorem compare (hZ : NameAut E Y Z) (h : Points E Y Z J l θ q)
    (h' : Points E Y Z J' l' θ' q) (hq : 0 < q) {f : ℕ → ℕ} (hf : RealFun N f)
    (hfm : StrictMono f) (hJJ : ∀ M, ∀ᶠ i in atTop, ∃ n, M ≤ n ∧ J (f i) ⊆ J' n)
    (hll : ∀ n, ∀ k ∈ J' n, l k ≤ l' k ∧ ∃ j, k ∈ J j) :
    ∀ᶠ i in atTop, q * μ.real {ω | ∃ k ∈ J (f i), res (l k) (θ' k ω) ≠ θ k ω} ≤ 2810 := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  obtain ⟨d, hd, hd1, hd2⟩ := E.exists_common h.fam h'.fam
  have x (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ i)) := .ofDef (.var i)
  have h1 := E.eventually_all (e := d) (β := Finset ℕ) (q := q) (C := 1405) hd
    (A := fun i β ↦ differ (J (f i)) (fun k ↦ {ω | Nat.pair k (res (l k) (θ' k ω)) ∈ β})
      (fun k ↦ {ω | Nat.pair k (θ k ω) ∈ β})) ?_
    fun b hb ↦ compare_aux hZ h h' hf hfm hJJ hll hb
  swap
  · refine EvTerm.differ
      (A := fun k ρ ↦ {ω | Nat.pair k (res (l k) (θ' k ω)) ∈ (de (ℕ × Finset ℕ) (ρ 0)).2})
      (B := fun k ρ ↦ {ω | Nat.pair k (θ k ω) ∈ (de (ℕ × Finset ℕ) (ρ 0)).2})
      (Term.app h.realJ (Term.app hf (x 0).fst)) (hd2 _ ?_) (hd1 _ ?_)
    · exact h'.evTerm (Q := fun s ρ ↦ Nat.pair (de ℕ (ρ 0)) (res (l (de ℕ (ρ 0))) s) ∈
        (de (ℕ × Finset ℕ) (ρ 1)).2) (Term.finMem (Term.enc (α := ℕ × ℕ) (.prodMk (var 1)
          (Term.res (Term.app h.reall (var 1)) (var 0)))) (x 2).snd) (var 0)
    · exact h.evTerm (Q := fun s ρ ↦ Nat.pair (de ℕ (ρ 0)) s ∈ (de (ℕ × Finset ℕ) (ρ 1)).2)
        (Term.finMem (Term.enc (α := ℕ × ℕ) (.prodMk (var 1) (var 0))) (x 2).snd) (var 0)
  filter_upwards [h1] with i hi
  let T : Finset ℕ := (J (f i)).biUnion fun k ↦ (codes (l k)).image (Nat.pair k)
  have hT : ∀ k n, k ∈ J (f i) → n ∈ codes (l k) → Nat.pair k n ∈ T := fun k n hk hn ↦
    Finset.mem_biUnion.mpr ⟨k, hk, Finset.mem_image_of_mem _ hn⟩
  have h2 := measure_ne_le (μ := μ) (J := J (f i)) (T := T)
    (p := fun k ω ↦ Nat.pair k (res (l k) (θ' k ω))) (p' := fun k ω ↦ Nat.pair k (θ k ω))
    (fun k ω hk ↦ hT k _ hk (res_mem_codes _ _)) (fun k ω hk ↦ hT k _ hk (h.mem k ω))
    (fun k n ↦ h'.measurableSet k fun s ↦ Nat.pair k (res (l k) s) = n)
    (fun k n ↦ h.measurableSet k fun s ↦ Nat.pair k s = n) (ε := 1405 / q)
    fun β _ ↦ by
      rw [le_div_iff₀ hq', mul_comm]
      exact_mod_cast hi β
  have h3 : {ω | ∃ k ∈ J (f i), res (l k) (θ' k ω) ≠ θ k ω} =
      {ω | ∃ k ∈ J (f i), Nat.pair k (res (l k) (θ' k ω)) ≠ Nat.pair k (θ k ω)} := by
    ext ω
    refine exists_congr fun k ↦ and_congr_right fun _ ↦ not_congr ?_
    simp [Nat.pair_eq_pair]
  rw [h3]
  refine (mul_le_mul_of_nonneg_left h2 hq'.le).trans (le_of_eq ?_)
  field_simp
  norm_num

end Points

end TopologyByExample.RandomAutomorphisms
