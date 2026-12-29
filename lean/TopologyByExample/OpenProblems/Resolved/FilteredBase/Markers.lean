/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# An open map recording a point-countable base

Each point carries a countable sequence of optional marks chosen
from the basic sets containing it. The topology records both
individual marked slots and the erasure of labels from the enumeration
of active sets when they occur as marks. One can always extend a finite
initial segment to mark all active labels, giving the openness of the
projection.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open TopologicalSpace Set Function

namespace TopologyByExample.OpenProblems.Resolved.FilteredBase

open Opit1MobiOrderedCpMauldin

namespace Marking

variable {X : Type} [TopologicalSpace X]

private structure Chart (X : Type) [TopologicalSpace X] where
  B : Set (Set X)
  hb : IsTopologicalBasis B
  tag : X → ℕ → Set X
  valid : ∀ x n, tag x n ∈ B ∧ x ∈ tag x n
  cover : ∀ x a, a ∈ B → x ∈ a → ∃ n, tag x n = a

private abbrev Slots (X : Type) := ℕ → Set X → Bool

private def Valid (C : Chart X) (x : X) (u : Slots X) :=
  (∀ n a, u n a = true → a ∈ C.B ∧ x ∈ a) ∧
  (∀ n a b, u n a = true → u n b = true → a = b)

private structure Pt (C : Chart X) where
  x : X
  u : Slots X
  hu : Valid C x u

variable {C : Chart X}

private def active (y : Pt C) := {a ∈ C.B | y.x ∈ a}

private noncomputable def missing (y : Pt C) (n : ℕ) : Option (Set X) := by
  classical
  exact if ∃ k, y.u k (C.tag y.x n) = true then none else some (C.tag y.x n)

private abbrev Kind := Unit ⊕ ℕ ⊕ ℕ ⊕ ℕ

private def test (C : Chart X) : Kind → Option (Set X) → Set (Pt C)
  | .inl _, some a => {y | a ∈ active y}
  | .inr (.inl n), some a => {y | y.u n a = true}
  | .inr (.inr (.inl n)), some a => {y | a ∈ active y ∧ y.u n a = false}
  | .inr (.inr (.inr n)), some a => {y | a ∈ active y ∧ missing y n ≠ some a}
  | .inr (.inr (.inr n)), none => {y | missing y n = none}
  | _, none => ∅

local instance chartTopology (C : Chart X) : TopologicalSpace (Pt C) :=
  generateFrom (range fun i : Kind × Option (Set X) ↦ test C i.1 i.2)

private theorem open_test (k : Kind) (j : Option (Set X)) : IsOpen (test C k j) :=
  isOpen_generateFrom_of_mem ⟨(k, j), rfl⟩

private theorem chart (h : HasPointCountableBase X) : Nonempty (Chart X) := by
  obtain ⟨B, hb, hc⟩ := h
  have hn (x : X) : {a ∈ B | x ∈ a}.Nonempty := by
    obtain ⟨U, hu, hx, _⟩ := hb.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨U, hu, hx⟩
  choose t ht using fun x ↦ (hc x).exists_eq_range (hn x)
  refine ⟨B, hb, t, fun x n ↦ ?_, fun x a ha hx ↦ ?_⟩
  · exact show t x n ∈ {a ∈ B | x ∈ a} from (ht x).symm ▸ mem_range_self n
  exact show a ∈ range (t x) from (ht x) ▸ (show a ∈ {b ∈ B | x ∈ b} from ⟨ha, hx⟩)

private theorem continuous_x : Continuous (Pt.x (C := C)) := by
  refine C.hb.continuous_iff.mpr fun U hu ↦ ?_
  have he : Pt.x ⁻¹' U = test C (.inl ()) (some U) := by
    ext
    simp [test, active, hu]
  rw [he]
  exact open_test _ _

private theorem test_active {k : Kind} {a : Set X} {y : Pt C}
    (h : y ∈ test C k (some a)) : a ∈ active y := by
  rcases k with _ | (n | (n | n))
  · exact h
  · exact y.hu.1 n a h
  · exact h.1
  exact h.1

