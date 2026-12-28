/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.Order.Ring.Nat
public import TopologyByExample.Forcing.Model.Functions
public import TopologyByExample.Forcing.Satisfaction.CodedFormulas

/-!
# Bounded definitions of the coded formulas

The set of codes of formulas, the depth and the order of the codes are characterized by formulas
with bounded quantifiers. A code is recognized by a finite sequence which builds it from its
subformulas.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- `g` is a finite formation sequence ending at `x` (over `w = ω`). -/
def IsFormationSeq (w g x : ZFSet.{u}) : Prop :=
  ∃ k ∈ w, ZFSet.IsFunc (insert k k) (ran g) g ∧
    ZFSet.pair k x ∈ g ∧
    ∀ m ∈ insert k k, ∀ y ∈ ran g, ZFSet.pair m y ∈ g →
      (∃ i ∈ w, ∃ j ∈ w,
        y = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨
        y = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) ∨
      (∃ m₁ ∈ m, ∃ y₁ ∈ ran g, ZFSet.pair m₁ y₁ ∈ g ∧
        (y = ZFSet.pair (zfNat 2) y₁ ∨ y = ZFSet.pair (zfNat 4) y₁)) ∨
      (∃ m₁ ∈ m, ∃ m₂ ∈ m, ∃ y₁ ∈ ran g, ∃ y₂ ∈ ran g,
        ZFSet.pair m₁ y₁ ∈ g ∧ ZFSet.pair m₂ y₂ ∈ g ∧
        y = ZFSet.pair (zfNat 3) (ZFSet.pair y₁ y₂))

