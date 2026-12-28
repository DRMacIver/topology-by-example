/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.Order.Ring.Nat
public import TopologyByExample.Forcing.Constructible.DefinablePowerset

/-!
# The constructible hierarchy

The levels `L_α` of Gödel's constructible hierarchy with their canonical well-orders, defined
together by recursion on ordinals, and the constructible universe `L`. The levels are transitive and
increasing, the rank of `L_α` is `α`, and the order of a level is an initial part of the order of
every later level.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

theorem toZFSet_rank_self (α : Ordinal.{u}) : α.toZFSet.rank = α := by
  have h1 : α.toZFSet.rank.toZFSet = α.toZFSet := (ZFSet.isOrdinal_toZFSet α).toZFSet_rank_eq
  rcases lt_trichotomy α.toZFSet.rank α with hlt | heq | hgt
  · exact (ZFSet.mem_irrefl _ (h1 ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)).elim
  · exact heq
  · exact (ZFSet.mem_irrefl _ (by
      have hm := Ordinal.toZFSet_mem_toZFSet_iff.mpr hgt; rwa [h1] at hm)).elim

/-- Simultaneous transfinite recursion defining `(lStage α, lOrder α)` for all ordinals `α`. -/
def lPair (α : Ordinal.{u}) : ZFSet.{u} × ZFSet.{u} :=
  open Classical in
  if α = 0 then (∅, ∅)
  else if hS : ∃ β : Ordinal.{u}, α = Order.succ β then
    let p := lPair hS.choose
    (defPowerset p.1, defPowersetOrder p.1 p.2)
  else
    (ZFSet.sUnion (ZFSet.range fun x : α.toZFSet => (lPair x.val.rank).1),
     ZFSet.sUnion (ZFSet.range fun x : α.toZFSet => (lPair x.val.rank).2))
termination_by α
decreasing_by
  · calc hS.choose < Order.succ hS.choose := Order.lt_succ _
      _ = α := hS.choose_spec.symm
  · calc x.val.rank < α.toZFSet.rank := ZFSet.rank_lt_of_mem x.property
      _ = α := toZFSet_rank_self α
  · calc x.val.rank < α.toZFSet.rank := ZFSet.rank_lt_of_mem x.property
      _ = α := toZFSet_rank_self α

/-- The `α`-th stage `L_α` of Gödel's constructible hierarchy. -/
def lStage (α : Ordinal.{u}) : ZFSet.{u} := (lPair α).1

/-- The canonical well-ordering `<_L` restricted to `L_α`. -/
def lOrder (α : Ordinal.{u}) : ZFSet.{u} := (lPair α).2

/-- Gödel's constructible universe `L = ⋃_α L_α` as a subclass of `ZFSet.{u}`. -/
def constructibleClass : Set ZFSet.{u} := { x : ZFSet.{u} | ∃ α : Ordinal.{u}, x ∈ lStage α }

theorem lStage_zero : lStage.{u} 0 = ∅ := by
  unfold lStage; rw [lPair]; simp only [↓reduceIte]

theorem lOrder_zero : lOrder.{u} 0 = ∅ := by
  unfold lOrder; rw [lPair]; simp only [↓reduceIte]

theorem lPair_succ (α : Ordinal.{u}) :
    lPair (Order.succ α) = (defPowerset (lStage α), defPowersetOrder (lStage α) (lOrder α)) := by
  rw [lPair]
  have hne : Order.succ α ≠ 0 := ne_of_gt (Order.bot_lt_succ α)
  have hex : ∃ β : Ordinal.{u}, Order.succ α = Order.succ β := ⟨α, rfl⟩
  simp only [hne, ↓reduceDIte, hex]
  have hEq : hex.choose = α := Order.succ_injective hex.choose_spec.symm
  rw [hEq]; rfl

theorem lStage_succ (α : Ordinal.{u}) : lStage (Order.succ α) = defPowerset (lStage α) :=
  congrArg Prod.fst (lPair_succ α)

theorem lOrder_succ (α : Ordinal.{u}) :
    lOrder (Order.succ α) = defPowersetOrder (lStage α) (lOrder α) :=
  congrArg Prod.snd (lPair_succ α)

