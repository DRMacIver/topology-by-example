/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Finite
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Sets of natural numbers and of finite sets in a transitive model

Sets of natural numbers, and through binary codes also sets of finite sets of natural numbers, are
represented by subsets of `ω`. Predicates about natural numbers, finite sets and such sets
are definable over a transitive model when they are built from sets in the model by the
logical operations. The tactic `rdef` derives this from the shape of the predicate.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel

/-- Types whose elements are numbered by the natural numbers. -/
class Coded (α : Type) where
  /-- The number of an element. -/
  enc : α → ℕ
  /-- The element with a given number. -/
  dec : ℕ → α
  dec_enc : ∀ a, dec (enc a) = a
  enc_dec : ∀ n, enc (dec n) = n

attribute [simp] Coded.dec_enc Coded.enc_dec

/-- The natural numbers number themselves. -/
instance : Coded ℕ := ⟨id, id, fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- Finite sets of natural numbers are numbered by their binary codes. -/
instance : Coded (Finset ℕ) := ⟨code, fs, fs_code, code_fs⟩

/-- The natural number given by a set, or zero. -/
noncomputable def nt (x : ZFSet.{u}) : ℕ := by
  classical exact if h : ∃ n, x = zfNat n then h.choose else 0

/-- The natural number given by a numeral. -/
@[simp] theorem nt_zfNat (n : ℕ) : nt (zfNat.{u} n) = n := by
  have h : ∃ m, zfNat.{u} n = zfNat m := ⟨n, rfl⟩
  rw [nt, dite_eq_left h]
  exact (zfNat_injective h.choose_spec).symm

/-- Sets which are not numerals give zero. -/
theorem nt_of_notMem {x : ZFSet.{u}} (h : x ∉ ZFSet.omega) : nt x = 0 :=
  dite_eq_right fun ⟨_, hn⟩ ↦ h (mem_omega_iff.mpr ⟨_, hn⟩)

/-- A member of `ω` is the numeral of its number. -/
theorem zfNat_nt {x : ZFSet.{u}} (h : x ∈ ZFSet.omega) : zfNat (nt x) = x := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp h
  rw [nt_zfNat]

variable {α β γ : Type} [Coded α] [Coded β] [Coded γ]

/-- The element of a numbered type given by a set. -/
noncomputable def de (α : Type) [Coded α] (x : ZFSet.{u}) : α := Coded.dec (nt x)

/-- The set representing an element of a numbered type. -/
def en (a : α) : ZFSet.{u} := zfNat (Coded.enc a)

/-- Decoding is a left inverse of coding. -/
@[simp] theorem de_en (a : α) : de α (en.{u} a) = a := by simp [de, en]

/-- Codes of elements are numerals. -/
theorem en_mem_omega (a : α) : en.{u} a ∈ ZFSet.omega := zfNat_mem_omega _

/-- Coding is a left inverse of decoding on `ω`. -/
theorem en_de {x : ZFSet.{u}} (h : x ∈ ZFSet.omega) : en (de α x) = x := by
  simp [de, en, zfNat_nt h]

/-- Different elements have different codes. -/
theorem en_injective : Function.Injective (en.{u} (α := α)) := fun a b h ↦ by
  rw [← de_en.{u} a, h, de_en]

/-- The set of elements represented by the members of `x`. -/
def rd (α : Type) [Coded α] (x : ZFSet.{u}) : Set α := {a | en a ∈ x}

/-- The subset of `ω` representing a set of elements. -/
def st (T : Set α) : ZFSet.{u} := ZFSet.sep (fun x ↦ de α x ∈ T) ZFSet.omega

/-- The members of the set representing `T` are the codes of its elements. -/
theorem mem_st {T : Set α} {x : ZFSet.{u}} : x ∈ st T ↔ ∃ a ∈ T, x = en a := by
  rw [st, ZFSet.mem_sep]
  exact ⟨fun ⟨h, h'⟩ ↦ ⟨_, h', (en_de h).symm⟩, fun ⟨a, ha, h⟩ ↦ h ▸ ⟨en_mem_omega a, by simpa⟩⟩

/-- The code of an element belongs to the set representing `T` if and only if the element is in
`T`. -/
@[simp] theorem en_mem_st {T : Set α} {a : α} : en.{u} a ∈ st T ↔ a ∈ T := by
  simp [st, ZFSet.mem_sep, en_mem_omega]