/-- Helper: any finite transitive-class closure under `∅`, `upair`, `sUnion` contains every
`zfNat n` and every finite set of its elements. -/
theorem zfNat_mem_of_omega_mem {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    (hW : ZFSet.omega.{u} ∈ T) (n : ℕ) : zfNat.{u} n ∈ T :=
  hT hW (zfNat_mem_omega n)

theorem singleton_mem_of_closed {T : Set ZFSet.{u}}
    (hUp : ∀ x ∈ T, ∀ y ∈ T, ({x, y} : ZFSet.{u}) ∈ T)
    {x : ZFSet.{u}} (hx : x ∈ T) : ({x} : ZFSet.{u}) ∈ T := by
  simpa only [ZFSet.pair_eq_singleton] using hUp x hx x hx

theorem pair_mem_of_closed {T : Set ZFSet.{u}}
    (hUp : ∀ x ∈ T, ∀ y ∈ T, ({x, y} : ZFSet.{u}) ∈ T)
    {x y : ZFSet.{u}} (hx : x ∈ T) (hy : y ∈ T) : ZFSet.pair x y ∈ T :=
  hUp _ (singleton_mem_of_closed hUp hx) _ (hUp _ hx _ hy)

theorem insert_mem_of_closed {T : Set ZFSet.{u}}
    (hUp : ∀ x ∈ T, ∀ y ∈ T, ({x, y} : ZFSet.{u}) ∈ T)
    (hUn : ∀ x ∈ T, ZFSet.sUnion x ∈ T)
    {x y : ZFSet.{u}} (hx : x ∈ T) (hy : y ∈ T) : insert x y ∈ T := by
  rw [ZFSet.insert_eq, ← ZFSet.sUnion_pair]
  exact hUn _ (hUp _ (singleton_mem_of_closed hUp hx) _ hy)

/-- Every `codeFormula φ` has a formation sequence lying inside any transitive class `T`
containing `ω` and closed under `upair` and `sUnion`. -/
theorem exists_formationSeq_in {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    (hW : ZFSet.omega.{u} ∈ T)
    (hUp : ∀ x ∈ T, ∀ y ∈ T, ({x, y} : ZFSet.{u}) ∈ T)
    (hUn : ∀ x ∈ T, ZFSet.sUnion x ∈ T)
    (φ : ZFFormula) :
    ∃ g ∈ T, IsFormationSeq ZFSet.omega g (codeFormula.{u} φ) := by
  have hEmpty : (∅ : ZFSet.{u}) ∈ T := zfNat_mem_of_omega_mem hT hW 0
  have hNat : ∀ n : ℕ, zfNat.{u} n ∈ T := zfNat_mem_of_omega_mem hT hW
  have hPair : ∀ {a b}, a ∈ T → b ∈ T → ZFSet.pair a b ∈ T := fun ha hb =>
    pair_mem_of_closed hUp ha hb
  have hIns : ∀ {a b}, a ∈ T → b ∈ T → insert a b ∈ T := fun ha hb =>
    insert_mem_of_closed hUp hUn ha hb
  -- Build a list `l : List ZFSet.{u}` of coded subformulas ending in `codeFormula φ`, then turn
  -- it into a function on `zfNat l.length`.
  have hBuild : ∀ ψ : ZFFormula, ∃ (k : ℕ) (f : ℕ → ZFSet.{u}),
      f k = codeFormula.{u} ψ ∧
      (∀ m ≤ k, f m ∈ T) ∧
      (∀ m ≤ k,
        (∃ i j : ℕ, f m = ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat i) (zfNat j)) ∨
          f m = ZFSet.pair (zfNat 1) (ZFSet.pair (zfNat i) (zfNat j))) ∨
        (∃ m₁ < m, f m = ZFSet.pair (zfNat 2) (f m₁) ∨
          f m = ZFSet.pair (zfNat 4) (f m₁)) ∨
        (∃ m₁ < m, ∃ m₂ < m, f m = ZFSet.pair (zfNat 3) (ZFSet.pair (f m₁) (f m₂)))) := by
    intro ψ; induction ψ with
    | mem i j =>
      refine ⟨0, fun _ => codeFormula (.mem i j), rfl,
        fun _ _ => hPair (hNat 0) (hPair (hNat i) (hNat j)),
        fun _ _ => Or.inl ⟨i, j, Or.inl rfl⟩⟩
    | eq i j =>
      refine ⟨0, fun _ => codeFormula (.eq i j), rfl,
        fun _ _ => hPair (hNat 1) (hPair (hNat i) (hNat j)),
        fun _ _ => Or.inl ⟨i, j, Or.inr rfl⟩⟩
    | not ψ ih =>
      obtain ⟨k, f, hfk, hfT, hfStep⟩ := ih
      let f' : ℕ → ZFSet.{u} := fun m => if m ≤ k then f m else ZFSet.pair (zfNat 2) (f k)
      refine ⟨k + 1, f', by simp [f', hfk]; rfl, fun m hm => ?_, fun m hm => ?_⟩
      · dsimp only [f']; split_ifs with h
        · exact hfT m h
        · exact hPair (hNat 2) (hfT k le_rfl)
      · by_cases h : m ≤ k
        · have hf'eq : ∀ r ≤ k, f' r = f r := fun r hr => by simp only [hr, ↓reduceIte, f']
          rw [hf'eq m h]
          rcases hfStep m h with h0 | ⟨m₁, hm₁, h1⟩ | ⟨m₁, hm₁, m₂, hm₂, h2⟩
          · exact Or.inl h0
          · exact Or.inr (Or.inl ⟨m₁, hm₁, by rw [hf'eq m₁ (by omega)]; exact h1⟩)
          · exact Or.inr (Or.inr ⟨m₁, hm₁, m₂, hm₂, by
              rw [hf'eq m₁ (by omega), hf'eq m₂ (by omega)]; exact h2⟩)
        · have hmk : m = k + 1 := by omega
          subst hmk
          exact Or.inr (Or.inl ⟨k, Nat.lt_succ_self k, Or.inl (by simp [f'])⟩)
    | ex ψ ih =>
      obtain ⟨k, f, hfk, hfT, hfStep⟩ := ih
      let f' : ℕ → ZFSet.{u} := fun m => if m ≤ k then f m else ZFSet.pair (zfNat 4) (f k)
      refine ⟨k + 1, f', by simp [f', hfk]; rfl, fun m hm => ?_, fun m hm => ?_⟩
      · dsimp only [f']; split_ifs with h
        · exact hfT m h
        · exact hPair (hNat 4) (hfT k le_rfl)
      · by_cases h : m ≤ k
        · have hf'eq : ∀ r ≤ k, f' r = f r := fun r hr => by simp only [hr, ↓reduceIte, f']
          rw [hf'eq m h]
          rcases hfStep m h with h0 | ⟨m₁, hm₁, h1⟩ | ⟨m₁, hm₁, m₂, hm₂, h2⟩
          · exact Or.inl h0
          · exact Or.inr (Or.inl ⟨m₁, hm₁, by rw [hf'eq m₁ (by omega)]; exact h1⟩)
          · exact Or.inr (Or.inr ⟨m₁, hm₁, m₂, hm₂, by
              rw [hf'eq m₁ (by omega), hf'eq m₂ (by omega)]; exact h2⟩)
        · have hmk : m = k + 1 := by omega
          subst hmk
          exact Or.inr (Or.inl ⟨k, Nat.lt_succ_self k, Or.inr (by simp [f'])⟩)
    | and ψ₁ ψ₂ ih₁ ih₂ =>
      obtain ⟨k₁, f₁, hf₁k, hf₁T, hf₁Step⟩ := ih₁
      obtain ⟨k₂, f₂, hf₂k, hf₂T, hf₂Step⟩ := ih₂
      let k := k₁ + 1 + k₂ + 1
      let f' : ℕ → ZFSet.{u} := fun m =>
        if m ≤ k₁ then f₁ m
        else if m ≤ k₁ + 1 + k₂ then f₂ (m - (k₁ + 1))
        else ZFSet.pair (zfNat 3) (ZFSet.pair (f₁ k₁) (f₂ k₂))
      refine ⟨k, f', by
          have h1 : ¬ k ≤ k₁ := by omega
          have h2 : ¬ k ≤ k₁ + 1 + k₂ := by omega
          simp only [hf₁k, hf₂k, h1, ↓reduceIte, h2, f']; rfl,
        fun m _ => ?_, fun m hm => ?_⟩
      · dsimp only [f']; split_ifs with h1 h2
        · exact hf₁T m h1
        · exact hf₂T (m - (k₁ + 1)) (by omega)
        · exact hPair (hNat 3) (hPair (hf₁T k₁ le_rfl) (hf₂T k₂ le_rfl))
      · by_cases h1 : m ≤ k₁
        · have heq : ∀ r ≤ k₁, f' r = f₁ r := fun r hr => by simp only [hr, ↓reduceIte, f']
          rw [heq m h1]
          rcases hf₁Step m h1 with h0 | ⟨m₁, hm₁, hA⟩ | ⟨m₁, hm₁, m₂, hm₂, hB⟩
          · exact Or.inl h0
          · exact Or.inr (Or.inl ⟨m₁, hm₁, by rw [heq m₁ (by omega)]; exact hA⟩)
          · exact Or.inr (Or.inr ⟨m₁, hm₁, m₂, hm₂, by
              rw [heq m₁ (by omega), heq m₂ (by omega)]; exact hB⟩)
        · by_cases h2 : m ≤ k₁ + 1 + k₂
          · have heq2 : ∀ r, r ≤ k₂ → f' (k₁ + 1 + r) = f₂ r := fun r hr => by
              have ha : ¬ k₁ + 1 + r ≤ k₁ := by omega
              have hb : k₁ + 1 + r ≤ k₁ + 1 + k₂ := by omega
              simp only [ha, ↓reduceIte, hb, add_tsub_cancel_left, f']
            have hm' : m = k₁ + 1 + (m - (k₁ + 1)) := by omega
            rw [hm', heq2 (m - (k₁ + 1)) (by omega)]
            rcases hf₂Step (m - (k₁ + 1)) (by omega) with
              h0 | ⟨m₁, hm₁, hA⟩ | ⟨m₁, hm₁, m₂, hm₂, hB⟩
            · exact Or.inl h0
            · refine Or.inr (Or.inl ⟨k₁ + 1 + m₁, by omega, ?_⟩)
              rw [heq2 m₁ (by omega)]; exact hA
            · refine Or.inr (Or.inr ⟨k₁ + 1 + m₁, by omega, k₁ + 1 + m₂, by omega, ?_⟩)
              rw [heq2 m₁ (by omega), heq2 m₂ (by omega)]; exact hB
          · have hmk : m = k := by omega
            subst hmk
            refine Or.inr (Or.inr ⟨k₁, by omega, k₁ + 1 + k₂, by omega, ?_⟩)
            have ha : ¬ k ≤ k₁ := by omega
            have hb : ¬ k ≤ k₁ + 1 + k₂ := by omega
            have hc : ¬ k₁ + 1 + k₂ ≤ k₁ := by omega
            simp only [ha, ↓reduceIte, hb, Std.le_refl, hc, add_tsub_cancel_left, f']
  obtain ⟨k, f, hfk, hfT, hfStep⟩ := hBuild φ
  -- Materialize `g = { ⟨zfNat m, f m⟩ | m ≤ k }` inside `T` by finite induction on `k`.
  let mkG : ℕ → ZFSet.{u} := fun n =>
    Nat.rec ({ZFSet.pair (zfNat 0) (f 0)} : ZFSet.{u})
      (fun m acc => insert (ZFSet.pair (zfNat (m + 1)) (f (m + 1))) acc) n
  have hmkG_mem : ∀ n ≤ k, mkG n ∈ T := by
    intro n; induction n with
    | zero => intro hn; exact singleton_mem_of_closed hUp (hPair (hNat 0) (hfT 0 hn))
    | succ m ih =>
      intro hn
      exact hIns (hPair (hNat (m + 1)) (hfT (m + 1) hn)) (ih (by omega))
  have hmem_mkG : ∀ n p, p ∈ mkG n ↔ ∃ m ≤ n, p = ZFSet.pair (zfNat m) (f m) := by
    intro n; induction n with
    | zero =>
      intro p
      change p ∈ ({ZFSet.pair (zfNat 0) (f 0)} : ZFSet.{u}) ↔ _
      simp only [ZFSet.mem_singleton, Nat.le_zero, exists_eq_left]
    | succ n ih =>
      intro p; simp only [mkG, ZFSet.mem_insert_iff, ih]
      constructor
      · rintro (rfl | ⟨m, hm, rfl⟩)
        · exact ⟨n + 1, le_rfl, rfl⟩
        · exact ⟨m, Nat.le_succ_of_le hm, rfl⟩
      · rintro ⟨m, hm, rfl⟩
        rcases Nat.lt_or_eq_of_le hm with hlt | rfl
        · exact Or.inr ⟨m, Nat.lt_succ_iff.mp hlt, rfl⟩
        · exact Or.inl rfl
  refine ⟨mkG k, hmkG_mem k le_rfl, zfNat k, zfNat_mem_omega k, ⟨?_, ?_⟩, ?_, ?_⟩
  · intro p hp
    obtain ⟨m, hm, rfl⟩ := (hmem_mkG k p).mp hp
    refine ZFSet.pair_mem_prod.mpr ⟨?_, mem_ran.mpr ⟨zfNat m, (hmem_mkG k _).mpr ⟨m, hm, rfl⟩⟩⟩
    exact (zfNat_mem_iff (m := m) (n := k + 1)).mpr (by omega)
  · intro x hx
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hx
      (zfNat_mem_omega (k + 1)))
    have hm : m ≤ k := Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hx)
    refine ⟨f m, (hmem_mkG k _).mpr ⟨m, hm, rfl⟩, fun y hy => ?_⟩
    obtain ⟨m', _, hp⟩ := (hmem_mkG k _).mp hy
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    rw [← zfNat_injective h1] at h2; exact h2
  · exact (hmem_mkG k _).mpr ⟨k, le_rfl, by rw [hfk]⟩
  · intro m hm y _ hmy
    obtain ⟨m', hm', hp⟩ := (hmem_mkG k _).mp hmy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases hfStep m' hm' with ⟨i, j, h⟩ | ⟨m₁, hm₁, h⟩ | ⟨m₁, hm₁, m₂, hm₂, h⟩
    · exact Or.inl ⟨zfNat i, zfNat_mem_omega i, zfNat j, zfNat_mem_omega j, h⟩
    · refine Or.inr (Or.inl ⟨zfNat m₁, zfNat_mem_iff.mpr hm₁, f m₁,
        mem_ran.mpr ⟨zfNat m₁, (hmem_mkG k _).mpr ⟨m₁, by omega, rfl⟩⟩,
        (hmem_mkG k _).mpr ⟨m₁, by omega, rfl⟩, h⟩)
    · refine Or.inr (Or.inr ⟨zfNat m₁, zfNat_mem_iff.mpr hm₁,
        zfNat m₂, zfNat_mem_iff.mpr hm₂,
        f m₁, mem_ran.mpr ⟨zfNat m₁, (hmem_mkG k _).mpr ⟨m₁, by omega, rfl⟩⟩,
        f m₂, mem_ran.mpr ⟨zfNat m₂, (hmem_mkG k _).mpr ⟨m₂, by omega, rfl⟩⟩,
        (hmem_mkG k _).mpr ⟨m₁, by omega, rfl⟩,
        (hmem_mkG k _).mpr ⟨m₂, by omega, rfl⟩, h⟩)

/-- Every `x` with a formation sequence `IsFormationSeq ω g x` is `codeFormula φ` for some `φ`. -/
theorem mem_codedFormulas_of_isFormationSeq {g x : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) : x ∈ codedFormulas.{u} := by
  obtain ⟨k, hkw, hgF, hkx, hStep⟩ := hg
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
  have hAll : ∀ m ≤ n, ∀ y, ZFSet.pair (zfNat.{u} m) y ∈ g → y ∈ codedFormulas.{u} := by
    intro m
    refine Nat.strong_induction_on m fun m ih hm y hmy => ?_
    have hmDom : zfNat.{u} m ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
      (zfNat_mem_iff (m := m) (n := n + 1)).mpr (by omega)
    have hyRan : y ∈ ran g := mem_ran.mpr ⟨zfNat m, hmy⟩
    rcases hStep (zfNat m) hmDom y hyRan hmy with
      ⟨i, hiw, j, hjw, h | h⟩ | ⟨m₁, hm₁, y₁, _, hm₁y₁, h | h⟩ |
      ⟨m₁, hm₁, m₂, hm₂, y₁, _, y₂, _, hm₁y₁, hm₂y₂, h⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw
      obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_codedFormulas (.mem i' j')
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw
      obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_codedFormulas (.eq i' j')
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      have hm₁lt : m₁' < m := zfNat_mem_iff.mp hm₁
      obtain ⟨φ₁, hφ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      exact h ▸ hφ₁ ▸ codeFormula_mem_codedFormulas (.not φ₁)
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      have hm₁lt : m₁' < m := zfNat_mem_iff.mp hm₁
      obtain ⟨φ₁, hφ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      exact h ▸ hφ₁ ▸ codeFormula_mem_codedFormulas (.ex φ₁)
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      obtain ⟨m₂', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₂ (zfNat_mem_omega m))
      have hm₁lt : m₁' < m := zfNat_mem_iff.mp hm₁
      have hm₂lt : m₂' < m := zfNat_mem_iff.mp hm₂
      obtain ⟨φ₁, hφ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      obtain ⟨φ₂, hφ₂⟩ := mem_codedFormulas.mp (ih m₂' hm₂lt (by omega) y₂ hm₂y₂)
      exact h ▸ hφ₁ ▸ hφ₂ ▸ codeFormula_mem_codedFormulas (.and φ₁ φ₂)
  exact hAll n le_rfl x hkx

/-- Characterization of `C = codedFormulas` relative to a transitive class `T` and `w = ω`. -/
def IsCodedFormulas (T : Set ZFSet.{u}) (w C : ZFSet.{u}) : Prop :=
  (∀ i ∈ w, ∀ j ∈ w,
    ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∈ C ∧
    ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∈ C) ∧
  (∀ φ ∈ C, ZFSet.pair (zfNat 2) φ ∈ C ∧ ZFSet.pair (zfNat 4) φ ∈ C) ∧
  (∀ φ ∈ C, ∀ ψ ∈ C, ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ) ∈ C) ∧
  (∀ x ∈ C, ∃ g ∈ T, IsFormationSeq w g x)

theorem isCodedFormulas_iff {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    (hW : ZFSet.omega.{u} ∈ T)
    (hUp : ∀ x ∈ T, ∀ y ∈ T, ({x, y} : ZFSet.{u}) ∈ T)
    (hUn : ∀ x ∈ T, ZFSet.sUnion x ∈ T)
    {C : ZFSet.{u}} :
    IsCodedFormulas T ZFSet.omega C ↔ C = codedFormulas.{u} := by
  constructor
  · rintro ⟨hAt, hUn1, hBin, hForm⟩
    ext x
    constructor
    · intro hx
      obtain ⟨g, _, hg⟩ := hForm x hx
      exact mem_codedFormulas_of_isFormationSeq hg
    · intro hx
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hx
      clear hx
      induction φ with
      | mem i j => exact (hAt _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).1
      | eq i j => exact (hAt _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).2
      | not φ ih => exact (hUn1 _ ih).1
      | and φ ψ ih₁ ih₂ => exact hBin _ ih₁ _ ih₂
      | ex φ ih => exact (hUn1 _ ih).2
  · rintro rfl
    refine ⟨fun i hi j hj => ?_, fun φ hφ => ?_, fun φ hφ ψ hψ => ?_, fun x hx => ?_⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
      exact ⟨codeFormula_mem_codedFormulas (.mem i' j'), codeFormula_mem_codedFormulas (.eq i' j')⟩
    · obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hφ
      exact ⟨codeFormula_mem_codedFormulas (.not φ'), codeFormula_mem_codedFormulas (.ex φ')⟩
    · obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hφ
      obtain ⟨ψ', rfl⟩ := mem_codedFormulas.mp hψ
      exact codeFormula_mem_codedFormulas (.and φ' ψ')
    · obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hx
      exact exists_formationSeq_in hT hW hUp hUn φ'

/-- `Δ₀` characterization of `D = formDepth` given `w = ω` and `C = codedFormulas`. -/
def IsFormDepth (w C D : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc C w D ∧
  (∀ i ∈ w, ∀ j ∈ w,
    ZFSet.pair (ZFSet.pair (zfNat 0) (ZFSet.pair i j)) (zfNat 0) ∈ D ∧
    ZFSet.pair (ZFSet.pair (zfNat 1) (ZFSet.pair i j)) (zfNat 0) ∈ D) ∧
  (∀ φ ∈ C, ∀ d ∈ w, ZFSet.pair φ d ∈ D →
    ZFSet.pair (ZFSet.pair (zfNat 2) φ) (insert d d) ∈ D ∧
    ZFSet.pair (ZFSet.pair (zfNat 4) φ) (insert d d) ∈ D) ∧
  (∀ φ ∈ C, ∀ ψ ∈ C, ∀ d₁ ∈ w, ∀ d₂ ∈ w,
    ZFSet.pair φ d₁ ∈ D → ZFSet.pair ψ d₂ ∈ D →
    ZFSet.pair (ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ)) (insert (d₁ ∪ d₂) (d₁ ∪ d₂)) ∈ D)

theorem isFormDepth_iff {D : ZFSet.{u}} :
    IsFormDepth ZFSet.omega codedFormulas D ↔ D = formDepth.{u} := by
  have hNatMax : ∀ m n : ℕ, zfNat.{u} m ∪ zfNat.{u} n = zfNat.{u} (max m n) := by
    intro m n
    rcases le_total m n with h | h
    · rw [max_eq_right h]; ext z; rw [ZFSet.mem_union]; constructor
      · rintro (hz | hz)
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hz
            (zfNat_mem_omega m))
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) h)
        · exact hz
      · exact Or.inr
    · rw [max_eq_left h]; ext z; rw [ZFSet.mem_union]; constructor
      · rintro (hz | hz)
        · exact hz
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hz
            (zfNat_mem_omega n))
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) h)
      · exact Or.inl
  constructor
  · rintro ⟨hDF, hAt, hUn, hBin⟩
    have hVal : ∀ φ : ZFFormula,
        ZFSet.pair (codeFormula.{u} φ) (zfNat.{u} (formDepthNat φ)) ∈ D := by
      intro φ; induction φ with
      | mem i j => exact (hAt _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).1
      | eq i j => exact (hAt _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).2
      | not φ ih =>
        exact (hUn _ (codeFormula_mem_codedFormulas φ) _ (zfNat_mem_omega _) ih).1
      | ex φ ih =>
        exact (hUn _ (codeFormula_mem_codedFormulas φ) _ (zfNat_mem_omega _) ih).2
      | and φ ψ ih₁ ih₂ =>
        have h := hBin _ (codeFormula_mem_codedFormulas φ) _ (codeFormula_mem_codedFormulas ψ)
          _ (zfNat_mem_omega _) _ (zfNat_mem_omega _) ih₁ ih₂
        rw [hNatMax] at h
        exact h
    ext p
    rw [mem_formDepth]
    constructor
    · intro hp
      obtain ⟨x, hxC, d, _, rfl⟩ := ZFSet.mem_prod.mp (hDF.1 hp)
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hxC
      have hd : d = zfNat (formDepthNat φ) :=
        (isFunction_of_isFunc hDF).2 _ _ _ hp (hVal φ)
      exact ⟨φ, hd ▸ rfl⟩
    · rintro ⟨φ, rfl⟩; exact hVal φ
  · rintro rfl
    refine ⟨⟨fun p hp => ?_, fun x hx => ?_⟩, fun i hi j hj => ?_, fun φ hφ d hd hpd => ?_,
      fun φ hφ ψ hψ d₁ hd₁ d₂ hd₂ h1 h2 => ?_⟩
    · obtain ⟨φ, rfl⟩ := mem_formDepth.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨codeFormula_mem_codedFormulas φ, zfNat_mem_omega _⟩
    · obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hx
      exact ⟨zfNat (formDepthNat φ), pair_mem_formDepth.mpr rfl,
        fun y hy => pair_mem_formDepth.mp hy⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
      exact ⟨(@pair_mem_formDepth (.mem i' j') (zfNat 0)).mpr rfl,
        (@pair_mem_formDepth (.eq i' j') (zfNat 0)).mpr rfl⟩
    · obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hφ
      have hdeq : d = zfNat (formDepthNat φ') := pair_mem_formDepth.mp hpd
      subst hdeq
      exact ⟨(@pair_mem_formDepth (.not φ') (zfNat (formDepthNat φ' + 1))).mpr rfl,
        (@pair_mem_formDepth (.ex φ') (zfNat (formDepthNat φ' + 1))).mpr rfl⟩
    · obtain ⟨φ', rfl⟩ := mem_codedFormulas.mp hφ; obtain ⟨ψ', rfl⟩ := mem_codedFormulas.mp hψ
      have h1' := pair_mem_formDepth.mp h1; have h2' := pair_mem_formDepth.mp h2
      subst h1'; subst h2'
      rw [hNatMax]
      exact (@pair_mem_formDepth (.and φ' ψ')
        (zfNat (max (formDepthNat φ') (formDepthNat ψ') + 1))).mpr rfl

/-- `Δ₀` characterization of `O = formOrder` given `w = ω`, `C = codedFormulas`, `D = formDepth`. -/
def IsFormOrder (w C D O : ZFSet.{u}) : Prop :=
  (∀ p ∈ O, ∃ φ ∈ C, ∃ ψ ∈ C, p = ZFSet.pair φ ψ) ∧
  ∀ φ ∈ C, ∀ ψ ∈ C, ∀ d₁ ∈ w, ∀ d₂ ∈ w,
    ZFSet.pair φ d₁ ∈ D → ZFSet.pair ψ d₂ ∈ D →
    (ZFSet.pair φ ψ ∈ O ↔
      d₁ ∈ d₂ ∨ (d₁ = d₂ ∧
        ((∃ t₁ ∈ zfNat 5, ∃ a₁, φ = ZFSet.pair t₁ a₁ ∧
          ∃ t₂ ∈ zfNat 5, ∃ a₂, ψ = ZFSet.pair t₂ a₂ ∧ t₁ ∈ t₂) ∨
         (∃ i₁ ∈ w, ∃ j₁ ∈ w, ∃ i₂ ∈ w, ∃ j₂ ∈ w,
           ((φ = ZFSet.pair (zfNat 0) (ZFSet.pair i₁ j₁) ∧
             ψ = ZFSet.pair (zfNat 0) (ZFSet.pair i₂ j₂)) ∨
            (φ = ZFSet.pair (zfNat 1) (ZFSet.pair i₁ j₁) ∧
             ψ = ZFSet.pair (zfNat 1) (ZFSet.pair i₂ j₂))) ∧
           (i₁ ∈ i₂ ∨ (i₁ = i₂ ∧ j₁ ∈ j₂))) ∨
         (∃ φ' ∈ C, ∃ ψ' ∈ C,
           ((φ = ZFSet.pair (zfNat 2) φ' ∧ ψ = ZFSet.pair (zfNat 2) ψ') ∨
            (φ = ZFSet.pair (zfNat 4) φ' ∧ ψ = ZFSet.pair (zfNat 4) ψ')) ∧
           ZFSet.pair φ' ψ' ∈ O) ∨
         (∃ φ₁ ∈ C, ∃ φ₂ ∈ C, ∃ ψ₁ ∈ C, ∃ ψ₂ ∈ C,
           φ = ZFSet.pair (zfNat 3) (ZFSet.pair φ₁ φ₂) ∧
           ψ = ZFSet.pair (zfNat 3) (ZFSet.pair ψ₁ ψ₂) ∧
           (ZFSet.pair φ₁ ψ₁ ∈ O ∨ (φ₁ = ψ₁ ∧ ZFSet.pair φ₂ ψ₂ ∈ O))))))

theorem isFormOrder_iff {O : ZFSet.{u}} :
    IsFormOrder ZFSet.omega codedFormulas formDepth O ↔ O = formOrder.{u} := by
  have hPairTag : ∀ φ : ZFFormula, ∃ a, codeFormula.{u} φ = ZFSet.pair (zfNat (formTag φ)) a := by
    intro φ; cases φ <;> exact ⟨_, rfl⟩
  have hTagLt5 : ∀ φ : ZFFormula, zfNat.{u} (formTag φ) ∈ zfNat.{u} 5 := fun φ =>
    (zfNat_mem_iff (n := 5)).mpr (by cases φ <;> simp [formTag])
  have hClause : ∀ (R : ZFSet.{u}) (φ ψ : ZFFormula),
      (∀ φ' ψ', formDepthNat φ' < formDepthNat φ →
        (ZFSet.pair (codeFormula.{u} φ') (codeFormula.{u} ψ') ∈ R ↔ formLt φ' ψ')) →
      ((formDepthNat φ < formDepthNat ψ ∨
        (formDepthNat φ = formDepthNat ψ ∧
          ((∃ t₁ ∈ zfNat.{u} 5, ∃ a₁, codeFormula.{u} φ = ZFSet.pair t₁ a₁ ∧
            ∃ t₂ ∈ zfNat.{u} 5, ∃ a₂, codeFormula.{u} ψ = ZFSet.pair t₂ a₂ ∧ t₁ ∈ t₂) ∨
           (∃ i₁ ∈ ZFSet.omega.{u}, ∃ j₁ ∈ ZFSet.omega.{u},
             ∃ i₂ ∈ ZFSet.omega.{u}, ∃ j₂ ∈ ZFSet.omega.{u},
             ((codeFormula.{u} φ = ZFSet.pair (zfNat 0) (ZFSet.pair i₁ j₁) ∧
               codeFormula.{u} ψ = ZFSet.pair (zfNat 0) (ZFSet.pair i₂ j₂)) ∨
              (codeFormula.{u} φ = ZFSet.pair (zfNat 1) (ZFSet.pair i₁ j₁) ∧
               codeFormula.{u} ψ = ZFSet.pair (zfNat 1) (ZFSet.pair i₂ j₂))) ∧
             (i₁ ∈ i₂ ∨ (i₁ = i₂ ∧ j₁ ∈ j₂))) ∨
           (∃ φ' ∈ codedFormulas.{u}, ∃ ψ' ∈ codedFormulas.{u},
             ((codeFormula.{u} φ = ZFSet.pair (zfNat 2) φ' ∧
               codeFormula.{u} ψ = ZFSet.pair (zfNat 2) ψ') ∨
              (codeFormula.{u} φ = ZFSet.pair (zfNat 4) φ' ∧
               codeFormula.{u} ψ = ZFSet.pair (zfNat 4) ψ')) ∧
             ZFSet.pair φ' ψ' ∈ R) ∨
           (∃ φ₁ ∈ codedFormulas.{u}, ∃ φ₂ ∈ codedFormulas.{u},
             ∃ ψ₁ ∈ codedFormulas.{u}, ∃ ψ₂ ∈ codedFormulas.{u},
             codeFormula.{u} φ = ZFSet.pair (zfNat 3) (ZFSet.pair φ₁ φ₂) ∧
             codeFormula.{u} ψ = ZFSet.pair (zfNat 3) (ZFSet.pair ψ₁ ψ₂) ∧
             (ZFSet.pair φ₁ ψ₁ ∈ R ∨ (φ₁ = ψ₁ ∧ ZFSet.pair φ₂ ψ₂ ∈ R)))))) ↔ formLt φ ψ) := by
    intro R φ ψ hIH
    unfold formLt
    apply or_congr_right; apply and_congr_right; intro _
    have hTagIff : (∃ t₁ ∈ zfNat.{u} 5, ∃ a₁, codeFormula.{u} φ = ZFSet.pair t₁ a₁ ∧
        ∃ t₂ ∈ zfNat.{u} 5, ∃ a₂, codeFormula.{u} ψ = ZFSet.pair t₂ a₂ ∧ t₁ ∈ t₂) ↔
        formTag φ < formTag ψ := by
      obtain ⟨a₁, ha₁⟩ := hPairTag φ; obtain ⟨a₂, ha₂⟩ := hPairTag ψ
      constructor
      · rintro ⟨t₁, _, _, h1, t₂, _, _, h2, hlt⟩
        rw [ha₁] at h1; rw [ha₂] at h2
        have ht1 := (ZFSet.pair_inj.mp h1).1; have ht2 := (ZFSet.pair_inj.mp h2).1
        rw [← ht1, ← ht2] at hlt
        exact zfNat_mem_iff.mp hlt
      · intro hlt
        exact ⟨zfNat (formTag φ), hTagLt5 φ, a₁, ha₁, zfNat (formTag ψ), hTagLt5 ψ, a₂, ha₂,
          zfNat_mem_iff.mpr hlt⟩
    rw [hTagIff]
    cases φ <;> cases ψ
    all_goals
      try (
        constructor
        · rintro (h | ⟨_, _, _, _, _, _, _, _, (⟨h1, h2⟩ | ⟨h1, h2⟩), _⟩ |
            ⟨_, _, _, _, (⟨h1, h2⟩ | ⟨h1, h2⟩), _⟩ | ⟨_, _, _, _, _, _, _, _, h1, h2, _⟩)
          · exact h
          · exfalso; first | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1
                           | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h2).1
          · exfalso; first | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1
                           | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h2).1
          · exfalso; first | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1
                           | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h2).1
          · exfalso; first | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1
                           | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h2).1
          · exfalso; first | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1
                           | exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h2).1
        · exact Or.inl)
    · -- mem / mem
      simp only [formTag, lt_self_iff_false, false_or, formSubLt]
      constructor
      · rintro (⟨i₁, _, j₁, _, i₂, _, j₂, _, (⟨h1, h2⟩ | ⟨h1, _⟩), hord⟩ |
            ⟨_, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ | ⟨_, _, _, _, _, _, _, _, h1, _, _⟩)
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h2).2
          rcases hord with hlt | ⟨heq, hlt⟩
          · exact Or.inl (zfNat_mem_iff.mp hlt)
          · exact Or.inr ⟨zfNat_injective heq, zfNat_mem_iff.mp hlt⟩
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
      · intro hord
        refine Or.inl ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, _, zfNat_mem_omega _,
          _, zfNat_mem_omega _, Or.inl ⟨rfl, rfl⟩, ?_⟩
        rcases hord with hlt | ⟨rfl, hlt⟩
        · exact Or.inl (zfNat_mem_iff.mpr hlt)
        · exact Or.inr ⟨rfl, zfNat_mem_iff.mpr hlt⟩
    · -- eq / eq
      simp only [formTag, lt_self_iff_false, false_or, formSubLt]
      constructor
      · rintro (⟨i₁, _, j₁, _, i₂, _, j₂, _, (⟨h1, _⟩ | ⟨h1, h2⟩), hord⟩ |
            ⟨_, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ | ⟨_, _, _, _, _, _, _, _, h1, _, _⟩)
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h2).2
          rcases hord with hlt | ⟨heq, hlt⟩
          · exact Or.inl (zfNat_mem_iff.mp hlt)
          · exact Or.inr ⟨zfNat_injective heq, zfNat_mem_iff.mp hlt⟩
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
      · intro hord
        refine Or.inl ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, _, zfNat_mem_omega _,
          _, zfNat_mem_omega _, Or.inr ⟨rfl, rfl⟩, ?_⟩
        rcases hord with hlt | ⟨rfl, hlt⟩
        · exact Or.inl (zfNat_mem_iff.mpr hlt)
        · exact Or.inr ⟨rfl, zfNat_mem_iff.mpr hlt⟩
    · -- not / not
      simp only [formTag, lt_self_iff_false, false_or, formSubLt]
      constructor
      · rintro (⟨_, _, _, _, _, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ |
            ⟨φ', _, ψ', _, (⟨h1, h2⟩ | ⟨h1, _⟩), hmem⟩ | ⟨_, _, _, _, _, _, _, _, h1, _, _⟩)
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · have h1' := (ZFSet.pair_inj.mp h1).2; have h2' := (ZFSet.pair_inj.mp h2).2
          rw [← h1', ← h2'] at hmem
          exact (hIH _ _ (by simp [formDepthNat])).mp hmem
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
      · intro hlt
        exact Or.inr (Or.inl ⟨_, codeFormula_mem_codedFormulas _,
          _, codeFormula_mem_codedFormulas _, Or.inl ⟨rfl, rfl⟩,
          (hIH _ _ (by simp only [formDepthNat, lt_add_iff_pos_right, Order.lt_one_iff])).mpr hlt⟩)
    · -- and / and
      simp only [formTag, lt_self_iff_false, false_or, formSubLt]
      constructor
      · rintro (⟨_, _, _, _, _, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ |
            ⟨_, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ |
            ⟨φ₁, _, φ₂, _, ψ₁, _, ψ₂, _, h1, h2, hord⟩)
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · obtain ⟨h1a, h1b⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).2
          obtain ⟨h2a, h2b⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h2).2
          rw [← h1a, ← h1b, ← h2a, ← h2b] at hord
          rcases hord with hL | ⟨heq, hR⟩
          · exact Or.inl ((hIH _ _ (by dsimp only [formDepthNat]; omega)).mp hL)
          · exact Or.inr ⟨codeFormula_injective heq,
              (hIH _ _ (by dsimp only [formDepthNat]; omega)).mp hR⟩
      · intro hord
        refine Or.inr (Or.inr ⟨_, codeFormula_mem_codedFormulas _,
          _, codeFormula_mem_codedFormulas _, _, codeFormula_mem_codedFormulas _,
          _, codeFormula_mem_codedFormulas _, rfl, rfl, ?_⟩)
        rcases hord with hL | ⟨rfl, hR⟩
        · exact Or.inl ((hIH _ _ (by dsimp only [formDepthNat]; omega)).mpr hL)
        · exact Or.inr ⟨rfl, (hIH _ _ (by dsimp only [formDepthNat]; omega)).mpr hR⟩
    · -- ex / ex
      simp only [formTag, lt_self_iff_false, false_or, formSubLt]
      constructor
      · rintro (⟨_, _, _, _, _, _, _, _, (⟨h1, _⟩ | ⟨h1, _⟩), _⟩ |
            ⟨φ', _, ψ', _, (⟨h1, _⟩ | ⟨h1, h2⟩), hmem⟩ | ⟨_, _, _, _, _, _, _, _, h1, _, _⟩)
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
        · have h1' := (ZFSet.pair_inj.mp h1).2; have h2' := (ZFSet.pair_inj.mp h2).2
          rw [← h1', ← h2'] at hmem
          exact (hIH _ _ (by simp [formDepthNat])).mp hmem
        · exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1).elim
      · intro hlt
        exact Or.inr (Or.inl ⟨_, codeFormula_mem_codedFormulas _,
          _, codeFormula_mem_codedFormulas _, Or.inr ⟨rfl, rfl⟩,
          (hIH _ _ (by simp only [formDepthNat, lt_add_iff_pos_right, Order.lt_one_iff])).mpr hlt⟩)
  constructor
  · rintro ⟨hSub, hRel⟩
    have hPair : ∀ d, ∀ φ ψ : ZFFormula, formDepthNat φ = d →
        (ZFSet.pair (codeFormula.{u} φ) (codeFormula.{u} ψ) ∈ O ↔ formLt φ ψ) := by
      intro d
      refine Nat.strong_induction_on d fun d ih φ ψ hφd => ?_
      have h := hRel _ (codeFormula_mem_codedFormulas φ) _ (codeFormula_mem_codedFormulas ψ)
        _ (zfNat_mem_omega _) _ (zfNat_mem_omega _)
        (pair_mem_formDepth.mpr rfl) (pair_mem_formDepth.mpr rfl)
      rw [h, zfNat_mem_iff, zfNat_injective.eq_iff]
      exact hClause O φ ψ fun φ' ψ' hlt => ih _ (hφd ▸ hlt) φ' ψ' rfl
    ext p
    constructor
    · intro hp
      obtain ⟨x, hxC, y, hyC, rfl⟩ := hSub p hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hxC
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hyC
      exact pair_mem_formOrder.mpr ((hPair _ φ ψ rfl).mp hp)
    · intro hp
      obtain ⟨x, hxC, y, hyC, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hxC
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hyC
      exact (hPair _ φ ψ rfl).mpr (pair_mem_formOrder.mp hp)
  · rintro rfl
    refine ⟨fun p hp => ?_, fun x hx y hy d₁ _ d₂ _ h1 h2 => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      exact ⟨x, hx, y, hy, rfl⟩
    · obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hx
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hy
      have h1' := pair_mem_formDepth.mp h1; have h2' := pair_mem_formDepth.mp h2
      subst h1'; subst h2'
      rw [pair_mem_formOrder, zfNat_mem_iff, zfNat_injective.eq_iff]
      exact (hClause formOrder φ ψ fun _ _ _ => pair_mem_formOrder).symm

end TopologyByExample.Forcing
