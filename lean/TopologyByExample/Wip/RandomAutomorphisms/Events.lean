/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Real
public import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
public import TopologyByExample.Forcing.FilterMiller.Calculus

/-!
# Sequences of events which belong to a transitive model

A probability space need not belong to a transitive model `N`, but some sequences of its events are
given by objects of `N`. We require only that the measures of the finite Boolean combinations of
the terms of such a sequence can be compared with the rational numbers in `N`.

* `trace`: the finite set of the indices below `m` of the events containing a point.
* `EventModel`: a class of sequences of events with this property. It is closed under pairs, and it
  contains the sequences of finite Boolean combinations which are given by a sequence in `N`.
* `EvTerm`: events which depend definably on parameters. They are closed under Boolean operations
  and quantification over finite sets.
* `EventModel.lt_measure`: the comparison of the measure of such an event with a rational number is
  definable in `N`.
* `exists_real_choice`: a definable relation between natural numbers and elements of a numbered type
  contains a function which belongs to `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller MeasureTheory Filter

/-! ### Least elements -/

section Least

variable {N : Set ZFSet.{u}} [TransitiveModel N] {α : Type} [Coded α]

/-- The element of a set with the least number. For the empty set it is the element with
number zero. -/
noncomputable def least (S : Set α) : α := Coded.dec (sInf (Coded.enc '' S))

theorem least_mem {S : Set α} (h : S.Nonempty) : least S ∈ S := by
  obtain ⟨a, ha, h'⟩ := Nat.sInf_mem (h.image Coded.enc)
  rwa [least, ← h', Coded.dec_enc]

private theorem eq_least_iff {S : Set α} {a : α} : a = least S ↔
    (a ∈ S ∧ ∀ b, b ∈ S → Coded.enc a ≤ Coded.enc b) ∨ (∀ b, b ∉ S) ∧ Coded.enc a = 0 := by
  rcases S.eq_empty_or_nonempty with rfl | h
  · have h0 : least (∅ : Set α) = Coded.dec 0 := by simp [least]
    rw [h0]
    simp only [Set.mem_empty_iff_false, false_and, not_false_eq_true, implies_true, true_and,
      false_or]
    exact ⟨fun h ↦ by rw [h, Coded.enc_dec], fun h ↦ by rw [← h, Coded.dec_enc]⟩
  · have h1 : ∀ b ∈ S, Coded.enc (least S) ≤ Coded.enc b := fun b hb ↦ by
      rw [least, Coded.enc_dec]
      exact Nat.sInf_le ⟨b, hb, rfl⟩
    constructor
    · rintro rfl
      exact .inl ⟨least_mem h, h1⟩
    · rintro (⟨h2, h3⟩ | ⟨h2, -⟩)
      · rw [← Coded.dec_enc a, le_antisymm (h3 _ (least_mem h)) (h1 a h2), Coded.dec_enc]
      · exact (h2 _ h.some_mem).elim

/-- The least element of a definable set is definable. -/
theorem Term.least {S : (ℕ → ZFSet.{u}) → Set α} (hS : STerm N S) :
    Term N (fun ρ ↦ least (S ρ)) := by
  have h : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
      (de α (ρ 0) ∈ S (fun n ↦ ρ (n + 1)) ∧
        ∀ b, b ∈ S (fun n ↦ ρ (n + 1)) → Coded.enc (de α (ρ 0)) ≤ Coded.enc b) ∨
      (∀ b, b ∉ S (fun n ↦ ρ (n + 1))) ∧ Coded.enc (de α (ρ 0)) = 0) := by
    rdef [hS, Term.enc]
  exact h.of_iff fun ρ _ ↦ eq_least_iff.symm

/-- **Choice of numbers.** A relation in the model contains a function in the model. -/
theorem exists_real_choice {S : Set (ℕ × α)} (hS : Real N S) :
    ∃ f : ℕ → α, Real N {p : ℕ × α | p.2 = f p.1} ∧ ∀ n, (∃ a, (n, a) ∈ S) → (n, f n) ∈ S := by
  refine ⟨fun n ↦ RandomAutomorphisms.least {a | (n, a) ∈ S}, STerm.real (.setOf ?_),
    fun n ⟨a, ha⟩ ↦ least_mem (S := {a | (n, a) ∈ S}) ⟨a, ha⟩⟩
  have h1 : Term N (fun ρ : ℕ → ZFSet.{u} ↦
      RandomAutomorphisms.least {a | ((de (ℕ × α) (ρ 0)).1, a) ∈ S}) := Term.least (by rdef)
  rdef [h1]

/-- A function in the model is definable. -/
theorem Term.app {β : Type} [Coded β] {f : β → α} (hf : Real N {p : β × α | p.2 = f p.1})
    {t : (ℕ → ZFSet.{u}) → β} (ht : Term N t) : Term N (fun ρ ↦ f (t ρ)) := by
  have h : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
      (t (fun n ↦ ρ (n + 1)), de α (ρ 0)) ∈ {p : β × α | p.2 = f p.1}) := by
    refine Term.mem ?_ (.const hf)
    rdef [ht]
  exact h.of_iff fun _ _ ↦ Iff.rfl

end Least

/-! ### Events -/

variable {Ω : Type v}

open scoped Classical in
/-- The indices below `m` of the events which contain the point `ω`. -/
noncomputable def trace (e : ℕ → Set Ω) (m : ℕ) (ω : Ω) : Finset ℕ :=
  (Finset.range m).filter fun i ↦ ω ∈ e i

@[simp] theorem mem_trace {e : ℕ → Set Ω} {m : ℕ} {ω : Ω} {i : ℕ} :
    i ∈ trace e m ω ↔ i < m ∧ ω ∈ e i := by
  simp [trace]

/-- The Boolean combination of the first terms of a sequence of events given by a truth table. The
table is the finite set of the codes of the traces for which the combination is true. -/
def combo (e : ℕ → Set Ω) (t : ℕ × Finset ℕ) : Set Ω :=
  {ω | Coded.enc (trace e t.1 ω) ∈ t.2}

variable [MeasurableSpace Ω]

theorem measurableSet_trace_eq {e : ℕ → Set Ω} (he : ∀ n, MeasurableSet (e n)) (m : ℕ)
    (v : Finset ℕ) : MeasurableSet {ω | trace e m ω = v} := by
  have h : {ω | trace e m ω = v} = ⋂ i, {ω | (i < m ∧ ω ∈ e i) ↔ i ∈ v} := by
    ext ω
    simp [Finset.ext_iff]
  rw [h]
  refine .iInter fun i ↦ ?_
  by_cases h1 : i < m <;> by_cases h2 : i ∈ v <;> simp only [h1, h2, true_and, false_and,
    iff_true, iff_false, iff_self, Set.ofPred_true, Set.ofPred_false, MeasurableSet.univ,
    MeasurableSet.empty]
  · exact he i
  · exact (he i).compl

/-- The trace takes finitely many values, so all sets defined by it are measurable. -/
theorem measurableSet_trace {e : ℕ → Set Ω} (he : ∀ n, MeasurableSet (e n)) (m : ℕ)
    (P : Finset ℕ → Prop) : MeasurableSet {ω | P (trace e m ω)} := by
  have h : {ω | P (trace e m ω)} = ⋃ v : {v // P v}, {ω | trace e m ω = v} := by
    ext ω
    simp
  rw [h]
  exact .iUnion fun v ↦ measurableSet_trace_eq he m v

/-- A class of sequences of events whose finite Boolean combinations have measures which are
known in the transitive model `N`. -/
structure EventModel (N : Set ZFSet.{u}) (μ : Measure Ω) where
  /-- The sequences. -/
  seqs : Set (ℕ → Set Ω)
  /-- The events are measurable. -/
  meas : ∀ e ∈ seqs, ∀ n, MeasurableSet (e n)
  /-- The measures of the Boolean combinations can be compared with the rational numbers. -/
  table : ∀ e ∈ seqs, Real N {t : (ℕ × Finset ℕ) × ℕ × ℕ |
    (t.2.1 : ℝ) < t.2.2 * μ.real (combo e t.1)}
  /-- Two sequences form one sequence. -/
  merge : ∀ e ∈ seqs, ∀ e' ∈ seqs, ∃ d ∈ seqs, (∀ n, d (2 * n) = e n) ∧ ∀ n, d (2 * n + 1) = e' n
  /-- A sequence of Boolean combinations which is given in the model belongs to the class. -/
  closed : ∀ e ∈ seqs, ∀ t : ℕ → ℕ × Finset ℕ,
    Real N {p : ℕ × ℕ × Finset ℕ | p.2 = t p.1} → (fun n ↦ combo e (t n)) ∈ seqs

variable {N : Set ZFSet.{u}} {e : ℕ → Set Ω}

/-- The members of a set of natural numbers which are smaller than `m`. -/
noncomputable def cut (X : Set ℕ) (m : ℕ) : Finset ℕ := by
  classical exact (Finset.range m).filter (· ∈ X)

@[simp] theorem mem_cut {X : Set ℕ} {m i : ℕ} : i ∈ cut X m ↔ i < m ∧ i ∈ X := by
  simp [cut]

/-- An event depending on parameters is definable from the sequence `e` if it is given by a property
of the set of the indices of the events containing a point, and some definable relation decides this
property for all large `m` from the part of the set below `m`. -/
def EvTerm (N : Set ZFSet.{u}) (e : ℕ → Set Ω) (A : (ℕ → ZFSet.{u}) → Set Ω) : Prop :=
  ∃ (F : (ℕ → ZFSet.{u}) → Set ℕ → Prop) (Q : (ℕ → ZFSet.{u}) → ℕ → Finset ℕ → Prop),
    DefinablePred N (fun ρ ↦ Q (fun n ↦ ρ (n + 2)) (de ℕ (ρ 0)) (de (Finset ℕ) (ρ 1))) ∧
    (∀ ρ, ∀ᶠ m in atTop, ∀ X, F ρ X ↔ Q ρ m (cut X m)) ∧ ∀ ρ, A ρ = {ω | F ρ {i | ω ∈ e i}}

namespace EvTerm

variable {A B : (ℕ → ZFSet.{u}) → Set Ω}

omit [MeasurableSpace Ω]

/-- Definability of events is not affected by a new first variable. -/
theorem shift (h : EvTerm N e A) : EvTerm N e (fun ρ ↦ A (fun n ↦ ρ (n + 1))) := by
  obtain ⟨F, Q, hQ, h, hA⟩ := h
  exact ⟨fun ρ ↦ F (fun n ↦ ρ (n + 1)), fun ρ ↦ Q (fun n ↦ ρ (n + 1)),
    (hQ.reindex (fun | 0 => 0 | 1 => 1 | n + 2 => n + 3)).of_iff fun _ _ ↦ Iff.rfl,
    fun ρ ↦ h _, fun ρ ↦ hA _⟩

theorem congr (h : EvTerm N e A) (h' : ∀ ρ, A ρ = B ρ) : EvTerm N e B := by
  obtain rfl : A = B := funext h'
  exact h

theorem compl (h : EvTerm N e A) : EvTerm N e (fun ρ ↦ (A ρ)ᶜ) := by
  obtain ⟨F, Q, hQ, h, hA⟩ := h
  refine ⟨fun ρ X ↦ ¬ F ρ X, fun ρ m v ↦ ¬ Q ρ m v, hQ.not, fun ρ ↦ ?_, fun ρ ↦ ?_⟩
  · filter_upwards [h ρ] with m hm X
    rw [hm]
  · exact congrArg (fun B : Set Ω ↦ Bᶜ) (hA ρ)

theorem inter (h : EvTerm N e A) (h' : EvTerm N e B) : EvTerm N e (fun ρ ↦ A ρ ∩ B ρ) := by
  obtain ⟨F, Q, hQ, h, hA⟩ := h
  obtain ⟨F', Q', hQ', h', hB⟩ := h'
  refine ⟨fun ρ X ↦ F ρ X ∧ F' ρ X, fun ρ m v ↦ Q ρ m v ∧ Q' ρ m v, hQ.and hQ', fun ρ ↦ ?_,
    fun ρ ↦ ?_⟩
  · filter_upwards [h ρ, h' ρ] with m hm hm' X
    rw [hm, hm']
  · exact congrArg₂ (· ∩ ·) (hA ρ) (hB ρ)

theorem union (h : EvTerm N e A) (h' : EvTerm N e B) : EvTerm N e (fun ρ ↦ A ρ ∪ B ρ) :=
  (h.compl.inter h'.compl).compl.congr fun ρ ↦ by rw [Set.compl_inter, compl_compl, compl_compl]

/-- Events on which two events agree. -/
theorem iff (h : EvTerm N e A) (h' : EvTerm N e B) :
    EvTerm N e (fun ρ ↦ {ω | ω ∈ A ρ ↔ ω ∈ B ρ}) :=
  ((h.inter h').union (h.compl.inter h'.compl)).congr fun ρ ↦ by
    ext ω
    simp only [Set.mem_union, Set.mem_inter_iff, Set.mem_compl_iff, Set.mem_ofPred_eq]
    tauto

/-- A definable statement about the parameters. -/
theorem prop {P : (ℕ → ZFSet.{u}) → Prop} (h : DefinablePred N P) :
    EvTerm N e (fun ρ ↦ {_ω | P ρ}) :=
  ⟨fun ρ _ ↦ P ρ, fun ρ _ _ ↦ P ρ, h.shift.shift, fun _ ↦ .of_forall fun _ _ ↦ Iff.rfl,
    fun _ ↦ rfl⟩

variable [TransitiveModel N]

/-- A term of the sequence with a definable index. -/
theorem base {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) : EvTerm N e (fun ρ ↦ e (t ρ)) := by
  refine ⟨fun ρ X ↦ t ρ ∈ X, fun ρ _ v ↦ t ρ ∈ v, ?_, fun ρ ↦ ?_, fun ρ ↦ rfl⟩
  · exact Term.finMem ht.shift.shift (.ofDef (.var 1))
  · filter_upwards [eventually_gt_atTop (t ρ)] with m hm X
    rw [mem_cut, and_iff_right hm]

/-- The trace of a point below a definable number. -/
theorem trace_eq {t : (ℕ → ZFSet.{u}) → ℕ} {f : (ℕ → ZFSet.{u}) → Finset ℕ} (ht : Term N t)
    (hf : Term N f) : EvTerm N e (fun ρ ↦ {ω | trace e (t ρ) ω = f ρ}) := by
  refine ⟨fun ρ X ↦ ∀ i, i ∈ f ρ ↔ i < t ρ ∧ i ∈ X, fun ρ _ v ↦ ∀ i, i ∈ f ρ ↔ i < t ρ ∧ i ∈ v,
    ?_, fun ρ ↦ ?_, fun ρ ↦ ?_⟩
  · rdef [ht, hf]
  · filter_upwards [eventually_ge_atTop (t ρ)] with m hm X
    refine forall_congr' fun i ↦ ?_
    have : i < t ρ → i < m := fun h ↦ h.trans_le hm
    rw [mem_cut]
    tauto
  · ext ω
    simp only [Set.mem_ofPred_eq, Finset.ext_iff, mem_trace]
    exact forall_congr' fun i ↦ iff_comm

/-- A definable property of the trace of a point below a definable number. -/
theorem of_trace {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t)
    {P : Finset ℕ → (ℕ → ZFSet.{u}) → Prop}
    (hP : DefinablePred N (fun ρ ↦ P (de (Finset ℕ) (ρ 0)) (fun n ↦ ρ (n + 1)))) :
    EvTerm N e (fun ρ ↦ {ω | P (trace e (t ρ) ω) ρ}) := by
  refine ⟨fun ρ X ↦ P (cut X (t ρ)) ρ,
    fun ρ _ v ↦ ∃ w : Finset ℕ, (∀ i : ℕ, i ∈ w ↔ i ∈ v ∧ i < t ρ) ∧ P w ρ, ?_, fun ρ ↦ ?_,
    fun ρ ↦ ?_⟩
  · refine ex_coded (.and ?_ ?_)
    · rdef [ht]
    · exact (hP.reindex (fun | 0 => 0 | n + 1 => n + 3)).of_iff fun _ _ ↦ Iff.rfl
  · filter_upwards [eventually_ge_atTop (t ρ)] with m hm X
    have hc : ∀ i, i ∈ cut X (t ρ) ↔ i ∈ cut X m ∧ i < t ρ := fun i ↦ by
      have : i < t ρ → i < m := fun h ↦ h.trans_le hm
      rw [mem_cut, mem_cut]
      tauto
    constructor
    · exact fun h ↦ ⟨_, hc, h⟩
    · rintro ⟨w, hw, h⟩
      have : w = cut X (t ρ) := Finset.ext fun i ↦ (hw i).trans (hc i).symm
      exact this ▸ h
  · ext ω
    have : trace e (t ρ) ω = cut {i | ω ∈ e i} (t ρ) := by
      ext i
      simp
    simp only [Set.mem_ofPred_eq, this]

/-- A Boolean combination given by a definable table. -/
theorem combo {t : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ} (ht : Term N t) :
    EvTerm N e (fun ρ ↦ combo e (t ρ)) :=
  of_trace (P := fun v ρ ↦ Coded.enc v ∈ (t ρ).2) ht.fst
    (Term.finMem (Term.enc (α := Finset ℕ) (.ofDef (.var 0))) ht.shift.snd)

/-- Events which are definable from the even or the odd terms of a sequence. -/
theorem half {d : ℕ → Set Ω} {c : ℕ} (hc : c ≤ 1) (hd : ∀ i, d (2 * i + c) = e i)
    (h : EvTerm N e A) : EvTerm N d A := by
  obtain ⟨F, Q, hQ, h, hA⟩ := h
  refine ⟨fun ρ X ↦ F ρ {i | 2 * i + c ∈ X}, fun ρ m v ↦ ∃ (m' : ℕ) (w : Finset ℕ),
    (m = 2 * m' ∨ m = 2 * m' + 1) ∧ (∀ i : ℕ, i ∈ w ↔ i < m' ∧ 2 * i + c ∈ v) ∧ Q ρ m' w,
    ?_, fun ρ ↦ ?_, fun ρ ↦ ?_⟩
  · refine ex_coded (ex_coded (.and ?_ (.and ?_ ?_)))
    · rdef
    · rdef
    · exact (hQ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4)).of_iff fun _ _ ↦ Iff.rfl
  · obtain ⟨M, hM⟩ := eventually_atTop.mp (h ρ)
    filter_upwards [eventually_ge_atTop (2 * M)] with m hm X
    have hw : ∀ m' i, (m = 2 * m' ∨ m = 2 * m' + 1) →
        (i ∈ cut {i | 2 * i + c ∈ X} m' ↔ i < m' ∧ 2 * i + c ∈ cut X m) := by
      intro m' i hm'
      rw [mem_cut, mem_cut]
      have : i < m' → 2 * i + c < m := by omega
      simp only [Set.mem_ofPred_eq]
      tauto
    constructor
    · intro hF
      have h1 : m = 2 * (m / 2) ∨ m = 2 * (m / 2) + 1 := by omega
      exact ⟨m / 2, _, h1, fun i ↦ hw _ i h1, (hM _ (by omega) _).mp hF⟩
    · rintro ⟨m', w, h1, h2, h3⟩
      have : w = cut {i | 2 * i + c ∈ X} m' :=
        Finset.ext fun i ↦ (h2 i).trans (hw m' i h1).symm
      exact (hM m' (by omega) _).mpr (this ▸ h3)
  · rw [hA]
    simp only [Set.mem_ofPred_eq, hd]

/-- Quantification over a definable finite set. -/
theorem exists_mem {K : (ℕ → ZFSet.{u}) → Finset ℕ} (hK : Term N K)
    {A : ℕ → (ℕ → ZFSet.{u}) → Set Ω}
    (h : EvTerm N e (fun ρ ↦ A (de ℕ (ρ 0)) (fun n ↦ ρ (n + 1)))) :
    EvTerm N e (fun ρ ↦ {ω | ∃ k ∈ K ρ, ω ∈ A k ρ}) := by
  obtain ⟨F, Q, hQ, h, hA⟩ := h
  have hA' (k : ℕ) (ρ : ℕ → ZFSet.{u}) : A k ρ = {ω | F (envCons (en k) ρ) {i | ω ∈ e i}} := by
    have := hA (envCons (en k) ρ)
    rw [← this]
    change A k ρ = A (de ℕ (en k)) ρ
    rw [de_en]
  refine ⟨fun ρ X ↦ ∃ k ∈ K ρ, F (envCons (en k) ρ) X,
    fun ρ m v ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}), de ℕ x ∈ K ρ ∧ Q (envCons x ρ) m v, ?_,
    fun ρ ↦ ?_, fun ρ ↦ ?_⟩
  · refine DefinablePred.bex' (.const omega_mem) (.and
      (Term.finMem (.ofDef (.var 0)) hK.shift.shift.shift) ?_)
    exact (hQ.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 3)).of_iff
      fun ρ _ ↦ by
        have : (fun n ↦ ρ ((fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 3 : ℕ → ℕ) (n + 2))) =
            envCons (ρ 0) (fun n ↦ ρ (n + 3)) := by
          funext n
          cases n <;> rfl
        exact iff_of_eq (congrArg (fun σ ↦ Q σ (de ℕ (ρ 1)) (de (Finset ℕ) (ρ 2))) this)
  · have h1 : ∀ᶠ m in atTop, ∀ k ∈ K ρ, ∀ X,
        F (envCons (en k) ρ) X ↔ Q (envCons (en k) ρ) m (cut X m) := by
      rw [eventually_all_finset]
      exact fun k _ ↦ h _
    filter_upwards [h1] with m hm X
    constructor
    · rintro ⟨k, hk, hF⟩
      exact ⟨en k, en_mem_omega k, by rwa [de_en], (hm k hk X).mp hF⟩
    · rintro ⟨x, hx, hk, hF⟩
      refine ⟨_, hk, (hm _ hk X).mpr ?_⟩
      rwa [en_de hx]
  · ext ω
    simp only [Set.mem_ofPred_eq, hA']

end EvTerm

/-! ### Measures of definable events -/

namespace EventModel

variable {μ : Measure Ω} (E : EventModel N μ)
  {A : (ℕ → ZFSet.{u}) → Set Ω}

include E in
theorem measurableSet (he : e ∈ E.seqs) (hA : EvTerm N e A) (ρ : ℕ → ZFSet.{u}) :
    MeasurableSet (A ρ) := by
  obtain ⟨F, Q, -, h, hA⟩ := hA
  obtain ⟨m, hm⟩ := (h ρ).exists
  have : A ρ = {ω | Q ρ m (trace e m ω)} := by
    rw [hA]
    exact Set.ext fun ω ↦ hm _
  rw [this]
  exact measurableSet_trace (E.meas e he) m _

omit [MeasurableSpace Ω] in
/-- A definable event is a Boolean combination of terms of the sequence. -/
private theorem exists_table {Q : Finset ℕ → Prop} {m : ℕ} {B : Set Ω}
    (h : ∀ ω, ω ∈ B ↔ Q (trace e m ω)) :
    ∃ S : Finset ℕ, (∀ v : Finset ℕ, (∀ i ∈ v, i < m) → (Coded.enc v ∈ S ↔ Q v)) ∧
      ∀ T : Finset ℕ, (∀ v : Finset ℕ, (∀ i ∈ v, i < m) → (Coded.enc v ∈ T ↔ Q v)) →
        combo e (m, T) = B := by
  classical
  refine ⟨((Finset.range m).powerset.filter Q).image Coded.enc, fun v hv ↦ ?_, fun T hT ↦ ?_⟩
  · rw [Finset.mem_image]
    constructor
    · rintro ⟨w, hw, hwv⟩
      have : w = v := by rw [← Coded.dec_enc w, hwv, Coded.dec_enc]
      exact this ▸ (Finset.mem_filter.mp hw).2
    · intro hQ
      exact ⟨v, Finset.mem_filter.mpr
        ⟨Finset.mem_powerset.mpr fun i hi ↦ Finset.mem_range.mpr (hv i hi), hQ⟩, rfl⟩
  · ext ω
    rw [h, combo, Set.mem_ofPred_eq]
    exact hT _ fun i hi ↦ (mem_trace.mp hi).1

/-- The pairs of a level and a table which determine a relation from this level on. -/
private def Settled (q : ℕ → ℕ → Finset ℕ → Prop) (p : ℕ × ℕ × Finset ℕ) : Prop :=
  (∀ m : ℕ, p.2.1 ≤ m → ∀ v w : Finset ℕ, (∀ i : ℕ, i ∈ v → i < m) →
    (∀ i : ℕ, i ∈ w ↔ i ∈ v ∧ i < p.2.1) → (q p.1 m v ↔ q p.1 p.2.1 w)) ∧
  ∀ v : Finset ℕ, (∀ i : ℕ, i ∈ v → i < p.2.1) → (Coded.enc v ∈ p.2.2 ↔ q p.1 p.2.1 v)

variable [TransitiveModel N]

omit [MeasurableSpace Ω] in
private theorem settled_real {q : ℕ → ℕ → Finset ℕ → Prop} (hq : DefinablePred N
    (fun ρ : ℕ → ZFSet.{u} ↦ q (de ℕ (ρ 0)) (de ℕ (ρ 1)) (de (Finset ℕ) (ρ 2)))) :
    Real N {p | Settled q p} := by
  have hq' {a b : (ℕ → ZFSet.{u}) → ℕ} {f : (ℕ → ZFSet.{u}) → Finset ℕ} (ha : Term N a)
      (hb : Term N b) (hf : Term N f) : DefinablePred N (fun ρ ↦ q (a ρ) (b ρ) (f ρ)) := by
    have h1 : DefinablePred N (fun ρ ↦ ∃ (i j : ℕ) (g : Finset ℕ),
        i = a ρ ∧ j = b ρ ∧ g = f ρ ∧ q i j g) := by
      refine ex_coded (ex_coded (ex_coded (.and (by rdef [ha]) (.and (by rdef [hb])
        (.and (by rdef [hf]) ?_)))))
      exact (hq.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    exact h1.of_iff fun ρ _ ↦ ⟨by rintro ⟨_, _, _, rfl, rfl, rfl, h⟩; exact h,
      fun h ↦ ⟨_, _, _, rfl, rfl, rfl, h⟩⟩
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have f (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Finset ℕ) (ρ k)) := .ofDef (.var k)
  have p (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × Finset ℕ) (ρ k)) := .ofDef (.var k)
  refine STerm.real (.setOf (.and ?_ ?_))
  · refine all_coded (.imp (Term.le (p 1).snd.fst (w 0)) (all_coded (all_coded (.imp ?_
      (.imp ?_ (.iff (hq' (p 3).fst (w 2) (f 1)) (hq' (p 3).fst (p 3).snd.fst (f 0))))))))
    · exact all_coded (.imp (Term.finMem (w 0) (f 2)) (Term.lt (w 0) (w 3)))
    · exact all_coded (.iff (Term.finMem (w 0) (f 1)) (.and (Term.finMem (w 0) (f 2))
        (Term.lt (w 0) (p 4).snd.fst)))
  · refine all_coded (.imp ?_ (.iff (Term.finMem (f 0).enc (p 1).snd.snd)
      (hq' (p 1).fst (p 1).snd.fst (f 0))))
    exact all_coded (.imp (Term.finMem (w 0) (f 1)) (Term.lt (w 0) (p 2).snd.fst))

/-- **Measures of definable events** can be compared with rational numbers in the model. -/
theorem lt_measure (he : e ∈ E.seqs) (hA : EvTerm N e A) {p q : (ℕ → ZFSet.{u}) → ℕ}
    (hp : Term N p) (hq : Term N q) :
    DefinablePred N (fun ρ ↦ (p ρ : ℝ) < q ρ * μ.real (A ρ)) := by
  obtain ⟨F, Q, hQ, h, hA⟩ := hA
  replace h : ∀ ρ, ∀ᶠ m in atTop, ∀ ω, ω ∈ A ρ ↔ Q ρ m (trace e m ω) := fun ρ ↦ by
    filter_upwards [h ρ] with m hm ω
    rw [hA]
    exact hm _
  let R := {t : (ℕ × Finset ℕ) × ℕ × ℕ | (t.2.1 : ℝ) < t.2.2 * μ.real (combo e t.1)}
  have hR : Real N R := E.table e he
  have hQ' : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
      Q (fun n ↦ ρ (n + 4)) (de ℕ (ρ 2)) (de (Finset ℕ) (ρ 0))) :=
    (hQ.reindex (fun | 0 => 2 | 1 => 0 | n + 2 => n + 4)).of_iff fun _ _ ↦ Iff.rfl
  have h1 : DefinablePred N (fun ρ ↦ ∃ M : ℕ, ∀ m : ℕ, M ≤ m → ∃ S : Finset ℕ,
      (∀ v : Finset ℕ, (∀ i : ℕ, i ∈ v → i < m) → (Coded.enc v ∈ S ↔ Q ρ m v)) ∧
      ((m, S), p ρ, q ρ) ∈ R) := by
    rdef [hp, hq, hQ', Term.enc]
  refine h1.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨M, hM⟩
    obtain ⟨m, hm, hmM⟩ := ((h ρ).and (eventually_ge_atTop M)).exists
    obtain ⟨S, hS, hR⟩ := hM m hmM
    obtain ⟨-, -, h2⟩ := exists_table hm
    rw [← h2 S hS]
    exact hR
  · intro hlt
    obtain ⟨M, hM⟩ := eventually_atTop.mp (h ρ)
    refine ⟨M, fun m hm ↦ ?_⟩
    obtain ⟨S, hS, h2⟩ := exists_table (hM m hm)
    refine ⟨S, hS, ?_⟩
    change (p ρ : ℝ) < q ρ * μ.real (combo e (m, S))
    rwa [h2 S hS]

omit [MeasurableSpace Ω] in
/-- A definable sequence of events consists of Boolean combinations given by a sequence in the
model. -/
theorem exists_combo {A : ℕ → Set Ω} (hA : EvTerm N e (fun ρ ↦ A (de ℕ (ρ 0)))) :
    ∃ t : ℕ → ℕ × Finset ℕ, Real N {p : ℕ × ℕ × Finset ℕ | p.2 = t p.1} ∧
      (fun n ↦ combo e (t n)) = A := by
  obtain ⟨F, Q, hQ, h, hA⟩ := hA
  -- the levels from which the relation is correct, with their tables
  let q (n : ℕ) : ℕ → Finset ℕ → Prop := Q fun i ↦ if i = 0 then en n else ∅
  have hq : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
      q (de ℕ (ρ 0)) (de ℕ (ρ 1)) (de (Finset ℕ) (ρ 2))) := by
    have h1 := (DefinablePred.fix hQ (ρ := fun _ ↦ ∅) (fun _ ↦ empty_mem N) 3).reindex
      (fun | 0 => 2 | 1 => 3 | _ => 0)
    have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}),
        de ℕ x = de ℕ (ρ 0) ∧ Q (fun i ↦ if i = 0 then x else ∅) (de ℕ (ρ 1))
          (de (Finset ℕ) (ρ 2))) := by
      refine DefinablePred.bex' (.const omega_mem) (.and (by rdef) (h1.of_iff fun ρ _ ↦ ?_))
      have : (fun n ↦ if n + 2 < 3 then ρ 0 else ∅) =
          fun i ↦ if i = 0 then ρ 0 else (∅ : ZFSet.{u}) := by
        funext i
        cases i <;> simp
      exact iff_of_eq (congrArg (fun σ ↦ Q σ (de ℕ (ρ 2)) (de (Finset ℕ) (ρ 3))) this)
    refine h2.of_iff fun ρ _ ↦ ⟨fun ⟨x, hx, hxρ, h⟩ ↦ ?_, fun h ↦ ⟨_, en_mem_omega _, ?_, h⟩⟩
    · dsimp only [q]
      rwa [← hxρ, en_de hx]
    · rw [de_en]
  let T : Set (ℕ × ℕ × Finset ℕ) := {p | Settled q p}
  have hT : Real N T := settled_real hq
  obtain ⟨t, ht, htT⟩ := exists_real_choice hT
  refine ⟨t, ht, ?_⟩
  · funext n
    let ρ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then en n else ∅
    have hAn : A n = {ω | F ρ {i | ω ∈ e i}} := by
      rw [← hA ρ]
      exact congrArg A (de_en n).symm
    obtain ⟨M, hM⟩ := eventually_atTop.mp (h ρ)
    have hcut : ∀ {k m : ℕ} (X : Set ℕ), k ≤ m → ∀ i, i ∈ cut X k ↔ i ∈ cut X m ∧ i < k := by
      intro k m X hkm i
      rw [mem_cut, mem_cut]
      have : i < k → i < m := fun h ↦ h.trans_le hkm
      tauto
    have hlt : ∀ (X : Set ℕ) (m : ℕ), ∀ i ∈ cut X m, i < m := fun X m i hi ↦ (mem_cut.mp hi).1
    have hex : ∃ a, (n, a) ∈ T := by
      obtain ⟨S, hS, -⟩ := exists_table (e := e) (Q := q n M) (m := M)
        (B := {ω | q n M (trace e M ω)}) fun _ ↦ Iff.rfl
      refine ⟨(M, S), fun m hm v w hv hw ↦ ?_, hS⟩
      have hvm : cut (v : Set ℕ) m = v := by
        ext i
        rw [mem_cut, Finset.mem_coe]
        exact and_iff_right_of_imp (hv i)
      have hwm : cut (v : Set ℕ) M = w := by
        ext i
        rw [mem_cut, Finset.mem_coe, hw i]
        exact and_comm
      have h1 := hM m hm v
      have h2 := hM M le_rfl v
      rw [hvm] at h1
      rw [hwm] at h2
      exact h1.symm.trans h2
    obtain ⟨h1, h2⟩ := htT n hex
    ext ω
    have h3 : trace e (t n).1 ω = cut {i | ω ∈ e i} (t n).1 := by
      ext i
      simp
    rw [combo, Set.mem_ofPred_eq, h2 _ fun i hi ↦ (mem_trace.mp hi).1, h3, hAn]
    exact ((hM _ (le_max_left M (t n).1) _).trans
      (h1 _ (le_max_right _ _) _ _ (hlt _ _) (hcut _ (le_max_right _ _)))).symm

/-- A definable sequence of events belongs to the class. -/
theorem mem_seqs (he : e ∈ E.seqs) {A : ℕ → Set Ω}
    (hA : EvTerm N e (fun ρ ↦ A (de ℕ (ρ 0)))) : A ∈ E.seqs := by
  obtain ⟨t, ht, rfl⟩ := exists_combo hA
  exact E.closed e he t ht

/-- A family of events with numbered indices belongs to the class. -/
def Fam {α : Type} [Coded α] (A : α → Set Ω) : Prop := (fun n ↦ A (Coded.dec n)) ∈ E.seqs

omit [TransitiveModel N] in
theorem Fam.measurableSet {α : Type} [Coded α] {A : α → Set Ω} (h : E.Fam A) (a : α) :
    MeasurableSet (A a) := by
  have := E.meas _ h (Coded.enc a)
  rwa [Coded.dec_enc] at this

omit [MeasurableSpace Ω] in
/-- The members of a family of the class with definable indices. -/
theorem Fam.evTerm {α : Type} [Coded α] {A : α → Set Ω} {t : (ℕ → ZFSet.{u}) → α}
    (ht : Term N t) : EvTerm N (fun n ↦ A (Coded.dec n)) (fun ρ ↦ A (t ρ)) :=
  (EvTerm.base ht.enc).congr fun ρ ↦ by rw [Coded.dec_enc]

/-- A definable family of events belongs to the class. -/
theorem fam (he : e ∈ E.seqs) {α : Type} [Coded α] {A : α → Set Ω}
    (hA : EvTerm N e (fun ρ ↦ A (de α (ρ 0)))) : E.Fam A :=
  E.mem_seqs (A := fun n ↦ A (Coded.dec n)) he hA

end EventModel

end TopologyByExample.RandomAutomorphisms