/-- Reading the set representing `T` gives `T`. -/
@[simp] theorem rd_st (T : Set α) : rd α (st.{u} T) = T := Set.ext fun _ ↦ en_mem_st

/-- The representing sets are subsets of `ω`. -/
theorem st_subset (T : Set α) : st.{u} T ⊆ ZFSet.omega := ZFSet.sep_subset

variable (N : Set ZFSet.{u})

/-- A set of natural numbers or finite sets belonging to the model. -/
def Real (T : Set α) : Prop := st T ∈ N

/-- A definable function of the environment with values in a numbered type. -/
def Term (t : (ℕ → ZFSet.{u}) → α) : Prop :=
  DefinablePred N (fun ρ ↦ de α (ρ 0) = t (fun n ↦ ρ (n + 1)))

/-- A definable function of the environment whose values are sets of elements. -/
def STerm (T : (ℕ → ZFSet.{u}) → Set α) : Prop :=
  DefinablePred N (fun ρ ↦ de α (ρ 0) ∈ T (fun n ↦ ρ (n + 1)))

variable {N} [TransitiveModel N]

/-- Quantification over some element of a numbered type is definable. -/
theorem ex_coded {P : α → (ℕ → ZFSet.{u}) → Prop}
    (h : DefinablePred N (fun ρ ↦ P (de α (ρ 0)) (fun n ↦ ρ (n + 1)))) :
    DefinablePred N (fun ρ ↦ ∃ a, P a ρ) := by
  have h' : DefinablePred N (fun ρ ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}), P (de α x) ρ) :=
    .bex' (.const omega_mem) h
  exact h'.of_iff fun ρ _ ↦ ⟨fun ⟨x, _, h⟩ ↦ ⟨_, h⟩, fun ⟨a, h⟩ ↦ ⟨en a, en_mem_omega a, by
    simpa using h⟩⟩

/-- Quantification over all elements of a numbered type is definable. -/
theorem all_coded {P : α → (ℕ → ZFSet.{u}) → Prop}
    (h : DefinablePred N (fun ρ ↦ P (de α (ρ 0)) (fun n ↦ ρ (n + 1)))) :
    DefinablePred N (fun ρ ↦ ∀ a, P a ρ) :=
  (ex_coded (P := fun a ρ ↦ ¬ P a ρ) h.not).not.of_iff fun _ _ ↦ by simp

/-- Equality of definable elements is definable. -/
theorem Term.eq {t s : (ℕ → ZFSet.{u}) → α} (ht : Term N t) (hs : Term N s) :
    DefinablePred N (fun ρ ↦ t ρ = s ρ) :=
  (ex_coded (P := fun a ρ ↦ a = t ρ ∧ a = s ρ) (ht.and hs)).of_iff fun _ _ ↦
    ⟨fun ⟨_, h, h'⟩ ↦ h.symm.trans h', fun h ↦ ⟨_, rfl, h⟩⟩

/-- Membership in a definable set is definable. -/
theorem Term.mem {t : (ℕ → ZFSet.{u}) → α} {T : (ℕ → ZFSet.{u}) → Set α} (ht : Term N t)
    (hT : STerm N T) : DefinablePred N (fun ρ ↦ t ρ ∈ T ρ) :=
  (ex_coded (P := fun a ρ ↦ a = t ρ ∧ a ∈ T ρ) (ht.and hT)).of_iff fun _ _ ↦
    ⟨fun ⟨_, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, rfl, h⟩⟩

private theorem de_eq_iff {x y : ZFSet.{u}} : de α x = de α y ↔ ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
    (x = n ∨ x ∉ ZFSet.omega ∧ n = ∅) ∧ (y = n ∨ y ∉ ZFSet.omega ∧ n = ∅) := by
  have key {x : ZFSet.{u}} {n : ℕ} :
      nt x = n ↔ (x = zfNat n ∨ x ∉ ZFSet.omega ∧ zfNat.{u} n = ∅) := by
    by_cases h : x ∈ ZFSet.omega
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp h
      simp only [nt_zfNat, h, not_true, false_and, or_false]
      exact ⟨fun h ↦ h ▸ rfl, fun h ↦ zfNat_injective h⟩
    · rw [nt_of_notMem h]
      constructor
      · rintro rfl
        exact .inr ⟨h, rfl⟩
      · rintro (rfl | ⟨-, h0⟩)
        · exact (h (zfNat_mem_omega n)).elim
        · exact (zfNat_injective (h0.trans (show ∅ = zfNat 0 from rfl))).symm
  constructor
  · intro h
    have h : nt x = nt y := by
      have := congrArg Coded.enc h
      simpa [de] using this
    exact ⟨zfNat (nt y), zfNat_mem_omega _, key.mp h, key.mp rfl⟩
  · rintro ⟨n, hn, h1, h2⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [de, de, key.mpr h1, key.mpr h2]

