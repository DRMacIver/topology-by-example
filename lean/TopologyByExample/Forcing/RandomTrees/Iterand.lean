/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Stage
public import TopologyByExample.Forcing.Miller.Stage
public import TopologyByExample.Forcing.ProperIteration.Alternate
import all TopologyByExample.Forcing.Examples.LaverModel

/-!
# The iterand of the poset for all good ideals

We define the names for the poset for all good ideals in the form required by countable support
iterations. The evaluation of the iterand in `M[G]` is the poset for all good ideals of `M[G]` if
`ω₁` is preserved.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel PPointLimit TreePoset

/-- The poset for all good ideals if `w` is `ω₁`, and otherwise the poset with one condition. -/
def IdealOrderAt (V : Set ZFSet.{u}) [TransitiveModel V] (w x y : ZFSet.{u}) : Prop :=
  (w = aleph1In V ∧ (idealPoset V).Le x y) ∨
    (w ≠ aleph1In V ∧ x = ZFSet.pair ∅ ∅ ∧ y = ZFSet.pair ∅ ∅)

/-- The order of the iterand is uniformly definable. -/
theorem uniform_idealOrderAt : Uniform.{u} fun V _ ρ ↦ IdealOrderAt V (ρ 2) (ρ 0) (ρ 1) := by
  have h1 : Uniform.{u} fun V _ ρ ↦ ρ 2 = aleph1In V := uniform_aleph1.reindex fun _ ↦ 2
  have he (i : ℕ) : Uniform.{u} fun _ _ ρ ↦ ρ i = ZFSet.pair ∅ ∅ := by
    refine (Uniform.bounded (PureDelta0.bex_pair i ((PureDelta0.isEmpty 1).and
      (PureDelta0.isEmpty 0)))).of_iff fun _ _ ρ _ ↦ ⟨?_, fun h ↦ ⟨∅, ∅, h, rfl, rfl⟩⟩
    rintro ⟨x, y, h, hx, hy⟩
    exact h.trans (congrArg₂ _ hx hy)
  exact (h1.and uniform_idealLe).or (h1.not.and ((he 0).and (he 1)))

/-- The set of conditions of `idealOrderPoset` is in the model. -/
theorem sep_idealConds_mem (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) :
    ZFSet.sep (fun x ↦ IdealOrderAt V w x x) (idealConds V) ∈ V := by
  by_cases h : w = aleph1In V
  · have he : ZFSet.sep (fun x ↦ IdealOrderAt V w x x) (idealConds V) = idealConds V :=
      ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_sep]
      exact ⟨fun hx ↦ hx.1, fun hx ↦ ⟨hx, .inl ⟨h, (idealPoset V).le_refl _ hx⟩⟩⟩
    rw [he]
    exact idealConds_mem
  · have he : ZFSet.sep (fun x ↦ IdealOrderAt V w x x) (idealConds V) = {ZFSet.pair ∅ ∅} :=
      ZFSet.ext fun x ↦ by
        rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        constructor
        · rintro ⟨-, ⟨hw, -⟩ | ⟨-, hx, -⟩⟩
          exacts [(h hw).elim, hx]
        · rintro rfl
          exact ⟨one_mem_idealConds, .inr ⟨h, rfl, rfl⟩⟩
    rw [he]
    exact singleton_mem (trans idealConds_mem one_mem_idealConds)

/-- The order of `idealOrderPoset` is in the model. -/
theorem sep_idealLe_mem (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) :
    ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ IdealOrderAt V w x y) (idealPoset V).le ∈ V := by
  by_cases h : w = aleph1In V
  · have he : ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ IdealOrderAt V w x y)
        (idealPoset V).le = (idealPoset V).le := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_sep]
      refine ⟨fun hx ↦ hx.1, fun hx ↦ ⟨hx, ?_⟩⟩
      obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp ((idealPoset V).le_subset hx)
      exact ⟨a, b, rfl, .inl ⟨h, hx⟩⟩
    rw [he]
    exact (idealPoset V).le_mem
  · have h1 : ZFSet.pair ∅ ∅ ∈ V := trans idealConds_mem one_mem_idealConds
    have he : ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ IdealOrderAt V w x y)
        (idealPoset V).le = {ZFSet.pair (ZFSet.pair ∅ ∅) (ZFSet.pair ∅ ∅)} := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_sep, ZFSet.mem_singleton]
      constructor
      · rintro ⟨-, _, _, rfl, ⟨hw, -⟩ | ⟨-, rfl, rfl⟩⟩
        exacts [(h hw).elim, rfl]
      · rintro rfl
        exact ⟨(idealPoset V).le_refl _ one_mem_idealConds, _, _, rfl, .inr ⟨h, rfl, rfl⟩⟩
    rw [he]
    exact singleton_mem (pair_mem h1 h1)

