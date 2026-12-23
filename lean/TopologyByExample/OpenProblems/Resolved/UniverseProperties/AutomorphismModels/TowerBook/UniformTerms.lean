/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.TowerBook.Uniform

/-!
# Uniform functions with values in numbered types

Let `M` be a transitive model. We consider functions of a transitive model `N ⊇ M` and an assignment
in `N` whose values are elements of a numbered type, or sets of such elements, and which are given
in all these models by one formula with parameters in `M`. The rules are the ones for the functions
which are definable in one model, and the arithmetical rules follow from these: a relation between
elements of numbered types which is definable in `M` is a parameter (`Unif.rel3`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms.Unif

open Forcing Forcing.TransitiveModel Forcing.FilterMiller

variable {α β γ : Type} [Coded α] [Coded β] [Coded γ]

/-- A uniform function with values in a numbered type. -/
@[expose] def Term (M : Set ZFSet.{u}) (t : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → α) : Prop :=
  UPred M (fun N ρ ↦ de α (ρ 0) = t N (fun n ↦ ρ (n + 1)))

/-- A uniform function whose values are sets of elements of a numbered type. -/
@[expose] def STerm (M : Set ZFSet.{u}) (T : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Set α) : Prop :=
  UPred M (fun N ρ ↦ de α (ρ 0) ∈ T N (fun n ↦ ρ (n + 1)))

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem ex_coded {P : α → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : UPred M (fun N ρ ↦ P (de α (ρ 0)) N (fun n ↦ ρ (n + 1)))) :
    UPred M (fun N ρ ↦ ∃ a, P a N ρ) :=
  (UPred.bex_const omega_mem (P := fun x N ρ ↦ P (de α x) N ρ) h).of_iff fun _ _ _ ρ _ ↦
    ⟨fun ⟨x, _, h⟩ ↦ ⟨_, h⟩, fun ⟨a, h⟩ ↦ ⟨en a, en_mem_omega a, by simpa using h⟩⟩

theorem all_coded {P : α → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : UPred M (fun N ρ ↦ P (de α (ρ 0)) N (fun n ↦ ρ (n + 1)))) :
    UPred M (fun N ρ ↦ ∀ a, P a N ρ) :=
  (ex_coded (P := fun a N ρ ↦ ¬ P a N ρ) h.not).not.of_iff fun _ _ _ _ _ ↦ by simp

/-- The numeral with the same value as a set. -/
private def Num (x n : ZFSet.{u}) : Prop := x = n ∨ x ∉ ZFSet.omega ∧ n = ∅

private theorem num_def (i j : ℕ) : UPred M (fun _ ρ ↦ Num (ρ i) (ρ j)) :=
  (UPred.eq nonempty i j).or ((UPred.mem_const omega_mem i).not.and
    (UPred.eq_const (empty_mem M) j))

private theorem de_eq_of_num {x n : ZFSet.{u}} (h : Num x n) : de α x = de α n := by
  rcases h with rfl | ⟨h, rfl⟩
  · rfl
  · rw [de, de, nt_of_notMem h, show (∅ : ZFSet.{u}) = zfNat 0 from rfl, nt_zfNat]

private theorem exists_num (x : ZFSet.{u}) : ∃ n ∈ (ZFSet.omega : ZFSet.{u}), Num x n := by
  by_cases h : x ∈ ZFSet.omega
  · exact ⟨x, h, .inl rfl⟩
  · exact ⟨∅, zfNat_mem_omega 0, .inr ⟨h, rfl⟩⟩

private theorem pair3 (c : ZFSet.{u}) (hc : c ∈ M) (i j k : ℕ) :
    UPred M (fun _ ρ ↦ ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ k)) ∈ c) := by
  have h1 : UPred M (fun N ρ ↦ ∃ d ∈ N, d = c ∧ ∃ p ∈ N, p = ZFSet.pair (ρ j) (ρ k) ∧
      ZFSet.pair (ρ i) p ∈ d) :=
    .ex (.and (.eq_const hc 0) (.ex (.and
      (.of_pure nonempty (PureDelta0.isPair (j + 2) (k + 2) 0).toPureFormula)
        (.of_pure nonempty (PureDelta0.pair_mem (i + 2) 0 1).toPureFormula))))
  refine h1.of_iff fun N _ hN ρ hρ ↦ ⟨?_, fun h ↦ ⟨c, hN hc, rfl, _, ?_, rfl, h⟩⟩
  · rintro ⟨_, -, rfl, _, -, rfl, h⟩
    exact h
  · exact pair_mem (hρ j) (hρ k)

