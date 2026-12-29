/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Calculus
public import TopologyByExample.Forcing.Iteration.Iterand.Over

/-!
# Arithmetic in an iteration

A definable operation on numbered types has a table in the ground model.
Its graph in any extension is read off that same table. This allows the
ordinary calculus of definable arithmetic to supply uniform formulas for
the iterands without repeating the construction of the coding functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Over

open TransitiveModel FilterMiller

variable {α β γ : Type} [Coded α] [Coded β] [Coded γ]
  {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A term with values in a numbered type, uniformly in extensions. -/
@[expose]
def Number (M : Set ZFSet.{u}) (t : (ℕ → ZFSet.{u}) → α) : Prop :=
  Over M fun _ ρ ↦ ρ 0 = en (t (fun n ↦ ρ (n + 1)))

theorem mem_omega (i : ℕ) : Over M fun _ ρ ↦ ρ i ∈ ZFSet.omega :=
  (bounded (.mem (i + 1) 0)).spec omega_mem

namespace Number

variable {t : (ℕ → ZFSet.{u}) → α} {s : (ℕ → ZFSet.{u}) → β}

theorem var (i : ℕ) : Number M fun ρ ↦ de α (ρ i) := by
  refine (((mem_omega (i + 1)).and (bounded (.eq 0 (i + 1)))).or
    ((mem_omega (i + 1)).not.and (bounded (.isEmpty 0)))).of_iff fun _ _ _ ρ _ ↦ ?_
  by_cases h : ρ (i + 1) ∈ ZFSet.omega
  · simp [h, en_de h]
  · simp [h, en, de, nt_of_notMem h, zfNat]

omit [TransitiveModel M] in
theorem shift (ht : Number M t) : Number M fun ρ ↦ t (fun i ↦ ρ (i + 1)) :=
  Over.reindex ht (fun | 0 => 0 | i + 1 => i + 2)

private theorem table {R : ZFSet.{u} → α → β → Prop}
    (h : Definable3 M fun x a b ↦ R x (de α a) (de β b)) (ht : Number M t) (hs : Number M s) :
    Over M fun _ ρ ↦ ρ 0 ∈ ZFSet.omega ∧
      R (ρ 0) (t (fun i ↦ ρ (i + 1))) (s (fun i ↦ ρ (i + 1))) := by
  let d (x z : ZFSet.{u}) := ∃ a ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega,
    z = ZFSet.pair a b ∧ R x (de α a) (de β b)
  have hd : Definable2 M d := by
    unfold d
    zfdef [h]
  let T := ZFSet.pairSep d ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hT : T ∈ M := pairSep_mem hd omega_mem (prod_mem omega_mem omega_mem)
  have he (x : ZFSet.{u}) (a : α) (b : β) :
      ZFSet.pair x (ZFSet.pair (en a) (en b)) ∈ T ↔ x ∈ ZFSet.omega ∧ R x a b := by
    simp [T, d, ZFSet.pair_inj, en_mem_omega]
  have hp : Over M fun _ ρ ↦ ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)) ∈ T := by
    refine ((bounded (.isPair 3 2 0)).and (bounded (.pair_mem 4 0 1))).ex.spec hT
      |>.of_iff fun V _ _ ρ hρ ↦ ?_
    exact ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm, fun hm ↦
      ⟨_, pair_mem (hρ 1) (hρ 0), rfl, hm⟩⟩
  refine (Over.and ht.shift (Over.and hs.shift.shift hp).ex).ex.of_iff
    fun V _ _ ρ _ ↦ ?_
  constructor
  · rintro ⟨a, _, ha, b, _, hb, h⟩
    change ZFSet.pair (ρ 0) (ZFSet.pair a b) ∈ T at h
    rw [show a = en (t (fun i ↦ ρ (i + 1))) from ha,
      show b = en (s (fun i ↦ ρ (i + 1))) from hb] at h
    exact (he ..).mp h
  · exact fun h ↦ ⟨_, trans omega_mem (en_mem_omega _), rfl, _,
      trans omega_mem (en_mem_omega _), rfl, (he ..).mpr h⟩