theorem lStage_limit {lam : Ordinal.{u}} (h0 : lam ≠ 0) (hns : ∀ β, lam ≠ Order.succ β) :
    lStage lam = ZFSet.sUnion (ZFSet.range fun x : lam.toZFSet => lStage x.val.rank) := by
  unfold lStage; rw [lPair]
  have hnotS : ¬ ∃ β : Ordinal.{u}, lam = Order.succ β := fun ⟨β, h⟩ => hns β h
  simp only [h0, hnotS, ↓reduceIte, ↓reduceDIte]

theorem lOrder_limit {lam : Ordinal.{u}} (h0 : lam ≠ 0) (hns : ∀ β, lam ≠ Order.succ β) :
    lOrder lam = ZFSet.sUnion (ZFSet.range fun x : lam.toZFSet => lOrder x.val.rank) := by
  unfold lOrder; rw [lPair]
  have hnotS : ¬ ∃ β : Ordinal.{u}, lam = Order.succ β := fun ⟨β, h⟩ => hns β h
  simp only [h0, hnotS, ↓reduceIte, ↓reduceDIte]

theorem mem_lStage_limit {lam : Ordinal.{u}} (h0 : lam ≠ 0) (hns : ∀ β, lam ≠ Order.succ β)
    {x : ZFSet.{u}} : x ∈ lStage lam ↔ ∃ β < lam, x ∈ lStage β := by
  rw [lStage_limit h0 hns, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨s, hs, hxs⟩
    obtain ⟨⟨y, hy⟩, rfl⟩ := ZFSet.mem_range.mp hs
    exact ⟨y.rank, (toZFSet_rank_self lam) ▸ ZFSet.rank_lt_of_mem hy, hxs⟩
  · rintro ⟨β, hβ, hx⟩
    have hmem : β.toZFSet ∈ lam.toZFSet := Ordinal.toZFSet_mem_toZFSet_iff.mpr hβ
    refine ⟨lStage β.toZFSet.rank, ZFSet.mem_range.mpr ⟨⟨β.toZFSet, hmem⟩, rfl⟩, ?_⟩
    rwa [toZFSet_rank_self]

theorem mem_lOrder_limit {lam : Ordinal.{u}} (h0 : lam ≠ 0) (hns : ∀ β, lam ≠ Order.succ β)
    {p : ZFSet.{u}} : p ∈ lOrder lam ↔ ∃ β < lam, p ∈ lOrder β := by
  rw [lOrder_limit h0 hns, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨s, hs, hps⟩
    obtain ⟨⟨y, hy⟩, rfl⟩ := ZFSet.mem_range.mp hs
    exact ⟨y.rank, (toZFSet_rank_self lam) ▸ ZFSet.rank_lt_of_mem hy, hps⟩
  · rintro ⟨β, hβ, hp⟩
    have hmem : β.toZFSet ∈ lam.toZFSet := Ordinal.toZFSet_mem_toZFSet_iff.mpr hβ
    refine ⟨lOrder β.toZFSet.rank, ZFSet.mem_range.mpr ⟨⟨β.toZFSet, hmem⟩, rfl⟩, ?_⟩
    rwa [toZFSet_rank_self]

/-- Helper: constructing a finite sequence of length `k` from a list of elements of `A`. -/
theorem exists_finSeq_of_list {A : ZFSet.{u}} (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ A) :
    ∃ s ∈ finSeqs A, ∀ i : ℕ, envOfFinSeq s i = l.getD i ∅ := by
  induction l with
  | nil =>
    refine ⟨∅, mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
      fun i => ?_⟩
    unfold envOfFinSeq
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by
      ext z; simp only [mem_dom, ZFSet.notMem_empty, exists_const]
    rw [hdom0]; simp only [ZFSet.notMem_empty, ↓reduceIte, List.getD_eq_getElem?_getD,
        List.length_nil, not_lt_zero, not_false_eq_true, getElem?_neg, Option.getD_none]
  | cons a t ih =>
    obtain ⟨s, hs, hspec⟩ := ih (fun x hx => hl x (List.mem_cons_of_mem a hx))
    have haA : a ∈ A := hl a (List.mem_cons_self ..)
    obtain ⟨n, hn, hsF⟩ := mem_finSeqs.mp hs
    refine ⟨consFinSeq a s, consFinSeq_mem_finSeqs haA hs, fun i => ?_⟩
    rw [envOfFinSeq_consFinSeq haA hn hsF]
    cases i with
    | zero => rfl
    | succ i => simp only [envCons_succ, hspec i, List.getD_eq_getElem?_getD,
        List.getElem?_cons_succ]

/-- Convenience helper: if a subset `y ⊆ A` is defined by a `ZFFormula` `φ` with finitely many
parameters `l` in `A`, then `y ∈ defPowerset A`. -/
theorem mem_defPowerset_of_list {A y : ZFSet.{u}} (hyA : y ⊆ A) (φ : ZFFormula)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ A)
    (hspec : ∀ x ∈ A, x ∈ y ↔ Realize { z : ZFSet.{u} | z ∈ A } φ (envCons x (envOfList l))) :
    y ∈ defPowerset A := by
  obtain ⟨s, hs, hsEq⟩ := exists_finSeq_of_list l hl
  have hfunEq : envOfFinSeq s = envOfList l := funext hsEq
  rw [mem_defPowerset]
  exact ⟨hyA, φ, s, hs, fun x hx => by rw [hfunEq]; exact hspec x hx⟩

/-- Every element `a` of a transitive set `A` belongs to `defPowerset A` (defined by `v₀ ∈ v₁`). -/
theorem subset_defPowerset_of_transitive {A : ZFSet.{u}} (hA : ZFSet.IsTransitive A) :
    A ⊆ defPowerset A := fun a ha =>
  mem_defPowerset_of_list (hA a ha) (.mem 0 1) [a] (by simpa using ha) fun x _ => Iff.rfl

/-- `A` itself always belongs to `defPowerset A` (defined by `v₀ = v₀`). -/
theorem self_mem_defPowerset (A : ZFSet.{u}) : A ∈ defPowerset A :=
  mem_defPowerset_of_list (fun _ h => h) (.eq 0 0) [] (by simp) fun _ hx => by simp [hx]

/-- `defPowerset A` is transitive whenever `A` is transitive. -/
theorem isTransitive_defPowerset {A : ZFSet.{u}} (hA : ZFSet.IsTransitive A) :
    ZFSet.IsTransitive (defPowerset A) := fun _ hy _ hxy =>
  subset_defPowerset_of_transitive hA ((mem_defPowerset.mp hy).1 hxy)

/-- Every stage `lStage α` is transitive, and `β ≤ α → lStage β ⊆ lStage α`. -/
theorem isTransitive_lStage (α : Ordinal.{u}) : ZFSet.IsTransitive (lStage α) := by
  refine WellFounded.induction (C := fun α : Ordinal.{u} => ZFSet.IsTransitive (lStage α))
    (wellFounded_lt (α := Ordinal.{u})) α fun α ih => ?_
  by_cases h0 : α = 0
  · subst h0; rw [lStage_zero]; intro _ h; exact (ZFSet.notMem_empty _ h).elim
  · by_cases hS : ∃ β, α = Order.succ β
    · obtain ⟨β, rfl⟩ := hS
      rw [lStage_succ]
      exact isTransitive_defPowerset (ih β (Order.lt_succ β))
    · intro x hx _ hyx
      have hns : ∀ β, α ≠ Order.succ β := fun β h => hS ⟨β, h⟩
      obtain ⟨β, hβ, hxβ⟩ := (mem_lStage_limit h0 hns).mp hx
      exact (mem_lStage_limit h0 hns).mpr ⟨β, hβ, ih β hβ x hxβ hyx⟩

theorem lStage_mono {β α : Ordinal.{u}} (h : β ≤ α) : lStage β ⊆ lStage α := by
  have hAcc : ∀ γ : Ordinal.{u}, ∀ δ ≤ γ, lStage δ ⊆ lStage γ := fun γ =>
    WellFounded.induction (C := fun γ : Ordinal.{u} => ∀ δ ≤ γ, lStage δ ⊆ lStage γ)
      (wellFounded_lt (α := Ordinal.{u})) γ fun γ ih δ hδγ => by
        rcases lt_or_eq_of_le hδγ with hlt | rfl
        · by_cases h0 : γ = 0
          · subst h0; exact (not_lt_bot hlt).elim
          · by_cases hS : ∃ η, γ = Order.succ η
            · obtain ⟨η, rfl⟩ := hS
              rw [lStage_succ]
              have hle : δ ≤ η := Order.lt_succ_iff.mp hlt
              exact fun x hx =>
                subset_defPowerset_of_transitive (isTransitive_lStage η)
                  (ih η (Order.lt_succ η) δ hle hx)
            · have hns : ∀ η, γ ≠ Order.succ η := fun η h => hS ⟨η, h⟩
              exact fun x hx => (mem_lStage_limit h0 hns).mpr ⟨δ, hlt, hx⟩
        · exact fun _ hx => hx
  exact hAcc α β h

theorem lStage_mem_lStage_succ (α : Ordinal.{u}) : lStage α ∈ lStage (Order.succ α) := by
  rw [lStage_succ]; exact self_mem_defPowerset (lStage α)

theorem lStage_mem_of_lt {β α : Ordinal.{u}} (h : β < α) : lStage β ∈ lStage α :=
  lStage_mono (Order.succ_le_of_lt h) (lStage_mem_lStage_succ β)

/-- `constructibleClass` is a transitive class. -/
theorem isTransitiveClass_constructibleClass : IsTransitiveClass constructibleClass.{u} := by
  rintro x y ⟨α, hx⟩ hyx
  exact ⟨α, isTransitive_lStage α x hx hyx⟩

/-- Every stage `lStage α` has von Neumann rank `α`. -/
theorem rank_lStage (α : Ordinal.{u}) : (lStage α).rank = α := by
  refine WellFounded.induction (C := fun α : Ordinal.{u} => (lStage α).rank = α)
    (wellFounded_lt (α := Ordinal.{u})) α fun α ih => ?_
  by_cases h0 : α = 0
  · subst h0; rw [lStage_zero]; simp only [ZFSet.rank_empty]
  · by_cases hS : ∃ β, α = Order.succ β
    · obtain ⟨β, rfl⟩ := hS
      apply le_antisymm
      · rw [ZFSet.rank_le_iff]
        intro y hy
        rw [lStage_succ] at hy
        have hsub : y ⊆ lStage β := (mem_defPowerset.mp hy).1
        have hle : y.rank ≤ (lStage β).rank := by
          rw [ZFSet.rank_le_iff]; intro z hz; exact ZFSet.rank_lt_of_mem (hsub hz)
        rw [ih β (Order.lt_succ β)] at hle
        exact Order.lt_succ_of_le hle
      · rw [Order.succ_le_iff]
        have h := ZFSet.rank_lt_of_mem (lStage_mem_lStage_succ β)
        rwa [ih β (Order.lt_succ β)] at h
    · have hns : ∀ β, α ≠ Order.succ β := fun β h => hS ⟨β, h⟩
      apply le_antisymm
      · rw [ZFSet.rank_le_iff]
        intro y hy
        obtain ⟨β, hβ, hyβ⟩ := (mem_lStage_limit h0 hns).mp hy
        exact lt_trans (ih β hβ ▸ ZFSet.rank_lt_of_mem hyβ) hβ
      · by_contra hlt
        have h1 : (lStage α).rank < α := lt_of_not_ge hlt
        have h2 : lStage (lStage α).rank ∈ lStage α := lStage_mem_of_lt h1
        have h3 := ZFSet.rank_lt_of_mem h2
        rw [ih _ h1] at h3
        exact lt_irrefl _ h3

/-- Every ordinal `α.toZFSet` belongs to `lStage (Order.succ α)`. -/
theorem toZFSet_mem_lStage_succ (α : Ordinal.{u}) : α.toZFSet ∈ lStage (Order.succ α) := by
  refine WellFounded.induction
    (C := fun α : Ordinal.{u} => α.toZFSet ∈ lStage (Order.succ α))
    (wellFounded_lt (α := Ordinal.{u})) α fun α ih => ?_
  rw [lStage_succ]
  have hsub : α.toZFSet ⊆ lStage α := fun x hx => by
    have hlt : x.rank < α := (toZFSet_rank_self α) ▸ ZFSet.rank_lt_of_mem hx
    have hOrd := (ZFSet.isOrdinal_toZFSet α).mem hx
    rw [← hOrd.toZFSet_rank_eq]
    exact lStage_mono (Order.succ_le_of_lt hlt) (ih x.rank hlt)
  refine mem_defPowerset_of_list hsub (ZFFormula.isOrdinal 0) [] (by simp) fun x hx => ?_
  rw [realize_isOrdinal (M := { z : ZFSet.{u} | z ∈ lStage α })
    (fun _ _ ha hb => isTransitive_lStage α _ ha hb) hx, envCons_zero]
  constructor
  · intro hmem; exact (ZFSet.isOrdinal_toZFSet α).mem hmem
  · intro hOrd
    have hlt : x.rank < α := (rank_lStage α) ▸ ZFSet.rank_lt_of_mem hx
    rw [← hOrd.toZFSet_rank_eq]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt

theorem toZFSet_mem_lStage_of_lt {β α : Ordinal.{u}} (h : β < α) : β.toZFSet ∈ lStage α :=
  lStage_mono (Order.succ_le_of_lt h) (toZFSet_mem_lStage_succ β)

/-- Every finite subset of `lStage α` belongs to `lStage (Order.succ α)`. -/
theorem empty_mem_lStage_succ (α : Ordinal.{u}) : (∅ : ZFSet.{u}) ∈ lStage (Order.succ α) := by
  rw [lStage_succ]
  exact mem_defPowerset_of_list (ZFSet.empty_subset _) (.not (.eq 0 0)) [] (by simp) fun x _ => by
    simp only [ZFSet.notMem_empty, SetLike.setOfPred_mem_eq, realize_not, realize_eq, envCons_zero,
        not_true_eq_false]

theorem upair_mem_lStage_succ {α : Ordinal.{u}} {x y : ZFSet.{u}}
    (hx : x ∈ lStage α) (hy : y ∈ lStage α) : ({x, y} : ZFSet.{u}) ∈ lStage (Order.succ α) := by
  rw [lStage_succ]
  refine mem_defPowerset_of_list (fun z hz => by
      rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption)
    ((ZFFormula.eq 0 1).or (ZFFormula.eq 0 2)) [x, y]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl <;> assumption)
    fun z _ => by simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton, SetLike.setOfPred_mem_eq,
        envOfList_cons, realize_or, realize_eq, envCons_zero, envCons_succ]

