/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Coordinates
public import TopologyByExample.Forcing.ColumnModels.RandomLarge
public import TopologyByExample.Forcing.RandomAutomorphisms.Events
import TopologyByExample.Forcing.FiniteNorm.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# Reading a set of natural numbers from a block of coordinates

Let `c` be a level code and `e` a sequence of coordinates in a transitive model. We describe the
set coded by `c` at the coin tosses `y` along `e` as a function of the tosses in another sequence
`a` of coordinates, the block. There are numbers `d n` and sets `f n` of finite sets of natural
numbers such that `n` belongs to the set if and only if the part of `{m | y (a m)}` below `d n`
belongs to `f n`. The function `d` belongs to the ground model, and `f` belongs to each model
which contains the tosses along `e` outside the block.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.RandomColumns

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {κ : ZFSet.{u}}
  {a e : ℕ → ZFSet.{u}}

/-! ### Relations between natural numbers -/

private theorem pair_mem_pairSep {P : ZFSet.{u} → ZFSet.{u} → Prop} {a b x y : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep P x y ↔ a ∈ x ∧ b ∈ y ∧ P a b := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a', ha, b', hb, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨ha, hb, h'⟩
  · exact fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩

/-- A relation between natural numbers in the model, as a set of pairs. -/
theorem real_rel {D : ZFSet.{u}} (hD : D ∈ N) :
    Real N {p : ℕ × ℕ | ZFSet.pair (zfNat p.1) (zfNat p.2) ∈ D} := by
  have hde (n : ℕ) : de ℕ (zfNat.{u} n) = n := de_en.{u} (α := ℕ) n
  have h : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}),
      ∃ y ∈ (ZFSet.omega : ZFSet.{u}), (de ℕ x = (de (ℕ × ℕ) (ρ 0)).1 ∧
        de ℕ y = (de (ℕ × ℕ) (ρ 0)).2) ∧ ZFSet.pair x y ∈ D) := by
    have h0 (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) := .ofDef (.var i)
    have h2 : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 2)) := .ofDef (.var 2)
    exact .bex' (.const omega_mem) (.bex' (.const omega_mem) ((((h0 1).eq h2.fst).and
      ((h0 0).eq h2.snd)).and (Delta0Pred.pair_mem_const trans nonempty hD 1 0).toDefinable))
  refine STerm.real (h.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ?_⟩)
  · rintro ⟨x, hx, y, hy, ⟨h1, h2⟩, h3⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    rw [hde] at h1 h2
    rw [Set.mem_ofPred_eq, ← h1, ← h2]
    exact h3
  · exact ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, ⟨hde _, hde _⟩, h⟩

/-- The relation between the places at which two sequences of coordinates have the same value. -/
theorem Coord.real_eq (hκ : κ ∈ M) (he : Coord M κ e) (ha : Coord M κ a) :
    Real M {p : ℕ × ℕ | e p.1 = a p.2} := by
  obtain ⟨f, hf, hfi, hfe⟩ := he
  obtain ⟨g, hg, hgi, hga⟩ := ha
  let P (x y : ZFSet.{u}) : Prop := ∃ ξ ∈ κ, ZFSet.pair x ξ ∈ f ∧ ZFSet.pair y ξ ∈ g
  have h := real_rel (N := M) (pairSep_mem (P := P) (by unfold P; zfdef)
    omega_mem omega_mem)
  convert h using 3 with p
  rw [pair_mem_pairSep]
  constructor
  · intro h
    refine ⟨zfNat_mem_omega _, zfNat_mem_omega _, e p.1,
      hfe _ ▸ apply_mem_codomain hfi.1 (zfNat_mem_omega _), hfe _ ▸ pair_place hfi _, ?_⟩
    rw [h, hga]
    exact pair_place hgi _
  · rintro ⟨-, -, ξ, -, h1, h2⟩
    rw [hfe, hga, apply_eq_of_mem (isFunction_of_isFunc hfi.1) h1,
      apply_eq_of_mem (isFunction_of_isFunc hgi.1) h2]