/-- **Relations of the model are parameters.** A relation between elements of numbered types which
is definable in `M` is uniform. -/
theorem rel3 {R : α → β → γ → Prop}
    (hR : DefinablePred M (fun ρ ↦ R (de α (ρ 0)) (de β (ρ 1)) (de γ (ρ 2)))) (i j k : ℕ) :
    UPred M (fun _ ρ ↦ R (de α (ρ i)) (de β (ρ j)) (de γ (ρ k))) := by
  let c := ZFSet.sep (fun z ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}), ∃ y ∈ (ZFSet.omega : ZFSet.{u}),
    ∃ w ∈ (ZFSet.omega : ZFSet.{u}), z = ZFSet.pair x (ZFSet.pair y w) ∧
      R (de α x) (de β y) (de γ w))
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hω := omega_mem (M := M)
  have hc : c ∈ M := by
    refine sep_mem_of_definable ?_ (prod_mem hω (prod_mem hω hω))
    have h : DefinablePred M (fun ρ ↦ R (de α (ρ 2)) (de β (ρ 1)) (de γ (ρ 0))) :=
      hR.reindex fun | 0 => 2 | 1 => 1 | _ => 0
    have h' : DefinablePred M (fun ρ : ℕ → ZFSet.{u} ↦
      ρ 3 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0))) := by zfdef
    exact .bex_const trans hω (.bex_const trans hω (.bex_const trans hω (.and h' h)))
  have hcm {x y w : ZFSet.{u}} (hx : x ∈ (ZFSet.omega : ZFSet.{u}))
      (hy : y ∈ (ZFSet.omega : ZFSet.{u})) (hw : w ∈ (ZFSet.omega : ZFSet.{u})) :
      ZFSet.pair x (ZFSet.pair y w) ∈ c ↔ R (de α x) (de β y) (de γ w) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x', -, y', -, w', -, he, h⟩
      obtain ⟨h1, he⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp he
      rwa [h1, h2, h3]
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.pair_mem_prod.mpr ⟨hy, hw⟩⟩,
        x, hx, y, hy, w, hw, rfl, h⟩
  have h : UPred M (fun _ ρ ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}), Num (ρ i) x ∧
      ∃ y ∈ (ZFSet.omega : ZFSet.{u}), Num (ρ j) y ∧ ∃ w ∈ (ZFSet.omega : ZFSet.{u}),
        Num (ρ k) w ∧ ZFSet.pair x (ZFSet.pair y w) ∈ c) :=
    .bex_const hω (.and (num_def (i + 1) 0) (.bex_const hω (.and (num_def (j + 2) 0)
      (.bex_const hω (.and (num_def (k + 3) 0) (pair3 c hc 2 1 0))))))
  refine h.of_iff fun N _ hN ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨x, hx, h1, y, hy, h2, w, hw, h3, h4⟩
    rw [de_eq_of_num h1, de_eq_of_num h2, de_eq_of_num h3]
    exact (hcm hx hy hw).mp h4
  · obtain ⟨x, hx, h1⟩ := exists_num (ρ i)
    obtain ⟨y, hy, h2⟩ := exists_num (ρ j)
    obtain ⟨w, hw, h3⟩ := exists_num (ρ k)
    rw [de_eq_of_num h1, de_eq_of_num h2, de_eq_of_num h3] at h
    exact ⟨x, hx, h1, y, hy, h2, w, hw, h3, (hcm hx hy hw).mpr h⟩

theorem Term.var (k : ℕ) : Term M (fun _ ρ ↦ de α (ρ k)) :=
  rel3 (R := fun a b (_ : ℕ) ↦ a = b) ((FilterMiller.Term.ofDef (.var 0)).eq (.ofDef (.var 1)))
    0 (k + 1) 0

theorem Term.const (a : α) : Term M (fun _ _ ↦ a) :=
  rel3 (R := fun b (_ : ℕ) (_ : ℕ) ↦ b = a) ((FilterMiller.Term.ofDef (.var 0)).eq (.const a)) 0 0 0

omit [TransitiveModel M] in
theorem Term.shift {t : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → α} (h : Term M t) :
    Term M (fun N ρ ↦ t N (fun n ↦ ρ (n + 1))) :=
  (UPred.reindex h (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ _ _ _ ↦ Iff.rfl

omit [TransitiveModel M] in
theorem STerm.shift {T : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Set α} (h : STerm M T) :
    STerm M (fun N ρ ↦ T N (fun n ↦ ρ (n + 1))) :=
  (UPred.reindex h (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ _ _ _ ↦ Iff.rfl

omit [TransitiveModel M] in
theorem STerm.setOf {P : α → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : UPred M (fun N ρ ↦ P (de α (ρ 0)) N (fun n ↦ ρ (n + 1)))) :
    STerm M (fun N ρ ↦ {a | P a N ρ}) := h

theorem STerm.var (k : ℕ) : STerm M (fun _ ρ ↦ rd α (ρ k)) := by
  have hM := nonempty (M := M)
  have h : UPred M (fun _ ρ ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), Num (ρ 0) n ∧ n ∈ ρ (k + 1)) :=
    .bex_const omega_mem (.and (num_def 1 0) (.mem hM 0 (k + 2)))
  refine h.of_iff fun N _ _ ρ _ ↦ ?_
  change _ ↔ en (de α (ρ 0)) ∈ ρ (k + 1)
  constructor
  · rintro ⟨n, hn, h1, h2⟩
    rwa [de_eq_of_num h1, en_de hn]
  · intro h1
    obtain ⟨n, hn, h2⟩ := exists_num (ρ 0)
    rw [de_eq_of_num h2, en_de hn] at h1
    exact ⟨n, hn, h2, h1⟩

/-- Relations between two definable elements. -/
theorem rel2 {R : α → β → Prop} (hR : DefinablePred M (fun ρ ↦ R (de α (ρ 0)) (de β (ρ 1))))
    {t : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → α} {s : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → β}
    (ht : Term M t) (hs : Term M s) : UPred M (fun N ρ ↦ R (t N ρ) (s N ρ)) := by
  have h : UPred M (fun N ρ ↦ ∃ a, a = t N ρ ∧ ∃ b, b = s N ρ ∧ R a b) :=
    ex_coded (.and ht (ex_coded (.and hs.shift
      (rel3 (R := fun a b (_ : ℕ) ↦ R a b) hR 1 0 0))))
  refine h.of_iff fun _ _ _ _ _ ↦ ⟨?_, fun h ↦ ⟨_, rfl, _, rfl, h⟩⟩
  rintro ⟨_, rfl, _, rfl, h⟩
  exact h

/-- Functions of two definable elements. -/
theorem Term.app2 {F : α → β → γ}
    (hF : DefinablePred M (fun ρ ↦ de γ (ρ 0) = F (de α (ρ 1)) (de β (ρ 2))))
    {t : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → α} {s : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → β}
    (ht : Term M t) (hs : Term M s) : Term M (fun N ρ ↦ F (t N ρ) (s N ρ)) := by
  have h : UPred M (fun N ρ ↦ ∃ a, a = t N (fun n ↦ ρ (n + 1)) ∧
      ∃ b, b = s N (fun n ↦ ρ (n + 1)) ∧ de γ (ρ 0) = F a b) :=
    ex_coded (.and ht.shift (ex_coded (.and hs.shift.shift
      (rel3 (R := fun c a b ↦ c = F a b) hF 2 1 0))))
  refine h.of_iff fun _ _ _ _ _ ↦ ⟨?_, fun h ↦ ⟨_, rfl, _, rfl, h⟩⟩
  rintro ⟨_, rfl, _, rfl, h⟩
  exact h

/-- Functions of a definable element. -/
theorem Term.app1 {F : α → β} (hF : DefinablePred M (fun ρ ↦ de β (ρ 0) = F (de α (ρ 1))))
    {t : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → α} (ht : Term M t) : Term M (fun N ρ ↦ F (t N ρ)) :=
  Term.app2 (F := fun a (_ : ℕ) ↦ F a) hF ht (.const 0)

section Rules

variable {t s : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → α} {r : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → β}
  {a b : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → ℕ} {f : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Finset ℕ}
  {S T : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Set α}

theorem Term.eq (ht : Term M t) (hs : Term M s) : UPred M (fun N ρ ↦ t N ρ = s N ρ) :=
  rel2 (R := fun a b : α ↦ a = b) ((FilterMiller.Term.ofDef (.var 0)).eq (.ofDef (.var 1))) ht hs

theorem Term.mem (ht : Term M t) (hT : STerm M T) : UPred M (fun N ρ ↦ t N ρ ∈ T N ρ) :=
  (ex_coded (P := fun a N ρ ↦ a = t N ρ ∧ a ∈ T N ρ) (.and ht hT)).of_iff fun _ _ _ _ _ ↦
    ⟨fun ⟨_, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, rfl, h⟩⟩

theorem Term.prodMk (ht : Term M t) (hr : Term M r) : Term M (fun N ρ ↦ (t N ρ, r N ρ)) :=
  Term.app2 (F := fun (a : α) (b : β) ↦ (a, b))
    ((FilterMiller.Term.ofDef (.var 0)).eq (.prodMk (.ofDef (.var 1)) (.ofDef (.var 2)))) ht hr

theorem Term.fst {t : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → α × β} (ht : Term M t) :
    Term M (fun N ρ ↦ (t N ρ).1) :=
  Term.app1 (F := fun p : α × β ↦ p.1)
    ((FilterMiller.Term.ofDef (.var 0)).eq (.fst (.ofDef (.var 1)))) ht

theorem Term.snd {t : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → α × β} (ht : Term M t) :
    Term M (fun N ρ ↦ (t N ρ).2) :=
  Term.app1 (F := fun p : α × β ↦ p.2)
    ((FilterMiller.Term.ofDef (.var 0)).eq (.snd (.ofDef (.var 1)))) ht

theorem Term.enc (ht : Term M t) : Term M (fun N ρ ↦ Coded.enc (t N ρ)) :=
  Term.app1 (F := fun a : α ↦ Coded.enc a)
    ((FilterMiller.Term.ofDef (.var 0)).eq (.enc (.ofDef (.var 1)))) ht

theorem Term.succ (ha : Term M a) : Term M (fun N ρ ↦ a N ρ + 1) :=
  Term.app1 (F := fun n : ℕ ↦ n + 1)
    ((FilterMiller.Term.ofDef (.var 0)).eq (.succ (.ofDef (.var 1)))) ha

theorem Term.le (ha : Term M a) (hb : Term M b) : UPred M (fun N ρ ↦ a N ρ ≤ b N ρ) :=
  rel2 (R := fun a b : ℕ ↦ a ≤ b) (FilterMiller.Term.le (.ofDef (.var 0)) (.ofDef (.var 1))) ha hb

theorem Term.lt (ha : Term M a) (hb : Term M b) : UPred M (fun N ρ ↦ a N ρ < b N ρ) :=
  rel2 (R := fun a b : ℕ ↦ a < b) (FilterMiller.Term.lt (.ofDef (.var 0)) (.ofDef (.var 1))) ha hb

theorem Term.finMem (ha : Term M a) (hf : Term M f) : UPred M (fun N ρ ↦ a N ρ ∈ f N ρ) :=
  rel2 (R := fun (a : ℕ) (b : Finset ℕ) ↦ a ∈ b)
    (FilterMiller.Term.finMem (.ofDef (.var 0)) (.ofDef (.var 1))) ha hf

theorem STerm.inter (hS : STerm M S) (hT : STerm M T) : STerm M (fun N ρ ↦ S N ρ ∩ T N ρ) :=
  .and (Term.mem (.var 0) hS.shift) (Term.mem (.var 0) hT.shift)

theorem STerm.compl (hS : STerm M S) : STerm M (fun N ρ ↦ (S N ρ)ᶜ) :=
  (Term.mem (.var 0) hS.shift).not

end Rules

omit [TransitiveModel M] in
/-- Quantification over the sets of elements in the model. -/
theorem ex_real {P : Set α → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : UPred M (fun N ρ ↦ P (rd α (ρ 0)) N (fun n ↦ ρ (n + 1)))) :
    UPred M (fun N ρ ↦ ∃ T, FilterMiller.Real N T ∧ P T N ρ) :=
  (UPred.ex (P := fun x N ρ ↦ P (rd α x) N ρ) h).of_iff fun _ _ _ _ _ ↦
    ⟨fun ⟨_, hx, h⟩ ↦ ⟨_, real_rd hx, h⟩, fun ⟨_, hT, h⟩ ↦ ⟨_, hT, by simpa using h⟩⟩

omit [TransitiveModel M] in
theorem all_real {P : Set α → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : UPred M (fun N ρ ↦ P (rd α (ρ 0)) N (fun n ↦ ρ (n + 1)))) :
    UPred M (fun N ρ ↦ ∀ T, FilterMiller.Real N T → P T N ρ) :=
  (ex_real (P := fun T N ρ ↦ ¬ P T N ρ) h.not).not.of_iff fun _ _ _ _ _ ↦ by simp

/-- Membership of a pair whose second component codes an element. -/
theorem pair_en {t : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → α} (ht : Term M t) (i j : ℕ) :
    UPred M (fun N ρ ↦ ZFSet.pair (ρ i) (en (t N ρ)) ∈ ρ j) := by
  have h : UPred M (fun N ρ ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}), de α x = t N ρ ∧
      ZFSet.pair (ρ i) x ∈ ρ j) :=
    .bex_const omega_mem (.and ht (.of_pure nonempty
      (PureDelta0.pair_mem (i + 1) 0 (j + 1)).toPureFormula))
  refine h.of_iff fun _ _ _ _ _ ↦ ⟨?_, fun h ↦ ⟨_, en_mem_omega _, de_en _, h⟩⟩
  rintro ⟨x, hx, h1, h2⟩
  rwa [← h1, en_de hx]

/-- Membership of a pair whose second component is a set of codes. -/
theorem pair_st {T : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Set α} (hT : STerm M T) (i j : ℕ) :
    UPred M (fun N ρ ↦ ZFSet.pair (ρ i) (st (T N ρ)) ∈ ρ j) := by
  have h : UPred M (fun N ρ ↦ ∃ x ∈ N, (∀ y ∈ x, y ∈ (ZFSet.omega : ZFSet.{u})) ∧
      (∀ a : α, a ∈ rd α x ↔ a ∈ T N ρ) ∧ ZFSet.pair (ρ i) x ∈ ρ j) :=
    .ex (.and (.ball nonempty 0 (.mem_const omega_mem 0)) (.and
      (all_coded (.iff (Term.mem (.var 0) (.var 1)) (Term.mem (.var 0) hT.shift.shift)))
      (.of_pure nonempty (PureDelta0.pair_mem (i + 1) 0 (j + 1)).toPureFormula)))
  refine h.of_iff fun N _ _ ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, ?_, fun y hy ↦ st_subset _ hy, fun a ↦ ?_, h⟩⟩
  · rintro ⟨x, -, h1, h2, h3⟩
    have : x = st (T N ρ) := by
      ext y
      rw [mem_st]
      constructor
      · intro hy
        exact ⟨de α y, (h2 _).mp (by simpa [rd, en_de (h1 y hy)] using hy), (en_de (h1 y hy)).symm⟩
      · rintro ⟨a, ha, rfl⟩
        exact (h2 a).mpr ha
    rwa [← this]
  · exact trans (trans (trans (hρ j) h) (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_pair.mpr (.inr rfl))
  · rw [rd_st]

end TopologyByExample.TrivialAutomorphisms.Unif