theorem singleton_mem_lStage_succ {α : Ordinal.{u}} {x : ZFSet.{u}} (hx : x ∈ lStage α) :
    ({x} : ZFSet.{u}) ∈ lStage (Order.succ α) := by
  simpa only [Order.succ_eq_add_one, ZFSet.pair_eq_singleton] using upair_mem_lStage_succ hx hx

theorem pair_mem_lStage_add_two {α : Ordinal.{u}} {x y : ZFSet.{u}}
    (hx : x ∈ lStage α) (hy : y ∈ lStage α) :
    ZFSet.pair x y ∈ lStage (Order.succ (Order.succ α)) :=
  upair_mem_lStage_succ (singleton_mem_lStage_succ hx) (upair_mem_lStage_succ hx hy)

theorem sUnion_mem_lStage_succ {α : Ordinal.{u}} {x : ZFSet.{u}} (hx : x ∈ lStage α) :
    ZFSet.sUnion x ∈ lStage (Order.succ α) := by
  rw [lStage_succ]
  have hsub : ZFSet.sUnion x ⊆ lStage α := fun z hz => by
    obtain ⟨w, hwx, hzw⟩ := ZFSet.mem_sUnion.mp hz
    exact isTransitive_lStage α _ (isTransitive_lStage α _ hx hwx) hzw
  refine mem_defPowerset_of_list hsub (ZFFormula.bex 1 (.mem 1 0)) [x]
    (by simpa only [List.mem_cons, List.not_mem_nil, or_false, forall_eq] using hx) fun z _ => ?_
  rw [realize_bex_of_transitive (M := { z : ZFSet.{u} | z ∈ lStage α })
    (fun _ _ ha hb => isTransitive_lStage α _ ha hb)
    (by simpa [envOfList] using hx)]
  simp only [ZFSet.mem_sUnion, envOfList_cons, envCons_succ, envCons_zero,
      SetLike.setOfPred_mem_eq, realize_mem]