omit [TransitiveModel M] in
/-- The tosses along a sequence, at the places with value in the range of `j`, belong to each model
which contains the tosses `x`. -/
theorem Coord.real_pull (hs : M ⊆ N) (hκ : κ ∈ M) (he : Coord M κ e) {x : ZFSet.{u} → Bool}
    (hg : graph x κ ∈ N) {j : ZFSet.{u}} (hj : j ∈ N) (hji : IsInjection κ κ j) :
    Real N {i : ℕ | ∃ η ∈ κ, apply j η = e i ∧ x η = true} := by
  obtain ⟨f, hf, hfi, hfe⟩ := he
  have hκN := hs hκ
  have hfN := hs hf
  have h1 : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
  let P (n : ZFSet.{u}) : Prop := ∃ η ∈ κ, ∃ ξ ∈ κ, ZFSet.pair n ξ ∈ f ∧ ZFSet.pair η ξ ∈ j ∧
    ZFSet.pair η (zfNat 1) ∈ graph x κ
  have hP : ZFSet.sep P ZFSet.omega ∈ N :=
    sep_mem_of_definable (by unfold P; zfdef) omega_mem
  convert real_rd (α := ℕ) hP using 1
  ext i
  have hjj := isFunction_of_isFunc hji.1
  have hbit : bit.{u} true = zfNat 1 := rfl
  rw [rd, Set.mem_ofPred_eq, Set.mem_ofPred_eq, show en.{u} i = zfNat i from rfl, ZFSet.mem_sep,
    and_iff_right (zfNat_mem_omega i)]
  constructor
  · rintro ⟨η, hη, h, hx⟩
    refine ⟨η, hη, e i, hfe i ▸ apply_mem_codomain hfi.1 (zfNat_mem_omega i),
      hfe i ▸ pair_place hfi i, ?_, pair_mem_graph.mpr ⟨hη, by rw [hx, hbit]⟩⟩
    rw [← h]
    exact pair_apply_mem hjj ((dom_eq_of_isFunc hji.1).symm ▸ hη)
  · rintro ⟨η, hη, ξ, -, h2, h3, h4⟩
    refine ⟨η, hη, ?_, bit_injective ((pair_mem_graph.mp h4).2.symm.trans hbit.symm)⟩
    rw [apply_eq_of_mem hjj h3, hfe, apply_eq_of_mem (isFunction_of_isFunc hfi.1) h2]

/-! ### Level codes -/