/-- The poset with order `IdealOrderAt`. -/
def idealOrderPoset (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) : ForcingPoset V where
  P := ZFSet.sep (fun x ↦ IdealOrderAt V w x x) (idealConds V)
  le := ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ IdealOrderAt V w x y) (idealPoset V).le
  one := ZFSet.pair ∅ ∅
  P_mem := sep_idealConds_mem V w
  le_mem := sep_idealLe_mem V w
  one_mem := trans idealConds_mem one_mem_idealConds
  one_mem_P := ZFSet.mem_sep.mpr ⟨one_mem_idealConds, by
    by_cases h : w = aleph1In V
    exacts [.inl ⟨h, (idealPoset V).le_refl _ one_mem_idealConds⟩, .inr ⟨h, rfl, rfl⟩]⟩
  le_subset := fun z hz ↦ by
    obtain ⟨hz, a, b, rfl, h⟩ := ZFSet.mem_sep.mp hz
    have hm := ZFSet.pair_mem_prod.mp ((idealPoset V).le_subset hz)
    refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hm.1, ?_⟩, ZFSet.mem_sep.mpr ⟨hm.2, ?_⟩⟩
    · exact h.imp (fun h ↦ ⟨h.1, (idealPoset V).le_refl _ hm.1⟩) fun h ↦ ⟨h.1, h.2.1, h.2.1⟩
    · exact h.imp (fun h ↦ ⟨h.1, (idealPoset V).le_refl _ hm.2⟩) fun h ↦ ⟨h.1, h.2.2, h.2.2⟩
  le_refl := fun p hp ↦ by
    obtain ⟨hp, h⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨(idealPoset V).le_refl _ hp, _, _, rfl, h⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨h₁, _, _, he, h₂⟩ := ZFSet.mem_sep.mp h
    obtain ⟨h₃, _, _, he', h₄⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    have ht := (idealPoset V).le_trans h₁ h₃
    refine ZFSet.mem_sep.mpr ⟨ht, _, _, rfl, ?_⟩
    rcases h₂ with ⟨hw, -⟩ | ⟨hw, hp, -⟩
    · exact .inl ⟨hw, ht⟩
    · rcases h₄ with ⟨hw', -⟩ | ⟨-, -, hr⟩
      exacts [(hw hw').elim, .inr ⟨hw, hp, hr⟩]
  le_one := fun p hp ↦ by
    obtain ⟨hp, h⟩ := ZFSet.mem_sep.mp hp
    refine ZFSet.mem_sep.mpr ⟨(idealPoset V).le_one _ hp, _, _, rfl, ?_⟩
    exact h.imp (fun h ↦ ⟨h.1, (idealPoset V).le_one _ hp⟩) fun h ↦ ⟨h.1, h.2.1, rfl⟩

/-- The conditions of `idealOrderPoset`. -/
theorem idealOrderPoset_P (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) :
    (idealOrderPoset V w).P = ZFSet.sep (fun x ↦ IdealOrderAt V w x x) (idealConds V) := rfl

/-- The order of `idealOrderPoset` as a set. -/
theorem idealOrderPoset_le (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) :
    (idealOrderPoset V w).le = ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ IdealOrderAt V w x y)
      (idealPoset V).le := rfl

/-- The order of `idealOrderPoset` is `IdealOrderAt`. -/
theorem idealOrderPoset_le_iff {V : Set ZFSet.{u}} [TransitiveModel V] {w x y : ZFSet.{u}} :
    (idealOrderPoset V w).Le x y ↔ IdealOrderAt V w x y := by
  rw [ForcingPoset.Le, idealOrderPoset_le, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, _, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · intro h
    refine ⟨?_, _, _, rfl, h⟩
    rcases h with ⟨-, h⟩ | ⟨-, rfl, rfl⟩
    exacts [h, (idealPoset V).le_refl _ one_mem_idealConds]

/-- Two posets with the same order and largest element are equal. -/
theorem poset_ext {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ForcingPoset V}
    (hP : A.P = B.P) (hl : A.le = B.le) (ho : A.one = B.one) : A = B := by
  cases A
  cases B
  simp only at hP hl ho
  subst hP hl ho
  rfl

/-- For the correct value of `ω₁`, `idealOrderPoset` is the poset for all good ideals. -/
theorem idealOrderPoset_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] :
    idealOrderPoset V (aleph1In V) = idealPoset V := by
  refine poset_ext (ZFSet.ext fun x ↦ ?_) (ZFSet.ext fun z ↦ ?_) rfl
  · rw [idealOrderPoset_P, ZFSet.mem_sep]
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, .inl ⟨rfl, (idealPoset V).le_refl _ h⟩⟩⟩
  · rw [idealOrderPoset_le, ZFSet.mem_sep]
    refine ⟨fun h ↦ h.1, fun h ↦ ⟨h, ?_⟩⟩
    obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp ((idealPoset V).le_subset h)
    exact ⟨a, b, rfl, .inl ⟨rfl, h⟩⟩

/-! ### Names for the iterand -/

section Names

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The names occurring in the statement `σ ≤ τ`. -/
def idealEnv (σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | _ => check ∅ (aleph1In M)

/-- The condition `p` forces `σ ≤ τ` in the iterand. -/
def ForcesIdealLe (P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le (Classical.choose uniform_idealOrderAt.{u}) p (idealEnv M σ τ)

variable {M} in
/-- Forcing `σ ≤ τ` is definable, with the forcing as a variable. -/
theorem definable_forcesIdealLe (P le p σ τ : ℕ) :
    DefinablePred M (fun ρ ↦ ForcesIdealLe M (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ)) := by
  have h := DefinablePred.uniformForces (M := M) (Classical.choose uniform_idealOrderAt.{u})
    (P + 1) (le + 1) (p + 1) (fun | 0 => σ + 1 | 1 => τ + 1 | _ => 0)
  refine (h.spec (check_mem (empty_mem M) aleph1In_mem)).of_iff fun ρ _ ↦ ?_
  unfold ForcesIdealLe
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | _ <;> rfl

/-- A name for the conditions of the iterand. -/
def idealQP (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ ForcesIdealLe M P le p τ τ) (idealPool M P) P

/-- A name for the order of the iterand. -/
def idealQle (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ idealPool M P, ∃ τ ∈ idealPool M P,
    z = opairName ∅ σ τ ∧ ForcesIdealLe M P le p σ τ) (pairN (idealPool M P) (idealPool M P)) P

variable {M} {P le : ZFSet.{u}}

/-- The name of the conditions is in the model. -/
theorem idealQP_mem (hP : P ∈ M) (hl : le ∈ M) : idealQP M P le ∈ M := by
  refine pairSep_mem ?_ (idealPool_mem hP) hP
  exact (((definable_forcesIdealLe 0 1 3 2 2).spec hP).spec hl).of_iff fun _ _ ↦ Iff.rfl

/-- The name of the order is in the model. -/
theorem idealQle_mem (hP : P ∈ M) (hl : le ∈ M) : idealQle M P le ∈ M := by
  have hb := idealPool_mem hP
  refine pairSep_mem ?_ (pairN_mem hb hb) hP
  exact (DefinablePred.bex_const trans hb (DefinablePred.bex_const trans hb
    (((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).and
      (((definable_forcesIdealLe 0 1 5 3 2).spec hP).spec hl)))).of_iff fun _ _ ↦ Iff.rfl

/-- The elements of the name of the order. -/
theorem mem_idealQle {z : ZFSet.{u}} :
    z ∈ idealQle M P le ↔ ∃ σ ∈ idealPool M P, ∃ τ ∈ idealPool M P,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ ForcesIdealLe M P le p σ τ := by
  rw [idealQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, mem_pairN.mpr ⟨σ, hσ, τ, hτ, rfl⟩, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩

/-- The name of the conditions is definable from the forcing. -/
theorem definable_idealQP : DefinablePred M (fun ρ ↦ ρ 2 = idealQP M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem idealQP_mem
  have hb := (definable_idealPool (M := M)).reindex (fun | 0 => 2 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 3
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (definable_forcesIdealLe 4 5 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, idealQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, idealPool_mem (hρ 1), rfl, h⟩⟩

/-- The name of the order is definable from the forcing. -/
theorem definable_idealQle : DefinablePred M (fun ρ ↦ ρ 2 = idealQle M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem idealQle_mem
  have hb := (definable_idealPool (M := M)).reindex (fun | 0 => 2 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 4 ((DefinablePred.pairOpairName 4 2 1 0).and
      (definable_forcesIdealLe 5 6 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [mem_idealQle]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, idealPool_mem (hρ 1), rfl, h⟩⟩

end Names

/-! ### Evaluation -/

section Eval

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)

include ho

/-- `idealQP` is a name. -/
theorem isName_idealQP : IsName P.P (idealQP M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_idealPool P.P_mem (ho ▸ P.one_mem_P) hτ⟩

/-- `idealQle` is a name. -/
theorem isName_idealQle : IsName P.P (idealQle M.carrier P.P P.le) := by
  have h0 := ho ▸ P.one_mem_P
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := mem_idealQle.mp hz
  exact ⟨_, p, rfl, hp, isName_opairName h0 (isName_idealPool P.P_mem h0 hs)
    (isName_idealPool P.P_mem h0 ht)⟩

/-- Every name for a condition of the iterand is equivalent to one in the pool. -/
theorem exists_idealPool {σ : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) :
    ∃ τ ∈ idealPool M.carrier P.P, ∀ G (hG : IsGeneric P G),
      val G σ ∈ (idealOrderPoset (M.extend P hG).carrier (aleph1In M.carrier)).P →
        val G τ = val G σ := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hfst : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a F, ρ 1 = ZFSet.pair a F ∧ ρ 0 ∈ a) :=
    .bex_pair 1 (PureDelta0.mem 2 1)
  have hsnd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a F, ρ 1 = ZFSet.pair a F ∧ ρ 0 ∈ F) :=
    .bex_pair 1 (PureDelta0.mem 2 0)
  obtain ⟨τ₁, hτ₁, hv₁⟩ := exists_powN M P hfst (pointN_mem P.P_mem)
    (fun _ ↦ isName_pointN P.P_mem h0P) hσ hσn
  obtain ⟨τ₂, hτ₂, hv₂⟩ := exists_powN M P hsnd (promiseN_mem P.P_mem)
    (fun _ ↦ isName_promiseN P.P_mem h0P) hσ hσn
  refine ⟨_, mem_pairN.mpr ⟨τ₁, hτ₁, τ₂, hτ₂, rfl⟩, fun G hG hm ↦ ?_⟩
  rw [idealOrderPoset_P, ZFSet.mem_sep] at hm
  obtain ⟨hc, hor⟩ := hm
  obtain ⟨a, F, he⟩ := exists_of_mem_idealConds hc
  have hsub : (∀ x ∈ a, ∃ ρ ∈ pointN M.carrier P.P, val G ρ = x) ∧
      ∀ x ∈ F, ∃ ρ ∈ promiseN M.carrier P.P, val G ρ = x := by
    rcases hor with ⟨h1, -⟩ | ⟨-, h, -⟩
    · obtain ⟨⟨-, ha, -⟩, ⟨-, hF, -⟩, -⟩ := mem_idealConds.mp (he ▸ hc)
      exact ⟨fun x hx ↦ covers_pointN M ho hG h1.symm x (ha hx),
        fun x hx ↦ covers_promiseN M ho hG h1.symm x (hF hx)⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans h)
      exact ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  rw [val_opairName (ho ▸ hG.one_mem), he]
  congr 1
  · ext x
    rw [hv₁ G hG]
    constructor
    · rintro ⟨_, _, _, _, _, h, hx⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans h)
      exact hx
    · intro hx
      obtain ⟨ρ, hρ, h⟩ := hsub.1 x hx
      exact ⟨ρ, hρ, h, a, F, he, hx⟩
  · ext x
    rw [hv₂ G hG]
    constructor
    · rintro ⟨_, _, _, _, _, h, hx⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans h)
      exact hx
    · intro hx
      obtain ⟨ρ, hρ, h⟩ := hsub.2 x hx
      exact ⟨ρ, hρ, h, a, F, he, hx⟩

variable {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include hG

/-- The truth lemma for the order between names in the pool. -/
theorem forcesIdealLe_iff {σ τ : ZFSet.{u}} (hσ : σ ∈ idealPool M.carrier P.P)
    (hτ : τ ∈ idealPool M.carrier P.P) : (∃ p ∈ G, ForcesIdealLe M.carrier P.P P.le p σ τ) ↔
      (idealOrderPoset (M.extend P hG).carrier (aleph1In M.carrier)).Le (val G σ) (val G τ) := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hB := idealPool_mem (M := M.carrier) P.P_mem
  have hρ (i) : idealEnv M.carrier σ τ i ∈ M.carrier := by
    rcases i with _ | _ | _
    exacts [trans hB hσ, trans hB hτ, check_mem (empty_mem _) aleph1In_mem]
  have hn (i) : IsName P.P (idealEnv M.carrier σ τ i) := by
    rcases i with _ | _ | _
    exacts [isName_idealPool P.P_mem h0P hσ, isName_idealPool P.P_mem h0P hτ, isName_check h0P _]
  have ht := truth_lemma hG (Classical.choose uniform_idealOrderAt.{u}) hρ hn
  have hr := (Classical.choose_spec uniform_idealOrderAt.{u}) (M.extend P hG).carrier
    (val G ∘ idealEnv M.carrier σ τ) fun i ↦ ⟨_, hρ i, hn i, rfl⟩
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans (hr.trans ?_))
  rw [idealOrderPoset_le_iff]
  change IdealOrderAt _ (val G (check ∅ (aleph1In M.carrier))) _ _ ↔ _
  rw [val_check (ho ▸ hG.one_mem)]
  rfl

/-- Every condition of the evaluated iterand has a name in the pool. -/
theorem exists_idealName {x : ZFSet.{u}}
    (hx : x ∈ (idealOrderPoset (M.extend P hG).carrier (aleph1In M.carrier)).P) :
    ∃ τ ∈ idealPool M.carrier P.P, val G τ = x := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := trans (idealOrderPoset _ _).P_mem hx
  obtain ⟨τ, hτ, h⟩ := exists_idealPool M P ho hσ hσn
  exact ⟨τ, hτ, h G hG hx⟩

/-- The value of the name of the conditions. -/
theorem val_idealQP : val G (idealQP M.carrier P.P P.le) =
    (idealOrderPoset (M.extend P hG).carrier (aleph1In M.carrier)).P := by
  ext x
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨hτ, -, hf⟩ := pair_mem_sep.mp hp
    exact ((forcesIdealLe_iff M P ho hG hτ hτ).mp ⟨p, hg, hf⟩).mem_left
  · intro h
    obtain ⟨τ, hτ, rfl⟩ := exists_idealName M P ho hG h
    obtain ⟨p, hg, hf⟩ := (forcesIdealLe_iff M P ho hG hτ hτ).mpr (.refl h)
    exact ⟨τ, p, pair_mem_sep.mpr ⟨hτ, hG.subset hg, hf⟩, hg, rfl⟩

/-- The value of the name of the order. -/
theorem val_idealQle : val G (idealQle M.carrier P.P P.le) =
    (idealOrderPoset (M.extend P hG).carrier (aleph1In M.carrier)).le := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := mem_idealQle.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (forcesIdealLe_iff M P ho hG hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((idealOrderPoset _ _).le_subset hz)
    obtain ⟨σ, hs, rfl⟩ := exists_idealName M P ho hG hx
    obtain ⟨τ, ht, rfl⟩ := exists_idealName M P ho hG hy
    obtain ⟨p, hg, hf⟩ := (forcesIdealLe_iff M P ho hG hs ht).mpr hz
    exact ⟨_, p, mem_idealQle.mpr ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg,
      val_opairName he⟩

end Eval

/-- A name for the largest condition. -/
def idealOne : ZFSet.{u} := opairName ∅ ∅ ∅

/-- The name of the largest condition is in the model. -/
theorem idealOne_mem {M : Set ZFSet.{u}} [TransitiveModel M] : idealOne.{u} ∈ M :=
  opairName_mem (empty_mem M) (empty_mem M) (empty_mem M)

/-- The name of the largest condition is in the pool. -/
theorem idealOne_mem_idealPool {M : Set ZFSet.{u}} [TransitiveModel M] {P : ZFSet.{u}}
    (hP : P ∈ M) : idealOne.{u} ∈ idealPool M P :=
  mem_pairN.mpr ⟨∅, (mem_powN hP (pointN_mem hP)).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩, ∅,
    (mem_powN hP (promiseN_mem hP)).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩, rfl⟩

/-- The value of the name of the largest condition. -/
theorem val_idealOne {G : Set ZFSet.{u}} (h0 : ∅ ∈ G) :
    val G idealOne.{u} = ZFSet.pair ∅ ∅ := by
  have he : val G (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ by
    obtain ⟨_, _, h, -⟩ := mem_val.mp hx
    exact ZFSet.notMem_empty _ h
  rw [idealOne, val_opairName h0, he]

/-- **The iterand.** The poset for all good ideals of the extension by `P`, in the form
needed in a countable support iteration. -/
def idealForced (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅) :
    ForcedPosetData M P where
  B := idealPool M.carrier P.P
  qP := idealQP M.carrier P.P P.le
  qLe := idealQle M.carrier P.P P.le
  qOne := idealOne
  B_mem := idealPool_mem P.P_mem
  Q_P_mem := idealQP_mem P.P_mem P.le_mem
  Q_le_mem := idealQle_mem P.P_mem P.le_mem
  Q_one_mem := idealOne_mem
  B_names := fun _ ↦ isName_idealPool P.P_mem (ho ▸ P.one_mem_P)
  Q_P_name := isName_idealQP M P ho
  Q_le_name := isName_idealQle M P ho
  Q_one_name := isName_idealPool P.P_mem (ho ▸ P.one_mem_P) (idealOne_mem_idealPool P.P_mem)
  Q_one_mem_B := idealOne_mem_idealPool P.P_mem
  evalPoset := fun {_} hG ↦ ⟨idealOrderPoset (M.extend P hG).carrier (aleph1In M.carrier),
    (val_idealQP M P ho hG).symm, (val_idealQle M P ho hG).symm,
    (val_idealOne (ho ▸ hG.one_mem)).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_idealPool M P ho hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr (trans (idealPool_mem P.P_mem) ht) hs
      (isName_idealPool P.P_mem (ho ▸ P.one_mem_P) ht) hsn).mpr fun G hG hg ↦ hval G hG ?_⟩
    have hm := (truth_mem hG hs (idealQP_mem P.P_mem P.le_mem) hsn
      (isName_idealQP M P ho)).mpr ⟨r, hg, hf⟩
    rwa [val_idealQP M P ho hG] at hm

/-- An iterand with the names defined here is the poset for all good ideals of the
extension, provided that the extension has the same `ω₁`. -/
theorem eval_eq_idealPoset {M : CTM.{u}} {P : ForcingPoset M.carrier} (ho : P.one = ∅)
    (Q : ForcedPosetData M P) (hQP : Q.qP = idealQP M.carrier P.P P.le)
    (hQle : Q.qLe = idealQle M.carrier P.P P.le) (hQo : Q.qOne = idealOne)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    Q.eval hG = idealPoset (M.extend P hG).carrier := by
  rw [← idealOrderPoset_aleph1, h1]
  refine poset_ext ?_ ?_ ?_
  · rw [Q.eval_P hG, hQP, val_idealQP M P ho hG]
  · rw [Q.eval_le hG, hQle, val_idealQle M P ho hG]
  · rw [Q.eval_one hG, hQo, val_idealOne (ho ▸ hG.one_mem)]
    rfl

/-- The countable support iteration of the poset for all good ideals, of any length in the model. An
iteration which mixes this poset with others can use the same operations at its own stages. -/
def idealSpec (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    CSIterSpec M κ where
  κ_mem := hκ
  κ_ord := ho
  stageB := fun _ P _ ↦ idealPool M.carrier P
  stageQP := fun _ ↦ idealQP M.carrier
  stageQle := fun _ ↦ idealQle M.carrier
  stageQone := fun _ _ _ ↦ idealOne
  stageB_mem := fun _ _ _ _ hP _ ↦ idealPool_mem hP
  stageQP_mem := fun _ _ _ _ ↦ idealQP_mem
  stageQle_mem := fun _ _ _ _ ↦ idealQle_mem
  stageQone_mem := fun _ _ _ _ _ _ ↦ idealOne_mem
  stageB_def := (definable_idealPool (M := M.carrier)).reindex (fun | 0 => 1 | _ => 3)
  stageQP_def := (definable_idealQP (M := M.carrier)).reindex (· + 1)
  stageQle_def := (definable_idealQle (M := M.carrier)).reindex (· + 1)
  stage_forced := fun _ _ P ho ↦ ⟨idealForced M P ho, rfl, rfl, rfl, rfl⟩

end TopologyByExample.Forcing.RandomTrees