private theorem used (y : Pt C) (n : ℕ) :
    missing y n = none ↔ ∃ k, y.u k (C.tag y.x n) = true := by
  simp [missing]

private theorem slot_open (n : ℕ) (a : Set X) (b : Bool) :
    IsOpen {y : Pt C | a ∈ active y ∧ y.u n a = b} := by
  cases b
  · exact open_test (.inr (.inr (.inl n))) (some a)
  have he : {y : Pt C | a ∈ active y ∧ y.u n a = true} = test C (.inr (.inl n)) (some a) :=
    Set.ext fun y ↦ and_iff_right_of_imp (fun h ↦ y.hu.1 n a h)
  rw [he]
  exact open_test _ _

private theorem separate {y z : Pt C} (hx : y.x = z.x) (hn : y ≠ z) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ y ∈ U ∧ z ∈ V ∧ Disjoint U V := by
  have hne : ∃ n a, y.u n a ≠ z.u n a := by
    by_contra! h
    have : y.u = z.u := funext fun n ↦ funext (h n)
    cases y
    cases z
    simp_all
  obtain ⟨n, a, h⟩ := hne
  have ha : a ∈ active y := by
    by_cases he : y.u n a = true
    · exact y.hu.1 _ _ he
    have hz : z.u n a = true := by
      by_contra h'
      exact h ((Bool.eq_false_iff.mpr he).trans (Bool.eq_false_iff.mpr h').symm)
    exact ⟨(z.hu.1 _ _ hz).1, hx ▸ (z.hu.1 _ _ hz).2⟩
  exact ⟨_, _, slot_open n a (y.u n a), slot_open n a (z.u n a), ⟨ha, rfl⟩,
    ⟨⟨ha.1, hx ▸ ha.2⟩, rfl⟩, disjoint_left.mpr fun _ hu hv ↦ h (hu.2.symm.trans hv.2)⟩

private theorem t1 [T1Space X] : T1Space (Pt C) := by
  refine t1Space_iff_exists_open.mpr fun y z hn ↦ ?_
  by_cases hx : y.x = z.x
  · obtain ⟨U, V, hu, _, hy, hz, hd⟩ := separate hx hn
    exact ⟨U, hu, hy, fun h ↦ disjoint_left.mp hd h hz⟩
  exact ⟨_, isOpen_compl_singleton.preimage continuous_x, hx, fun h ↦ h rfl⟩

private theorem t2 [T2Space X] : T2Space (Pt C) := by
  refine (t2Space_iff _).mpr fun y z hn ↦ ?_
  by_cases hx : y.x = z.x
  · exact separate hx hn
  obtain ⟨U, V, hu, hv, hy, hz, hd⟩ := t2_separation hx
  exact ⟨_, _, hu.preimage continuous_x, hv.preimage continuous_x, hy, hz, hd.preimage _⟩

private theorem t2_fiber (x : X) : T2Space ↥((Pt.x (C := C)) ⁻¹' {x}) := by
  refine (t2Space_iff _).mpr fun y z hn ↦ ?_
  have hx : y.val.x = z.val.x := (show y.val.x = x from y.property).trans
    (show z.val.x = x from z.property).symm
  obtain ⟨U, V, hu, hv, hy, hz, hd⟩ := separate hx (fun he ↦ hn (Subtype.ext he))
  exact ⟨_, _, hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal,
    hy, hz, hd.preimage _⟩

private theorem compact_valid (C : Chart X) (x : X) :
    IsCompact {u | Valid C x u} := by
  have ho (n : ℕ) (a : Set X) : IsOpen {u : Slots X | u n a = true} :=
    (isOpen_discrete {true}).preimage (f := fun u : Slots X ↦ u n a)
      ((continuous_apply a).comp (continuous_apply n))
  apply IsClosed.isCompact
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro u hu
  have h : ¬ Valid C x u := hu
  by_cases h₁ : ∀ n a, u n a = true → a ∈ C.B ∧ x ∈ a
  · have h₂ := mt (And.intro h₁) h
    push Not at h₂
    obtain ⟨n, a, b, ha, hb, hn⟩ := h₂
    refine ⟨_, ?_, (ho n a).inter (ho n b), ha, hb⟩
    exact fun _ hv hv' ↦ hn (hv'.2 n a b hv.1 hv.2)
  push Not at h₁
  obtain ⟨n, a, ht, hn⟩ := h₁
  exact ⟨_, fun _ hv hv' ↦ hn (hv'.1 n a hv).1 (hv'.1 n a hv).2, ho n a, ht⟩

private def attach (C : Chart X) (x : X) (u : {u | Valid C x u}) : Pt C :=
  ⟨x, u.val, u.property⟩

private theorem continuous_attach (C : Chart X) (x : X) :
    Continuous (attach C x) := by
  have ho (n : ℕ) (a : Set X) (b : Bool) :
      IsOpen {u : {u | Valid C x u} | u.val n a = b} :=
    (isOpen_discrete {b}).preimage (f := fun u : {u | Valid C x u} ↦ u.val n a)
      ((continuous_apply a).comp ((continuous_apply n).comp continuous_subtypeVal))
  have oc (p : Prop) : IsOpen {_u : {u | Valid C x u} | p} := by
    by_cases h : p <;> simp [h]
  have hn (n : ℕ) : IsOpen {u : {u | Valid C x u} | missing (attach C x u) n = none} := by
    simp only [used, ofPred_exists]
    exact isOpen_iUnion fun k ↦ ho k (C.tag x n) true
  apply continuous_generateFrom_iff.mpr
  rintro _ ⟨⟨k, j⟩, rfl⟩
  rcases k with _ | (n | (n | n)) <;> rcases j with _ | a
  · exact isOpen_empty
  · exact oc (a ∈ C.B ∧ x ∈ a)
  · exact isOpen_empty
  · exact ho n a true
  · exact isOpen_empty
  · exact (oc (a ∈ C.B ∧ x ∈ a)).inter (ho n a false)
  · exact hn n
  refine (oc (a ∈ C.B ∧ x ∈ a)).inter
    (show IsOpen {u : {u | Valid C x u} | missing (attach C x u) n ≠ some a} from ?_)
  by_cases he : C.tag x n = a
  · subst a
    convert hn n using 1
    ext u
    by_cases h : ∃ k, u.val k (C.tag x n) = true <;> simp [missing, attach, h]
  convert (isOpen_univ (X := {u | Valid C x u})) using 1
  ext u
  by_cases h : ∃ k, u.val k (C.tag x n) = true
  · simp [missing, attach, h]
  simp [missing, attach, h, he]

private theorem compact_fiber (x : X) : IsCompact (Pt.x (C := C) ⁻¹' {x}) := by
  have : CompactSpace {u | Valid C x u} := isCompact_iff_compactSpace.mp (compact_valid C x)
  have he : Pt.x ⁻¹' {x} = range (attach C x) := by
    ext ⟨z, u, hu⟩
    constructor
    · intro hx
      change z = x at hx
      subst z
      exact ⟨⟨u, hu⟩, rfl⟩
    rintro ⟨v, hv⟩
    exact (congrArg Pt.x hv).symm
  rw [he]
  exact isCompact_range (continuous_attach C x)

private def Approx (U : Set (Pt C)) :=
  ∀ y ∈ U, ∃ V : Set X, IsOpen V ∧ y.x ∈ V ∧
    ∃ N : ℕ, ∀ z : Pt C, z.x ∈ V → (∀ k < N, z.u k = y.u k) →
      (∀ n, missing z n = none) → z ∈ U

private theorem approx_test (k : Kind) (j : Option (Set X)) : Approx (test C k j) := by
  intro y hy
  cases j with
  | none =>
    rcases k with _ | (n | (n | n))
    · exact (notMem_empty y hy).elim
    · exact (notMem_empty y hy).elim
    · exact (notMem_empty y hy).elim
    exact ⟨univ, isOpen_univ, mem_univ _, 0, fun z _ _ he ↦ he n⟩
  | some a =>
    obtain ⟨ha, hya⟩ := test_active hy
    refine ⟨a, C.hb.isOpen ha, hya, ?_⟩
    rcases k with _ | (n | (n | n))
    · exact ⟨0, fun _ h _ _ ↦ ⟨ha, h⟩⟩
    · refine ⟨n + 1, fun z _ he _ ↦ ?_⟩
      exact (congrFun (he n (Nat.lt_succ_self n)) a).trans hy
    · refine ⟨n + 1, fun z h he _ ↦ ⟨⟨ha, h⟩, ?_⟩⟩
      exact (congrFun (he n (Nat.lt_succ_self n)) a).trans hy.2
    exact ⟨0, fun _ h _ he ↦ ⟨⟨ha, h⟩, fun e ↦ by cases (he n).symm.trans e⟩⟩

private theorem approx {U : Set (Pt C)} (ho : IsOpen U) : Approx U := by
  change GenerateOpen _ U at ho
  induction ho with
  | basic s h =>
    obtain ⟨⟨k, j⟩, rfl⟩ := h
    exact approx_test k j
  | univ => exact fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, 0, fun _ _ _ _ ↦ mem_univ _⟩
  | inter s t _ _ hs ht =>
    intro y hy
    obtain ⟨V, hv, hyv, n, hn⟩ := hs y hy.1
    obtain ⟨W, hw, hyw, m, hm⟩ := ht y hy.2
    exact ⟨V ∩ W, hv.inter hw, ⟨hyv, hyw⟩, max n m, fun z hz he h ↦
      ⟨hn z hz.1 (fun i hi ↦ he i (hi.trans_le (le_max_left _ _))) h,
       hm z hz.2 (fun i hi ↦ he i (hi.trans_le (le_max_right _ _))) h⟩⟩
  | sUnion s _ h =>
    intro y hy
    obtain ⟨U, hu, hyu⟩ := mem_sUnion.mp hy
    obtain ⟨V, hv, hyv, n, hn⟩ := h _ hu y hyu
    exact ⟨V, hv, hyv, n, fun z hz he hp ↦ mem_sUnion.mpr ⟨U, hu, hn z hz he hp⟩⟩

private theorem finite_row (y : Pt C) (n : ℕ) :
    {a | y.u n a = true}.Finite :=
  (show {a | y.u n a = true}.Subsingleton from fun a ha b hb ↦ y.hu.2 n a b ha hb).finite

private theorem extend (y : Pt C) (N : ℕ) (x : X)
    (hx : ∀ k < N, ∀ a, y.u k a = true → x ∈ a) :
    ∃ z : Pt C, z.x = x ∧ (∀ k < N, z.u k = y.u k) ∧ ∀ n, missing z n = none := by
  classical
  let u (k : ℕ) : Set X → Bool :=
    if k < N then y.u k else fun a ↦ decide (C.tag x (k - N) = a)
  have hu : Valid C x u := by
    constructor
    · intro k a h
      by_cases hk : k < N
      · rw [show u k = y.u k by simp [u, hk]] at h
        exact ⟨(y.hu.1 k a h).1, hx k hk a h⟩
      have he : C.tag x (k - N) = a := by simpa [u, hk] using h
      exact he ▸ C.valid x (k - N)
    intro k a b ha hb
    by_cases hk : k < N
    · rw [show u k = y.u k by simp [u, hk]] at ha hb
      exact y.hu.2 _ _ _ ha hb
    simp only [u, hk, ↓reduceIte, decide_eq_true_eq] at ha hb
    exact ha.symm.trans hb
  refine ⟨⟨x, u, hu⟩, rfl, fun k hk ↦ ?_, fun n ↦ (used _ _).mpr ⟨N + n, ?_⟩⟩
  · exact show u k = y.u k by simp [u, hk]
  change u (N + n) (C.tag x n) = true
  simp [u]

private theorem open_x : IsOpenMap (Pt.x (C := C)) := by
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨V, hv, hyv, N, he⟩ := approx hu y hy
  let T := ⋃ k < N, {a | y.u k a = true}
  have ht : T.Finite := (finite_lt_nat N).biUnion fun k _ ↦ finite_row y k
  have ha : ∀ a ∈ T, a ∈ active y := by
    intro a ha
    obtain ⟨k, _, hk⟩ := mem_iUnion₂.mp ha
    exact y.hu.1 k a hk
  refine ⟨V ∩ ⋂₀ T, ?_, hv.inter (ht.isOpen_sInter fun a h ↦ C.hb.isOpen (ha a h).1),
    hyv, mem_sInter.mpr fun a h ↦ (ha a h).2⟩
  intro x hx
  obtain ⟨z, rfl, hz, hn⟩ := extend y N x fun k hk a h ↦
    mem_sInter.mp hx.2 a (mem_iUnion₂.mpr ⟨k, hk, h⟩)
  exact ⟨z, he _ hx.1 hz hn, rfl⟩


private theorem missing_active (y : Pt C) (n : ℕ) (a : Set X)
    (h : missing y n = some a) : a ∈ active y := by
  by_cases he : ∃ k, y.u k (C.tag y.x n) = true
  · simp [missing, he] at h
  have ha : C.tag y.x n = a := by simpa [missing, he] using h
  rw [← ha]
  exact C.valid _ _

private theorem classified (y : Pt C) (a : Set X) (ha : a ∈ active y) :
    (∃ n, missing y n = some a) ∨ ∃ k, y.u k a = true := by
  by_cases he : ∃ k, y.u k a = true
  · exact .inr he
  obtain ⟨n, hn⟩ := C.cover y.x a ha.1 ha.2
  exact .inl ⟨n, by simp [missing, hn, he]⟩

end Marking

open Marking

/-- An open compact-fibre expansion of a point-countable base with
point-finite tests for labels that have disappeared from the enumeration. -/
public theorem markers {X : Type} [TopologicalSpace X] [T1Space X]
    (h : HasPointCountableBase X) :
    ∃ (Y : Type) (tY : TopologicalSpace Y) (p : Y → X)
        (J : Type) (A : Y → Set J) (D : Y → ℕ → Option J)
        (V : ℕ → J → Set Y) (O : ℕ → Option J → Set Y),
      T1Space Y ∧ (T2Space X → T2Space Y) ∧ IsOpenBicompactMap p ∧
      (∀ a, IsOpen {y | a ∈ A y}) ∧
      (∀ y n a, D y n = some a → a ∈ A y) ∧
      (∀ n a, IsOpen {y | a ∈ A y ∧ D y n ≠ some a}) ∧
      (∀ n, IsOpen {y | D y n = none}) ∧
      (∀ n a, IsOpen (V n a)) ∧
      (∀ y n, {a | y ∈ V n a}.Finite) ∧
      (∀ y a, a ∈ A y → (∃ n, D y n = some a) ∨ ∃ n, y ∈ V n a) ∧
      (∀ n a y, y ∈ O n (some a) → a ∈ A y) ∧
      tY = generateFrom (range fun i : ℕ × Option J ↦ O i.1 i.2) := by
  obtain ⟨C⟩ := chart h
  let : TopologicalSpace (Pt C) := chartTopology C
  obtain ⟨k, hk⟩ := exists_surjective_nat Kind
  refine ⟨Pt C, inferInstance, Pt.x, Set X, active, missing,
    fun n a ↦ {y | y.u n a = true}, fun n ↦ test C (k n), t1, fun _ ↦ t2,
    ⟨continuous_x, open_x, ?_, fun x ↦ ⟨compact_fiber x, t2_fiber x⟩⟩,
    fun a ↦ open_test (.inl ()) (some a), missing_active,
    fun n a ↦ open_test (.inr (.inr (.inr n))) (some a),
    fun n ↦ open_test (.inr (.inr (.inr n))) none,
    fun n a ↦ open_test (.inr (.inl n)) (some a), finite_row, classified,
    fun _ _ _ h ↦ test_active h, ?_⟩
  · exact fun x ↦ ⟨⟨x, fun _ _ ↦ false, by simp [Valid]⟩, rfl⟩
  apply congrArg generateFrom
  ext S
  constructor
  · rintro ⟨⟨l, a⟩, rfl⟩
    obtain ⟨n, rfl⟩ := hk l
    exact ⟨(n, a), rfl⟩
  rintro ⟨⟨n, a⟩, rfl⟩
  exact ⟨(k n, a), rfl⟩

assert_standard_axioms markers

end TopologyByExample.OpenProblems.Resolved.FilteredBase