theorem rel {R : α → β → Prop} (h : Definable2 M fun a b ↦ R (de α a) (de β b))
    (ht : Number M t) (hs : Number M s) : Over M fun _ ρ ↦ R (t ρ) (s ρ) := by
  have hd : Definable3 M fun _ a b ↦ R (de α a) (de β b) := DefinablePred.reindex h (· + 1)
  exact ((table (R := fun _ ↦ R) hd ht hs).spec (empty_mem _)).of_iff
    fun _ _ _ _ _ ↦ and_iff_right (zfNat_mem_omega 0)

theorem app {f : α → β → γ} (h : Term M fun ρ ↦ f (de α (ρ 0)) (de β (ρ 1)))
    (ht : Number M t) (hs : Number M s) : Number M fun ρ ↦ f (t ρ) (s ρ) :=
  (table (R := fun x a b ↦ de γ x = f a b) h ht hs).of_iff fun _ _ _ _ _ ↦
    ⟨fun ⟨hm, he⟩ ↦ (en_de hm).symm.trans (congrArg en he),
      fun he ↦ ⟨he.symm ▸ en_mem_omega _, by rw [he, de_en]⟩⟩

theorem mem (ht : Number M t) (i : ℕ) : Over M fun _ ρ ↦ en (t ρ) ∈ ρ i :=
  (Over.and ht (bounded (.mem 0 (i + 1)))).ex.of_iff fun _ _ _ _ _ ↦
    ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, trans omega_mem (en_mem_omega _), rfl, h⟩⟩

theorem pair_mem (ht : Number M t) (i j : ℕ) :
    Over M fun _ ρ ↦ ZFSet.pair (ρ i) (en (t ρ)) ∈ ρ j :=
  (Over.and ht (bounded (.pair_mem (i + 1) 0 (j + 1)))).ex.of_iff fun _ _ _ _ _ ↦
    ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, trans omega_mem (en_mem_omega _), rfl, h⟩⟩

theorem prodMk (ht : Number M t) (hs : Number M s) : Number M fun ρ ↦ (t ρ, s ρ) :=
  app (f := Prod.mk) (.prodMk (.ofDef (.var 0)) (.ofDef (.var 1))) ht hs

variable {a b : (ℕ → ZFSet.{u}) → ℕ} {f g : (ℕ → ZFSet.{u}) → Finset ℕ}

theorem le (ha : Number M a) (hb : Number M b) : Over M fun _ ρ ↦ a ρ ≤ b ρ :=
  rel (R := (· ≤ ·)) (Term.le (.ofDef (.var 0)) (.ofDef (.var 1))) ha hb

theorem finMem (ha : Number M a) (hf : Number M f) : Over M fun _ ρ ↦ a ρ ∈ f ρ :=
  rel (R := (· ∈ ·)) (Term.finMem (.ofDef (.var 0)) (.ofDef (.var 1))) ha hf

theorem finNonempty (hf : Number M f) : Over M fun _ ρ ↦ (f ρ).Nonempty :=
  rel (R := fun x _ : Finset ℕ ↦ x.Nonempty) (Term.finNonempty (.ofDef (.var 0))) hf hf

theorem union (hf : Number M f) (hg : Number M g) : Number M fun ρ ↦ f ρ ∪ g ρ :=
  app (f := (· ∪ ·)) (.union (.ofDef (.var 0)) (.ofDef (.var 1))) hf hg

theorem ext (hf : Number M f) (hg : Number M g) : Over M fun _ ρ ↦ Ext (f ρ) (g ρ) :=
  rel (R := Ext) (Term.ext (.ofDef (.var 0)) (.ofDef (.var 1))) hf hg

theorem below (hf : Number M f) (hg : Number M g) : Over M fun _ ρ ↦ Below (f ρ) (g ρ) :=
  rel (R := Below) (Term.below (.ofDef (.var 0)) (.ofDef (.var 1))) hf hg

end Number

section Quantification

variable {P : Set ZFSet.{u} → α → (ℕ → ZFSet.{u}) → Prop}
  {Q : Set ZFSet.{u} → Set α → (ℕ → ZFSet.{u}) → Prop}

omit [TransitiveModel M] in
theorem ex_num (h : Over M fun V ρ ↦ P V (de α (ρ 0)) (fun n ↦ ρ (n + 1))) :
    Over M fun V ρ ↦ ∃ a, P V a ρ :=
  h.ex.of_iff fun V _ _ ρ _ ↦ ⟨fun ⟨x, _, h⟩ ↦ ⟨_, h⟩, fun ⟨a, h⟩ ↦
    ⟨en a, trans omega_mem (en_mem_omega _), by simpa using h⟩⟩