/-- The element given by a definable set is definable. -/
theorem Term.ofDef {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm N t) :
    Term N (fun ρ ↦ de α (t ρ)) := by
  have h : DefinablePred N (fun ρ ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
      (ρ 0 = n ∨ ρ 0 ∉ (ZFSet.omega : ZFSet.{u}) ∧ n = ∅) ∧
      (t (fun n ↦ ρ (n + 1)) = n ∨ t (fun n ↦ ρ (n + 1)) ∉ (ZFSet.omega : ZFSet.{u}) ∧ n = ∅)) := by
    have := ht.shift
    zfdef [this.shift]
  exact h.of_iff fun _ _ ↦ de_eq_iff.symm

/-- Each element is definable. -/
theorem Term.const (a : α) : Term N (fun _ ↦ a) := by
  have h := Term.ofDef (N := N) (α := α) (.const (trans omega_mem (en_mem_omega a)))
  simpa using h

omit [TransitiveModel N] in
/-- Definability of elements is not affected by a new first variable. -/
theorem Term.shift {t : (ℕ → ZFSet.{u}) → α} (h : Term N t) :
    Term N (fun ρ ↦ t (fun n ↦ ρ (n + 1))) :=
  (h.reindex (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ ↦ Iff.rfl

/-- Substitution of terms in a definable relation. -/
theorem rel1 {R : α → Prop} (hR : DefinablePred N (fun ρ ↦ R (de α (ρ 0))))
    {t : (ℕ → ZFSet.{u}) → α} (ht : Term N t) : DefinablePred N (fun ρ ↦ R (t ρ)) :=
  (ex_coded (P := fun a ρ ↦ a = t ρ ∧ R a) (ht.and
    ((hR.reindex fun _ ↦ 0).of_iff fun _ _ ↦ Iff.rfl))).of_iff
    fun _ _ ↦ ⟨fun ⟨_, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, rfl, h⟩⟩

/-- Substitution of terms in a definable binary relation. -/
theorem rel2 {R : α → β → Prop} (hR : DefinablePred N (fun ρ ↦ R (de α (ρ 0)) (de β (ρ 1))))
    {t : (ℕ → ZFSet.{u}) → α} {s : (ℕ → ZFSet.{u}) → β} (ht : Term N t) (hs : Term N s) :
    DefinablePred N (fun ρ ↦ R (t ρ) (s ρ)) :=
  (ex_coded (P := fun a ρ ↦ a = t ρ ∧ ∃ b, b = s ρ ∧ R a b) (ht.and
    (ex_coded (P := fun b ρ ↦ b = s (fun n ↦ ρ (n + 1)) ∧ R (de α (ρ 0)) b)
      (hs.shift.and ((hR.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl))))).of_iff
    fun _ _ ↦ ⟨fun ⟨_, h, _, h', hh⟩ ↦ h ▸ h' ▸ hh, fun h ↦ ⟨_, rfl, _, rfl, h⟩⟩

/-- Substitution of a term in a definable function. -/
theorem Term.app1 {F : α → β} (hF : DefinablePred N (fun ρ ↦ de β (ρ 0) = F (de α (ρ 1))))
    {t : (ℕ → ZFSet.{u}) → α} (ht : Term N t) : Term N (fun ρ ↦ F (t ρ)) :=
  rel2 (R := fun b a ↦ b = F a) hF (.ofDef (.var 0)) ht.shift

/-- Substitution of terms in a definable binary function. -/
theorem Term.app2 {F : α → β → γ}
    (hF : DefinablePred N (fun ρ ↦ de γ (ρ 0) = F (de α (ρ 1)) (de β (ρ 2))))
    {t : (ℕ → ZFSet.{u}) → α} {s : (ℕ → ZFSet.{u}) → β} (ht : Term N t) (hs : Term N s) :
    Term N (fun ρ ↦ F (t ρ) (s ρ)) := by
  have h1 : DefinablePred N (fun ρ ↦ ∃ a, a = t (fun n ↦ ρ (n + 1)) ∧
      ∃ b, b = s (fun n ↦ ρ (n + 1)) ∧ de γ (ρ 0) = F a b) :=
    ex_coded (ht.shift.and (ex_coded
      (P := fun b ρ ↦ b = s (fun n ↦ ρ (n + 2)) ∧ de γ (ρ 1) = F (de α (ρ 0)) b)
      (hs.shift.shift.and ((hF.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff
        fun _ _ ↦ Iff.rfl))))
  refine h1.of_iff fun _ _ ↦ ⟨?_, fun h ↦ ⟨_, rfl, _, rfl, h⟩⟩
  rintro ⟨_, rfl, _, rfl, h⟩
  exact h

omit [TransitiveModel N] in
/-- Definability of sets is not affected by a new first variable. -/
theorem STerm.shift {T : (ℕ → ZFSet.{u}) → Set α} (h : STerm N T) :
    STerm N (fun ρ ↦ T (fun n ↦ ρ (n + 1))) :=
  (h.reindex (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ ↦ Iff.rfl

omit [TransitiveModel N] in
/-- The set given by a definable property is definable. -/
theorem STerm.setOf {P : α → (ℕ → ZFSet.{u}) → Prop}
    (h : DefinablePred N (fun ρ ↦ P (de α (ρ 0)) (fun n ↦ ρ (n + 1)))) :
    STerm N (fun ρ ↦ {a | P a ρ}) := h

/-- The set of elements read from a definable set is definable. -/
theorem STerm.ofDef {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm N t) :
    STerm N (fun ρ ↦ rd α (t ρ)) := by
  have hs := ht.shift
  have h : DefinablePred N (fun ρ ↦
      (ρ 0 ∈ (ZFSet.omega : ZFSet.{u}) ∧ ρ 0 ∈ t (fun n ↦ ρ (n + 1))) ∨
      (ρ 0 ∉ (ZFSet.omega : ZFSet.{u}) ∧ ∅ ∈ t (fun n ↦ ρ (n + 1)))) := by zfdef [hs]
  refine h.of_iff fun ρ _ ↦ ?_
  change _ ↔ en (de α (ρ 0)) ∈ t (fun n ↦ ρ (n + 1))
  by_cases h0 : ρ 0 ∈ ZFSet.omega
  · simp [h0, en_de h0]
  · simp [h0, en, FilterMiller.de, nt_of_notMem h0, zfNat]

/-- A set in the model is definable from parameters. -/
theorem STerm.const {T : Set α} (h : Real N T) : STerm N (fun _ ↦ T) := by
  have h : STerm N (fun _ ↦ rd α (st T)) := .ofDef (.const h)
  rwa [rd_st] at h

/-- A set given by a definable predicate without parameters belongs to the model. -/
theorem STerm.real {T : Set α} (h : STerm N (fun _ ↦ T)) : Real N T :=
  sep_mem_of_definable (h.of_iff fun _ _ ↦ Iff.rfl) omega_mem

omit [TransitiveModel N] in
/-- All but the first `k` variables of a definable predicate can be replaced by members of the
model. -/
theorem _root_.TopologyByExample.Forcing.DefinablePred.fix {P : (ℕ → ZFSet.{u}) → Prop}
    (h : DefinablePred N P) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N) (k : ℕ) :
    DefinablePred N (fun ν ↦ P (fun n ↦ if n < k then ν n else ρ (n - k))) := by
  obtain ⟨φ, σ, hσ, h⟩ := h
  refine ⟨φ.reindex fun n ↦ if n % 2 = 0 then (if n / 2 < k then n else 4 * (n / 2 - k) + 1)
    else 4 * (n / 2) + 3, interleave ρ σ, interleave_mem hρ hσ, fun ν hν ↦ ?_⟩
  have hm (i : ℕ) : (if i < k then ν i else ρ (i - k)) ∈ N := by
    split_ifs
    exacts [hν _, hρ _]
  refine (h _ hm).trans ?_
  rw [realize_reindex]
  apply Iff.of_eq
  congr 1
  funext n
  obtain ⟨m, rfl | rfl⟩ : ∃ m, n = 2 * m ∨ n = 2 * m + 1 := ⟨n / 2, by omega⟩
  · rw [interleave_even]
    simp only [Function.comp_apply, Nat.mul_mod_right, ite_true,
      Nat.mul_div_cancel_left m Nat.two_pos]
    split_ifs with hm
    · rw [interleave_even]
    · rw [show 4 * (m - k) + 1 = 2 * (2 * (m - k)) + 1 by omega, interleave_odd, interleave_even]
  · rw [interleave_odd]
    simp only [Function.comp_apply, show (2 * m + 1) % 2 = 1 by omega, one_ne_zero, ite_false,
      show (2 * m + 1) / 2 = m by omega]
    rw [show 4 * m + 3 = 2 * (2 * m + 1) + 1 by omega, interleave_odd, interleave_odd]

/-- A set given by a definable predicate belongs to the model. -/
theorem STerm.real_of {T : (ℕ → ZFSet.{u}) → Set α} (h : STerm N T) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ N) : Real N (T ρ) := by
  refine sep_mem_of_definable ((DefinablePred.fix h hρ 1).of_iff fun ν _ ↦ ?_) omega_mem
  simp

/-- The set of elements read from a member of the model is in the model. -/
theorem real_rd {x : ZFSet.{u}} (hx : x ∈ N) : Real N (rd α x) := STerm.real (.ofDef (.const hx))

/-- Quantification over some set of elements in the model is definable. -/
theorem ex_real {P : Set α → (ℕ → ZFSet.{u}) → Prop}
    (h : DefinablePred N (fun ρ ↦ P (rd α (ρ 0)) (fun n ↦ ρ (n + 1)))) :
    DefinablePred N (fun ρ ↦ ∃ T, Real N T ∧ P T ρ) := by
  have h' : DefinablePred N (fun ρ ↦ ∃ x ∈ N, P (rd α x) ρ) := .ex' h
  exact h'.of_iff fun ρ _ ↦ ⟨fun ⟨x, hx, h⟩ ↦ ⟨_, real_rd hx, h⟩,
    fun ⟨T, hT, h⟩ ↦ ⟨_, hT, by simpa using h⟩⟩

/-- Quantification over all sets of elements in the model is definable. -/
theorem all_real {P : Set α → (ℕ → ZFSet.{u}) → Prop}
    (h : DefinablePred N (fun ρ ↦ P (rd α (ρ 0)) (fun n ↦ ρ (n + 1)))) :
    DefinablePred N (fun ρ ↦ ∀ T, Real N T → P T ρ) :=
  (ex_real (P := fun T ρ ↦ ¬ P T ρ) h.not).not.of_iff fun _ _ ↦ by simp

/-- Functions defined by recursion on the natural numbers are definable. -/
theorem Term.natRec {b : (ℕ → ZFSet.{u}) → β} {s : ℕ → β → (ℕ → ZFSet.{u}) → β} (hb : Term N b)
    (hs : Term N (fun ρ ↦ s (de ℕ (ρ 0)) (de β (ρ 1)) (fun n ↦ ρ (n + 2))))
    {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) :
    Term N (fun ρ ↦ Nat.rec (motive := fun _ ↦ β) (b ρ) (fun k v ↦ s k v ρ) (t ρ)) := by
  let g (ρ : ℕ → ZFSet.{u}) (n : ℕ) : β :=
    Nat.rec (motive := fun _ ↦ β) (b ρ) (fun k v ↦ s k v ρ) n
  let R (ρ : ℕ → ZFSet.{u}) (f : ZFSet.{u}) : Prop := ZFSet.IsFunc ZFSet.omega ZFSet.omega f ∧
    (∀ y ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair ∅ y ∈ f → de β y = b ρ) ∧
    ∀ x ∈ (ZFSet.omega : ZFSet.{u}), ∀ y ∈ (ZFSet.omega : ZFSet.{u}),
      ∀ z ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair x y ∈ f → ZFSet.pair (insert x x) z ∈ f →
        de β z = s (de ℕ x) (de β y) ρ
  have key {ρ : ℕ → ZFSet.{u}} {f : ZFSet.{u}} (hf : R ρ f) (n : ℕ) {y : ZFSet.{u}}
      (hy : ZFSet.pair (zfNat n) y ∈ f) : de β y = g ρ n := by
    induction n generalizing y with
    | zero => exact hf.2.1 y (ZFSet.pair_mem_prod.mp (hf.1.1 hy)).2 hy
    | succ n ih =>
      obtain ⟨x, hx, -⟩ := hf.1.2 _ (zfNat_mem_omega n)
      have h := hf.2.2 _ (zfNat_mem_omega n) x (ZFSet.pair_mem_prod.mp (hf.1.1 hx)).2 y
        (ZFSet.pair_mem_prod.mp (hf.1.1 hy)).2 hx hy
      rw [h, ih hx]
      simp [de, g, Coded.dec]
  have hex (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ N) : ∃ f ∈ N, R ρ f := by
    have hD : Definable3 N (fun k x y ↦ de β y = s (de ℕ k) (de β x) ρ) := by
      have h1 : DefinablePred N (fun ρ ↦ de β (ρ 2) = s (de ℕ (ρ 0)) (de β (ρ 1))
          (fun n ↦ ρ (n + 3))) :=
        (hs.reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | n + 3 => n + 3)).of_iff fun _ _ ↦ Iff.rfl
      exact (DefinablePred.fix h1 hρ 3).of_iff fun ν _ ↦ by simp
    obtain ⟨f, hf, hfF, h0, h1⟩ := exists_sequence_of_definable (M := N) omega_mem
      (en_mem_omega (b ρ)) hD fun k _ x _ ↦ ⟨_, en_mem_omega (s (de ℕ k) (de β x) ρ), by simp⟩
    refine ⟨f, hf, hfF, fun y _ hy ↦ ?_, fun x hx y _ z _ hy hz ↦ ?_⟩
    · rw [← apply_eq_of_mem (isFunction_of_isFunc hfF) hy, h0, de_en]
    · rw [← apply_eq_of_mem (isFunction_of_isFunc hfF) hy,
        ← apply_eq_of_mem (isFunction_of_isFunc hfF) hz]
      exact h1 x hx
  have hR : DefinablePred N (fun ρ ↦ R (fun n ↦ ρ (n + 1)) (ρ 0)) := by
    have hb' : DefinablePred N (fun ρ ↦ de β (ρ 0) = b (fun n ↦ ρ (n + 2))) := hb.shift
    have hs' : DefinablePred N (fun ρ ↦ de β (ρ 0) =
        s (de ℕ (ρ 2)) (de β (ρ 1)) (fun n ↦ ρ (n + 4))) :=
      (hs.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n + 3 => n + 4)).of_iff fun _ _ ↦ Iff.rfl
    zfdef [hb', hs']
  have hG : DefinablePred N (fun ρ ↦ ∃ f ∈ N, R (fun n ↦ ρ (n + 1)) f ∧
      ∃ x ∈ (ZFSet.omega : ZFSet.{u}), de ℕ x = t (fun n ↦ ρ (n + 1)) ∧
        ∃ y ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair x y ∈ f ∧ de β (ρ 0) = de β y) := by
    have ht' : DefinablePred N (fun ρ ↦ de ℕ (ρ 0) = t (fun n ↦ ρ (n + 3))) := ht.shift.shift
    have hR' : DefinablePred N (fun ρ ↦ R (fun n ↦ ρ (n + 2)) (ρ 0)) :=
      (hR.reindex (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ ↦ Iff.rfl
    have he : DefinablePred N (fun ρ ↦ de β (ρ 3) = de β (ρ 0)) :=
      (Term.ofDef (.var 3)).eq (.ofDef (.var 0))
    zfdef [hR', ht', he]
  refine hG.of_iff fun ρ hρ ↦ ?_
  have hρ' : ∀ i, ρ (i + 1) ∈ N := fun i ↦ hρ (i + 1)
  constructor
  · rintro ⟨f, -, hf, x, hx, hxt, y, -, hy, h⟩
    refine h.trans (.trans (key hf (de ℕ x) ?_) (by rw [hxt]))
    change ZFSet.pair (zfNat (nt x)) y ∈ f
    rwa [zfNat_nt hx]
  · intro h
    obtain ⟨f, hf, hRf⟩ := hex _ hρ'
    obtain ⟨y, hy, -⟩ := hRf.1.2 _ (en_mem_omega (t fun n ↦ ρ (n + 1)))
    exact ⟨f, hf, hRf, _, en_mem_omega _, de_en _, y, (ZFSet.pair_mem_prod.mp (hRf.1.1 hy)).2, hy,
      h.trans (key hRf _ hy).symm⟩

end TopologyByExample.Forcing.FilterMiller