theorem union_mem_lStage_add_two {α : Ordinal.{u}} {x y : ZFSet.{u}}
    (hx : x ∈ lStage α) (hy : y ∈ lStage α) :
    x ∪ y ∈ lStage (Order.succ (Order.succ α)) := by
  rw [← ZFSet.sUnion_pair]
  exact sUnion_mem_lStage_succ (upair_mem_lStage_succ hx hy)

theorem insert_mem_lStage_succ {α : Ordinal.{u}} {x y : ZFSet.{u}}
    (hx : x ∈ lStage α) (hy : y ∈ lStage α) :
    insert x y ∈ lStage (Order.succ α) := by
  rw [lStage_succ]
  have hsub : insert x y ⊆ lStage α := fun z hz => by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzy
    · exact hx
    · exact isTransitive_lStage α _ hy hzy
  refine mem_defPowerset_of_list hsub ((ZFFormula.eq 0 1).or (.mem 0 2)) [x, y]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl <;> assumption)
    fun z _ => by simp only [ZFSet.mem_insert_iff, SetLike.setOfPred_mem_eq, envOfList_cons,
        realize_or, realize_eq, envCons_zero, envCons_succ, realize_mem]

/-- `lOrder α` is a strict total well-ordering of `lStage α`, end-extending `lOrder β` for
`β < α`. -/
theorem lOrder_props (α : Ordinal.{u}) :
    IsStrictWellOrder (lStage α) (lOrder α) ∧
    ∀ β < α, (∀ p ∈ lOrder β, p ∈ lOrder α) ∧
      ∀ x ∈ lStage α, ∀ y ∈ lStage β, ZFSet.pair x y ∈ lOrder α →
        x ∈ lStage β ∧ ZFSet.pair x y ∈ lOrder β := by
  refine WellFounded.induction
    (C := fun α : Ordinal.{u} =>
      IsStrictWellOrder (lStage α) (lOrder α) ∧
      ∀ β < α, (∀ p ∈ lOrder β, p ∈ lOrder α) ∧
        ∀ x ∈ lStage α, ∀ y ∈ lStage β, ZFSet.pair x y ∈ lOrder α →
          x ∈ lStage β ∧ ZFSet.pair x y ∈ lOrder β)
    (wellFounded_lt (α := Ordinal.{u})) α fun α ih => ?_
  by_cases h0 : α = 0
  · subst h0
    refine ⟨⟨by rw [lOrder_zero]; exact ZFSet.empty_subset _,
      fun x hx => (ZFSet.notMem_empty _ (lStage_zero ▸ hx)).elim,
      fun x hx => (ZFSet.notMem_empty _ (lStage_zero ▸ hx)).elim,
      fun x hx => (ZFSet.notMem_empty _ (lStage_zero ▸ hx)).elim,
      ⟨fun x => by
        let v := x.val; have hv : v ∈ lStage 0 := x.property
        rw [lStage_zero] at hv; exact (ZFSet.notMem_empty _ hv).elim⟩⟩,
      fun β hβ => (not_lt_bot hβ).elim⟩
  · by_cases hS : ∃ γ, α = Order.succ γ
    · obtain ⟨γ, rfl⟩ := hS
      obtain ⟨hWOγ, hEndγ⟩ := ih γ (Order.lt_succ γ)
      have hWOsucc : IsStrictWellOrder (lStage (Order.succ γ)) (lOrder (Order.succ γ)) := by
        rw [lStage_succ, lOrder_succ]
        exact isStrictWellOrder_defPowersetOrder hWOγ
      have hStepEnd : (∀ p ∈ lOrder γ, p ∈ lOrder (Order.succ γ)) ∧
          ∀ x ∈ lStage (Order.succ γ), ∀ y ∈ lStage γ,
            ZFSet.pair x y ∈ lOrder (Order.succ γ) → x ∈ lStage γ ∧ ZFSet.pair x y ∈ lOrder γ := by
        have hRel := (isDefPowersetOrder_iff (A := lStage γ) (R := lOrder γ)).mpr rfl |>.2
        constructor
        · intro p hp
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hWOγ.1 hp)
          rw [lOrder_succ]
          exact (hRel x (subset_defPowerset_of_transitive (isTransitive_lStage γ) hx)
            y (subset_defPowerset_of_transitive (isTransitive_lStage γ) hy)).mpr
            (Or.inl ⟨hx, hy, hp⟩)
        · intro x hx y hy hxy
          rw [lStage_succ] at hx; rw [lOrder_succ] at hxy
          rcases (hRel x hx y (subset_defPowerset_of_transitive (isTransitive_lStage γ) hy)).mp hxy
            with ⟨hxγ, _, hR⟩ | ⟨_, hny⟩ | ⟨_, hny, _⟩
          · exact ⟨hxγ, hR⟩
          · exact (hny hy).elim
          · exact (hny hy).elim
      refine ⟨hWOsucc, fun β hβ => ?_⟩
      rcases lt_or_eq_of_le (Order.lt_succ_iff.mp hβ) with hlt | rfl
      · obtain ⟨hSub, hEnd⟩ := hEndγ β hlt
        exact ⟨fun p hp => hStepEnd.1 p (hSub p hp), fun x hx y hy hxy =>
          let ⟨hxγ, hxyγ⟩ := hStepEnd.2 x hx y (lStage_mono (le_of_lt hlt) hy) hxy
          hEnd x hxγ y hy hxyγ⟩
      · exact hStepEnd
    · have hns : ∀ γ, α ≠ Order.succ γ := fun γ h => hS ⟨γ, h⟩
      have hEnd : ∀ β < α, (∀ p ∈ lOrder β, p ∈ lOrder α) ∧
          ∀ x ∈ lStage α, ∀ y ∈ lStage β, ZFSet.pair x y ∈ lOrder α →
            x ∈ lStage β ∧ ZFSet.pair x y ∈ lOrder β := by
        intro β hβ
        refine ⟨fun p hp => (mem_lOrder_limit h0 hns).mpr ⟨β, hβ, hp⟩, fun x _ y hy hxy => ?_⟩
        obtain ⟨γ, hγ, hxyγ⟩ := (mem_lOrder_limit h0 hns).mp hxy
        rcases le_total γ β with hle | hle
        · rcases lt_or_eq_of_le hle with hlt | rfl
          · have hxγ : x ∈ lStage γ := (ZFSet.pair_mem_prod.mp ((ih γ hγ).1.1 hxyγ)).1
            exact ⟨lStage_mono (le_of_lt hlt) hxγ, ((ih β hβ).2 γ hlt).1 _ hxyγ⟩
          · exact ⟨(ZFSet.pair_mem_prod.mp ((ih γ hγ).1.1 hxyγ)).1, hxyγ⟩
        · rcases lt_or_eq_of_le hle with hlt | rfl
          · have hxγ : x ∈ lStage γ := (ZFSet.pair_mem_prod.mp ((ih γ hγ).1.1 hxyγ)).1
            exact ((ih γ hγ).2 β hlt).2 x hxγ y hy hxyγ
          · exact ⟨(ZFSet.pair_mem_prod.mp ((ih β hβ).1.1 hxyγ)).1, hxyγ⟩
      refine ⟨⟨fun p hp => ?_, fun x hx hxx => ?_, fun x hx y hy z hz hxy hyz => ?_,
        fun x hx y hy => ?_, ?_⟩, hEnd⟩
      · obtain ⟨β, hβ, hpβ⟩ := (mem_lOrder_limit h0 hns).mp hp
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((ih β hβ).1.1 hpβ)
        exact ZFSet.pair_mem_prod.mpr
          ⟨(mem_lStage_limit h0 hns).mpr ⟨β, hβ, hx⟩, (mem_lStage_limit h0 hns).mpr ⟨β, hβ, hy⟩⟩
      · obtain ⟨β, hβ, hxβ⟩ := (mem_lStage_limit h0 hns).mp hx
        exact (ih β hβ).1.2.1 x hxβ ((hEnd β hβ).2 x hx x hxβ hxx).2
      · obtain ⟨β₁, hβ₁, hx₁⟩ := (mem_lStage_limit h0 hns).mp hx
        obtain ⟨β₂, hβ₂, hy₂⟩ := (mem_lStage_limit h0 hns).mp hy
        obtain ⟨β₃, hβ₃, hz₃⟩ := (mem_lStage_limit h0 hns).mp hz
        let β := max (max β₁ β₂) β₃
        have hβ : β < α := max_lt (max_lt hβ₁ hβ₂) hβ₃
        have hxβ : x ∈ lStage β := lStage_mono (le_trans (le_max_left _ _) (le_max_left _ _)) hx₁
        have hyβ : y ∈ lStage β := lStage_mono (le_trans (le_max_right _ _) (le_max_left _ _)) hy₂
        have hzβ : z ∈ lStage β := lStage_mono (le_max_right _ _) hz₃
        exact (hEnd β hβ).1 _ ((ih β hβ).1.2.2.1 x hxβ y hyβ z hzβ
          ((hEnd β hβ).2 x hx y hyβ hxy).2 ((hEnd β hβ).2 y hy z hzβ hyz).2)
      · obtain ⟨β₁, hβ₁, hx₁⟩ := (mem_lStage_limit h0 hns).mp hx
        obtain ⟨β₂, hβ₂, hy₂⟩ := (mem_lStage_limit h0 hns).mp hy
        let β := max β₁ β₂
        have hβ : β < α := max_lt hβ₁ hβ₂
        have hxβ : x ∈ lStage β := lStage_mono (le_max_left _ _) hx₁
        have hyβ : y ∈ lStage β := lStage_mono (le_max_right _ _) hy₂
        rcases (ih β hβ).1.2.2.2.1 x hxβ y hyβ with hlt | heq | hgt
        · exact Or.inl ((hEnd β hβ).1 _ hlt)
        · exact Or.inr (Or.inl heq)
        · exact Or.inr (Or.inr ((hEnd β hβ).1 _ hgt))
      · refine ⟨fun x => ?_⟩
        obtain ⟨β, hβ, hxβ⟩ := (mem_lStage_limit h0 hns).mp x.property
        have hAcc : ∀ a : { z : ZFSet.{u} // z ∈ lStage β },
            ∀ u : { z : ZFSet.{u} // z ∈ lStage α }, u.val = a.val →
              Acc (fun p q : { z : ZFSet.{u} // z ∈ lStage α } =>
                ZFSet.pair p.val q.val ∈ lOrder α) u := by
          intro a
          refine WellFounded.induction
            (C := fun a : { z : ZFSet.{u} // z ∈ lStage β } =>
              ∀ u : { z : ZFSet.{u} // z ∈ lStage α }, u.val = a.val →
                Acc (fun p q : { z : ZFSet.{u} // z ∈ lStage α } =>
                  ZFSet.pair p.val q.val ∈ lOrder α) u)
            (ih β hβ).1.2.2.2.2 a fun a iha u hua => ?_
          refine Acc.intro u fun v hvu => ?_
          have ⟨hvβ, hvuβ⟩ := (hEnd β hβ).2 v.val v.property a.val a.property (hua ▸ hvu)
          exact iha ⟨v.val, hvβ⟩ hvuβ v rfl
        exact hAcc ⟨x.val, hxβ⟩ x rfl

theorem isStrictWellOrder_lOrder (α : Ordinal.{u}) :
    IsStrictWellOrder (lStage α) (lOrder α) :=
  (lOrder_props α).1

theorem lOrder_end_extension {β α : Ordinal.{u}} (h : β < α) :
    (∀ p ∈ lOrder β, p ∈ lOrder α) ∧
    ∀ x ∈ lStage α, ∀ y ∈ lStage β, ZFSet.pair x y ∈ lOrder α →
      x ∈ lStage β ∧ ZFSet.pair x y ∈ lOrder β :=
  (lOrder_props α).2 β h

end TopologyByExample.Forcing