omit [TransitiveModel M] in
theorem all_num (h : Over M fun V ρ ↦ P V (de α (ρ 0)) (fun n ↦ ρ (n + 1))) :
    Over M fun V ρ ↦ ∀ a, P V a ρ :=
  (ex_num (P := fun V a ρ ↦ ¬ P V a ρ) h.not).not.of_iff fun _ _ _ _ _ ↦ by simp

omit [TransitiveModel M] in
theorem ex_set (h : Over M fun V ρ ↦ Q V (rd α (ρ 0)) (fun n ↦ ρ (n + 1))) :
    Over M fun V ρ ↦ ∃ A, Real V A ∧ Q V A ρ :=
  h.ex.of_iff fun V _ _ ρ _ ↦ ⟨fun ⟨x, hx, h⟩ ↦ ⟨_, real_rd hx, h⟩, fun ⟨A, hA, h⟩ ↦
    ⟨st A, hA, by simpa using h⟩⟩

omit [TransitiveModel M] in
theorem all_set (h : Over M fun V ρ ↦ Q V (rd α (ρ 0)) (fun n ↦ ρ (n + 1))) :
    Over M fun V ρ ↦ ∀ A, Real V A → Q V A ρ :=
  (ex_set (Q := fun V A ρ ↦ ¬ Q V A ρ) h.not).not.of_iff fun _ _ _ _ _ ↦ by simp

end Quantification

/-- A collection of elements of a numbered type, uniformly in extensions. -/
@[expose]
def Collection (M : Set ZFSet.{u}) (S : (ℕ → ZFSet.{u}) → Set α) : Prop :=
  Over M fun _ ρ ↦ de α (ρ 0) ∈ S (fun i ↦ ρ (i + 1))

namespace Collection

variable {S T : (ℕ → ZFSet.{u}) → Set α}

theorem var (i : ℕ) : Collection M fun ρ ↦ rd α (ρ i) :=
  Number.mem (.var 0) (i + 1)

omit [TransitiveModel M] in
theorem shift (h : Collection M S) : Collection M fun ρ ↦ S (fun i ↦ ρ (i + 1)) :=
  Over.reindex h (fun | 0 => 0 | i + 1 => i + 2)

omit [TransitiveModel M] in
theorem mem {t : (ℕ → ZFSet.{u}) → α} (h : Collection M S) (ht : Number M t) :
    Over M fun _ ρ ↦ t ρ ∈ S ρ :=
  (Over.and ht h).ex.of_iff fun _ _ _ ρ _ ↦ by
    constructor
    · rintro ⟨x, _, hx, hm⟩
      change de α x ∈ S ρ at hm
      rwa [show x = en (t ρ) from hx, de_en] at hm
    · exact fun hm ↦ ⟨en (t ρ), trans omega_mem (en_mem_omega _), rfl, by simpa using hm⟩

omit [TransitiveModel M] in
theorem union (hS : Collection M S) (hT : Collection M T) :
    Collection M fun ρ ↦ S ρ ∪ T ρ :=
  Over.or hS hT

theorem st_mem (hS : Collection M S) (i : ℕ) : Over M fun _ ρ ↦ st (S ρ) ∈ ρ i := by
  refine ((bounded (.mem 0 (i + 1))).and
    ((bounded (.mem 0 1)).iff ((mem_omega 0).and hS.shift)).all).ex.of_iff
      fun V _ _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨x, hx, hm, he⟩
    have heq : x = st (S ρ) := by
      apply ZFSet.ext
      intro z
      rw [st, ZFSet.mem_sep]
      exact ⟨fun h ↦ (he z (trans hx h)).mp h, fun h ↦ (he z (trans omega_mem h.1)).mpr h⟩
    exact heq ▸ hm
  · exact fun hm ↦ ⟨_, trans (hρ i) hm, hm, fun _ _ ↦ by simp only [envCons_succ,
      envCons_zero, st, ZFSet.mem_sep]⟩

end Collection

end TopologyByExample.Forcing.Over