/-- The strings in a level code, described by finite sets of natural numbers. -/
private theorem exists_code {c : ZFSet.{u}} (hcM : c ∈ M) (hc : IsLevelCode c) :
    ∃ (l : ℕ → ℕ) (K : ℕ → Set (Finset ℕ)), Real M {p : ℕ × ℕ | p.2 = l p.1} ∧
      Real M {p : ℕ × Finset ℕ | p.2 ∈ K p.1} ∧ ∀ (s : ℕ → Bool) (n : ℕ),
        n ∈ value c s ↔ ((Finset.range (l n)).filter fun i ↦ s i = true) ∈ K n := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h1 : zfNat.{u} 1 ∈ M := trans omega_mem (zfNat_mem_omega 1)
  obtain ⟨ν, hν, hνi⟩ := isCountableIn_rndBinSeqs (M := M)
  let PL (n d : ZFSet.{u}) : Prop := ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair n t ∈ c ∧ dom t = d
  let PC (n k : ZFSet.{u}) : Prop := ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair n t ∈ c ∧ ZFSet.pair t k ∈ ν
  let PT (k i : ZFSet.{u}) : Prop := ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair t k ∈ ν ∧
    ZFSet.pair i (zfNat 1) ∈ t
  have hL := real_rel (N := M) (pairSep_mem (P := PL) (by unfold PL; zfdef)
    omega_mem omega_mem)
  have hC := real_rel (N := M) (pairSep_mem (P := PC) (by unfold PC; zfdef)
    omega_mem omega_mem)
  have hT := real_rel (N := M) (pairSep_mem (P := PT) (by unfold PT; zfdef)
    omega_mem omega_mem)
  simp only [pair_mem_pairSep, zfNat_mem_omega, true_and] at hL hC hT
  let l (n : ℕ) : ℕ := least {d | PL (zfNat n) (zfNat d)}
  have hLt {n d : (ℕ → ZFSet.{u}) → ℕ} (hn : Term M n) (hd : Term M d) :
      DefinablePred M (fun ρ ↦ PL (zfNat (n ρ)) (zfNat (d ρ))) :=
    Term.mem (hn.prodMk hd) (.const hL)
  have hCt {n k : (ℕ → ZFSet.{u}) → ℕ} (hn : Term M n) (hk : Term M k) :
      DefinablePred M (fun ρ ↦ PC (zfNat (n ρ)) (zfNat (k ρ))) :=
    Term.mem (hn.prodMk hk) (.const hC)
  have hTt {k i : (ℕ → ZFSet.{u}) → ℕ} (hk : Term M k) (hi : Term M i) :
      DefinablePred M (fun ρ ↦ PT (zfNat (k ρ)) (zfNat (i ρ))) :=
    Term.mem (hk.prodMk hi) (.const hT)
  have hlt {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term M n) : Term M (fun ρ ↦ l (n ρ)) :=
    Term.least (.setOf (hLt hn.shift (.ofDef (.var 0))))
  have hl {n m : ℕ} {y : ℕ → Bool} (h : ZFSet.pair (zfNat n) (word y m) ∈ c) : m = l n := by
    obtain ⟨d, -, hd⟩ := mem_value_iff hc n
    have h2 : PL (zfNat n) (zfNat (l n)) :=
      least_mem (S := {d | PL (zfNat n) (zfNat d)}) ⟨m, _, word_mem y m, h, dom_word y m⟩
    obtain ⟨t, ht, h3, h4⟩ := h2
    obtain ⟨z, k, rfl⟩ := exists_word ht
    rw [dom_word] at h4
    rw [← zfNat_injective h4, hd _ _ h, hd _ _ h3]
  refine ⟨l, fun n ↦ {t | ∃ k, PC (zfNat n) (zfNat k) ∧
    ∀ i, i < l n → (i ∈ t ↔ PT (zfNat k) (zfNat i))}, ?_, ?_, fun s n ↦ ?_⟩
  · have hp : Term M (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (hp.snd.eq (hlt hp.fst)))
  · have hp : Term M (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    have h {n : (ℕ → ZFSet.{u}) → ℕ} {t : (ℕ → ZFSet.{u}) → Finset ℕ} (hn : Term M n)
        (ht : Term M t) : DefinablePred M (fun ρ ↦ ∃ k, PC (zfNat (n ρ)) (zfNat k) ∧
          ∀ i, i < l (n ρ) → (i ∈ t ρ ↔ PT (zfNat k) (zfNat i))) := by
      clear_value l PC PT
      rdef [hCt, hTt, hlt, hn, ht]
    exact STerm.real (.setOf (h hp.fst hp.snd))
  · have hνf := isFunction_of_isFunc hνi.1
    have hbit (b : Bool) : zfNat.{u} 1 = bit b ↔ b = true :=
      ⟨fun h ↦ (bit_injective (show bit.{u} true = bit b from h)).symm, fun h ↦ h ▸ rfl⟩
    have hw {y : ℕ → Bool} {m k i : ℕ} (hk : ZFSet.pair (word y m) (zfNat k) ∈ ν) (hi : i < m) :
        PT (zfNat k) (zfNat i) ↔ y i = true := by
      constructor
      · rintro ⟨t, ht, h2, h3⟩
        obtain rfl := hνi.2 t ht _ (word_mem y m) _ (zfNat_mem_omega k) h2 hk
        obtain ⟨i', -, h4, h5⟩ := pair_mem_word.mp h3
        exact zfNat_injective h4 ▸ (hbit _).mp h5
      · exact fun h ↦ ⟨_, word_mem y m, hk, pair_mem_word.mpr ⟨i, hi, rfl, (hbit _).mpr h⟩⟩
    constructor
    · rintro ⟨m, hm⟩
      obtain rfl := hl hm
      obtain ⟨k, hk⟩ := mem_omega_iff.mp (apply_mem_codomain hνi.1 (word_mem s (l n)))
      have hk' := pair_apply_mem hνf ((dom_eq_of_isFunc hνi.1).symm ▸ word_mem s (l n))
      rw [hk] at hk'
      refine ⟨k, ⟨_, word_mem _ _, hm, hk'⟩, fun i hi ↦ ?_⟩
      rw [hw hk' hi, Finset.mem_filter, Finset.mem_range, and_iff_right hi]
    · rintro ⟨k, ⟨t, ht, h2, h3⟩, h4⟩
      obtain ⟨y, m, rfl⟩ := exists_word ht
      obtain rfl := hl h2
      refine ⟨l n, ?_⟩
      rwa [show word.{u} s (l n) = word y (l n) from word_eq_iff.mpr fun i hi ↦ ?_]
      have h5 := h4 i hi
      rw [hw h3 hi, Finset.mem_filter, Finset.mem_range, and_iff_right hi] at h5
      exact Bool.eq_iff_iff.mpr h5

/-- The set coded by `c` belongs to each model which contains the tosses. -/
theorem real_value (hs : M ⊆ N) {c : ZFSet.{u}} (hcM : c ∈ M) (hc : IsLevelCode c)
    {s : ℕ → Bool} (h : Real N {i | s i = true}) : Real N (value c s) := by
  obtain ⟨l, K, hl, hK, hv⟩ := exists_code hcM hc
  have hlN : Real N {p : ℕ × ℕ | p.2 = l p.1} := hs hl
  have hKN : Real N {p : ℕ × Finset ℕ | p.2 ∈ K p.1} := hs hK
  have hlt {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term N n) : Term N (fun ρ ↦ l (n ρ)) :=
    Term.app hlN hn
  have h1 : Term N (fun ρ : ℕ → ZFSet.{u} ↦
      (Finset.range (l (de ℕ (ρ 0)))).filter fun i ↦ s i = true) := by
    refine .finset ?_
    simp only [Finset.mem_filter, Finset.mem_range]
    have h0 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ s (de ℕ (ρ 0)) = true) :=
      (Term.mem (.ofDef (.var 0)) (.const h)).of_iff fun _ _ ↦ Iff.rfl
    exact (Term.lt (.ofDef (.var 0)) (hlt (.ofDef (.var 1)))).and h0
  refine STerm.real (.setOf ?_ : STerm N fun _ ↦ {n | n ∈ value c s})
  simp only [hv]
  exact (Term.mem (.prodMk (.ofDef (.var 0)) h1) (.const hKN)).of_iff fun _ _ ↦ Iff.rfl

/-- **Reading a set from a block.** -/
theorem exists_reader (hκ : κ ∈ M) (ha : Coord M κ a) (he : Coord M κ e) {c : ZFSet.{u}}
    (hcM : c ∈ M) (hc : IsLevelCode c) :
    ∃ (d : ℕ → ℕ) (f : Set ℕ → ℕ → Set (Finset ℕ)), Real M {p : ℕ × ℕ | p.2 = d p.1} ∧
      (∀ (N : Set ZFSet.{u}) [TransitiveModel N], M ⊆ N → ∀ Y, Real N Y →
        Real N {p : ℕ × Finset ℕ | p.2 ∈ f Y p.1}) ∧
      ∀ (y : ZFSet.{u} → Bool) (n : ℕ) (t : Finset ℕ),
        (∀ m < d n, m ∈ t ↔ y (a m) = true) → (n ∈ value c (fun i ↦ y (e i)) ↔
          t ∈ f {i | e i ∉ Set.range a ∧ y (e i) = true} n) := by
  obtain ⟨l, K, hl, hK, h⟩ := exists_code hcM hc
  have hP := he.real_eq hκ ha
  have hai := ha.injective
  let d (n : ℕ) : ℕ := least {w | ∀ i, i < l n → ∀ m, e i = a m → m < w}
  have hd {n i m : ℕ} (hi : i < l n) (hm : e i = a m) : m < d n := by
    refine least_mem (S := {w | ∀ i, i < l n → ∀ m, e i = a m → m < w}) ?_ i hi m hm
    classical
    let q (i : ℕ) : ℕ := if h : ∃ m, e i = a m then h.choose + 1 else 0
    refine ⟨(Finset.range (l n)).sup q, fun i hi m hm ↦ ?_⟩
    have h1 : ∃ m, e i = a m := ⟨m, hm⟩
    have h2 : q i = m + 1 := by
      have : h1.choose = m := hai (h1.choose_spec.symm.trans hm)
      simp only [q, h1, dite_true, this]
    have h3 : q i ≤ (Finset.range (l n)).sup q := Finset.le_sup (Finset.mem_range.mpr hi)
    omega
  refine ⟨d, fun Y n ↦ {t | ∃ s : Finset ℕ, s ∈ K n ∧ (∀ i, i ∈ s → i < l n) ∧
    ∀ i, i < l n → (i ∈ s ↔ (∃ m, e i = a m ∧ m ∈ t) ∨ i ∈ Y)}, ?_, fun N _ hs Y hY ↦ ?_,
    fun y n t ht ↦ ?_⟩
  · have hp : Term M (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    have hlt {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term M n) : Term M (fun ρ ↦ l (n ρ)) :=
      Term.app hl hn
    have hPt {i m : (ℕ → ZFSet.{u}) → ℕ} (hi : Term M i) (hm : Term M m) :
        DefinablePred M (fun ρ ↦ e (i ρ) = a (m ρ)) := Term.mem (hi.prodMk hm) (.const hP)
    have h1 {n w : (ℕ → ZFSet.{u}) → ℕ} (hn : Term M n) (hw : Term M w) :
        DefinablePred M (fun ρ ↦ ∀ i, i < l (n ρ) → ∀ m, e i = a m → m < w ρ) := by
      rdef [hPt, hlt, hn, hw]
    exact STerm.real (.setOf (hp.snd.eq (Term.least (.setOf
      (h1 hp.fst.shift (.ofDef (.var 0)))))))
  · have hp : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    have hlN : Real N {p : ℕ × ℕ | p.2 = l p.1} := hs hl
    have hKN : Real N {p : ℕ × Finset ℕ | p.2 ∈ K p.1} := hs hK
    have hPN : Real N {p : ℕ × ℕ | e p.1 = a p.2} := hs hP
    have hlt {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term N n) : Term N (fun ρ ↦ l (n ρ)) :=
      Term.app hlN hn
    have hPt {i m : (ℕ → ZFSet.{u}) → ℕ} (hi : Term N i) (hm : Term N m) :
        DefinablePred N (fun ρ ↦ e (i ρ) = a (m ρ)) := Term.mem (hi.prodMk hm) (.const hPN)
    have hKt {n : (ℕ → ZFSet.{u}) → ℕ} {s : (ℕ → ZFSet.{u}) → Finset ℕ} (hn : Term N n)
        (hs : Term N s) : DefinablePred N (fun ρ ↦ s ρ ∈ K (n ρ)) :=
      (Term.mem (hn.prodMk hs) (.const hKN)).of_iff fun _ _ ↦ Iff.rfl
    have h1 {n : (ℕ → ZFSet.{u}) → ℕ} {t : (ℕ → ZFSet.{u}) → Finset ℕ} (hn : Term N n)
        (ht : Term N t) : DefinablePred N (fun ρ ↦ ∃ s : Finset ℕ, s ∈ K (n ρ) ∧
          (∀ i, i ∈ s → i < l (n ρ)) ∧
            ∀ i, i < l (n ρ) → (i ∈ s ↔ (∃ m, e i = a m ∧ m ∈ t ρ) ∨ i ∈ Y)) := by
      rdef [hPt, hlt, hKt, hn, ht]
    exact STerm.real (.setOf (h1 hp.fst hp.snd))
  · have key (i : ℕ) (hi : i < l n) : y (e i) = true ↔ (∃ m, e i = a m ∧ m ∈ t) ∨
        i ∈ {i | e i ∉ Set.range a ∧ y (e i) = true} := by
      by_cases h1 : e i ∈ Set.range a
      · obtain ⟨m, hm⟩ := h1
        have h2 := ht m (hd hi hm.symm)
        rw [← hm]
        refine ⟨fun h ↦ .inl ⟨m, rfl, h2.mpr h⟩, ?_⟩
        rintro (⟨m', h3, h4⟩ | ⟨h3, -⟩)
        · exact h2.mp (hai h3 ▸ h4)
        · exact (h3 ⟨m, hm⟩).elim
      · refine ⟨fun h ↦ .inr ⟨h1, h⟩, ?_⟩
        rintro (⟨m, h3, -⟩ | ⟨-, h3⟩)
        · exact (h1 ⟨m, h3.symm⟩).elim
        · exact h3
    rw [h]
    constructor
    · intro h1
      refine ⟨_, h1, fun i hi ↦ Finset.mem_range.mp (Finset.mem_filter.mp hi).1, fun i hi ↦ ?_⟩
      rw [Finset.mem_filter, Finset.mem_range, and_iff_right hi, key i hi]
    · rintro ⟨s, h1, h2, h3⟩
      convert h1 using 1
      ext i
      rw [Finset.mem_filter, Finset.mem_range]
      by_cases hi : i < l n
      · rw [and_iff_right hi, key i hi, h3 i hi]
      · exact ⟨fun h ↦ (hi h.1).elim, fun h ↦ (hi (h2 i h)).elim⟩

end TopologyByExample.RandomAutomorphisms
