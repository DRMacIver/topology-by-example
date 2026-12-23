/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Stage
public import TopologyByExample.Forcing.Miller.Stage
import all TopologyByExample.Forcing.Examples.LaverModel

/-!
# The iterand of the tree poset

We define the names for the tree poset in the form required by countable support iterations. The
evaluation of the iterand in `M[G]` is the tree poset of `M[G]` if `ω₁` is preserved.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit

/-- The tree poset if `w` is `ω₁`, and otherwise the poset with one condition. -/
def OrderAt (V : Set ZFSet.{u}) [TransitiveModel V] (w x y : ZFSet.{u}) : Prop :=
  (w = aleph1In V ∧ (treePoset V).Le x y) ∨
    (w ≠ aleph1In V ∧ x = ZFSet.pair ∅ ∅ ∧ y = ZFSet.pair ∅ ∅)

/-- The order of the iterand is uniformly definable. -/
theorem uniform_orderAt : Uniform.{u} fun V _ ρ ↦ OrderAt V (ρ 2) (ρ 0) (ρ 1) := by
  have h1 : Uniform.{u} fun V _ ρ ↦ ρ 2 = aleph1In V := uniform_aleph1.reindex fun _ ↦ 2
  have he (i : ℕ) : Uniform.{u} fun _ _ ρ ↦ ρ i = ZFSet.pair ∅ ∅ := by
    refine (Uniform.bounded (PureDelta0.bex_pair i ((PureDelta0.isEmpty 1).and
      (PureDelta0.isEmpty 0)))).of_iff fun _ _ ρ _ ↦ ⟨?_, fun h ↦ ⟨∅, ∅, h, rfl, rfl⟩⟩
    rintro ⟨x, y, h, hx, hy⟩
    exact h.trans (congrArg₂ _ hx hy)
  exact (h1.and uniform_le).or (h1.not.and ((he 0).and (he 1)))

/-- The set of conditions of `orderPoset` is in the model. -/
theorem sep_conds_mem (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) :
    ZFSet.sep (fun x ↦ OrderAt V w x x) (conds V) ∈ V := by
  by_cases h : w = aleph1In V
  · have he : ZFSet.sep (fun x ↦ OrderAt V w x x) (conds V) = conds V := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_sep]
      exact ⟨fun hx ↦ hx.1, fun hx ↦ ⟨hx, .inl ⟨h, (treePoset V).le_refl _ hx⟩⟩⟩
    rw [he]
    exact conds_mem
  · have he : ZFSet.sep (fun x ↦ OrderAt V w x x) (conds V) = {ZFSet.pair ∅ ∅} :=
      ZFSet.ext fun x ↦ by
        rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        constructor
        · rintro ⟨-, ⟨hw, -⟩ | ⟨-, hx, -⟩⟩
          exacts [(h hw).elim, hx]
        · rintro rfl
          exact ⟨one_mem_conds, .inr ⟨h, rfl, rfl⟩⟩
    rw [he]
    exact singleton_mem (trans conds_mem one_mem_conds)

/-- The order of `orderPoset` is in the model. -/
theorem sep_le_mem (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) :
    ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ OrderAt V w x y) (treePoset V).le ∈ V := by
  by_cases h : w = aleph1In V
  · have he : ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ OrderAt V w x y) (treePoset V).le =
        (treePoset V).le := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_sep]
      refine ⟨fun hx ↦ hx.1, fun hx ↦ ⟨hx, ?_⟩⟩
      obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp ((treePoset V).le_subset hx)
      exact ⟨a, b, rfl, .inl ⟨h, hx⟩⟩
    rw [he]
    exact (treePoset V).le_mem
  · have h1 : ZFSet.pair ∅ ∅ ∈ V := trans conds_mem one_mem_conds
    have he : ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ OrderAt V w x y) (treePoset V).le =
        {ZFSet.pair (ZFSet.pair ∅ ∅) (ZFSet.pair ∅ ∅)} := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_sep, ZFSet.mem_singleton]
      constructor
      · rintro ⟨-, _, _, rfl, ⟨hw, -⟩ | ⟨-, rfl, rfl⟩⟩
        exacts [(h hw).elim, rfl]
      · rintro rfl
        exact ⟨(treePoset V).le_refl _ one_mem_conds, _, _, rfl, .inr ⟨h, rfl, rfl⟩⟩
    rw [he]
    exact singleton_mem (pair_mem h1 h1)

/-- The poset with order `OrderAt`. -/
def orderPoset (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) : ForcingPoset V where
  P := ZFSet.sep (fun x ↦ OrderAt V w x x) (conds V)
  le := ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ OrderAt V w x y) (treePoset V).le
  one := ZFSet.pair ∅ ∅
  P_mem := sep_conds_mem V w
  le_mem := sep_le_mem V w
  one_mem := trans conds_mem one_mem_conds
  one_mem_P := ZFSet.mem_sep.mpr ⟨one_mem_conds, by
    by_cases h : w = aleph1In V
    exacts [.inl ⟨h, (treePoset V).le_refl _ one_mem_conds⟩, .inr ⟨h, rfl, rfl⟩]⟩
  le_subset := fun z hz ↦ by
    obtain ⟨hz, a, b, rfl, h⟩ := ZFSet.mem_sep.mp hz
    have hm := ZFSet.pair_mem_prod.mp ((treePoset V).le_subset hz)
    refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hm.1, ?_⟩, ZFSet.mem_sep.mpr ⟨hm.2, ?_⟩⟩
    · exact h.imp (fun h ↦ ⟨h.1, (treePoset V).le_refl _ hm.1⟩) fun h ↦ ⟨h.1, h.2.1, h.2.1⟩
    · exact h.imp (fun h ↦ ⟨h.1, (treePoset V).le_refl _ hm.2⟩) fun h ↦ ⟨h.1, h.2.2, h.2.2⟩
  le_refl := fun p hp ↦ by
    obtain ⟨hp, h⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨(treePoset V).le_refl _ hp, _, _, rfl, h⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨h₁, _, _, he, h₂⟩ := ZFSet.mem_sep.mp h
    obtain ⟨h₃, _, _, he', h₄⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    have ht := (treePoset V).le_trans h₁ h₃
    refine ZFSet.mem_sep.mpr ⟨ht, _, _, rfl, ?_⟩
    rcases h₂ with ⟨hw, -⟩ | ⟨hw, hp, -⟩
    · exact .inl ⟨hw, ht⟩
    · rcases h₄ with ⟨hw', -⟩ | ⟨-, -, hr⟩
      exacts [(hw hw').elim, .inr ⟨hw, hp, hr⟩]
  le_one := fun p hp ↦ by
    obtain ⟨hp, h⟩ := ZFSet.mem_sep.mp hp
    refine ZFSet.mem_sep.mpr ⟨(treePoset V).le_one _ hp, _, _, rfl, ?_⟩
    exact h.imp (fun h ↦ ⟨h.1, (treePoset V).le_one _ hp⟩) fun h ↦ ⟨h.1, h.2.1, rfl⟩

/-- The conditions of `orderPoset`. -/
theorem orderPoset_P (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) :
    (orderPoset V w).P = ZFSet.sep (fun x ↦ OrderAt V w x x) (conds V) := rfl

/-- The order of `orderPoset` as a set. -/
theorem orderPoset_le (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) :
    (orderPoset V w).le = ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ OrderAt V w x y)
      (treePoset V).le := rfl

/-- The order of `orderPoset` is `OrderAt`. -/
theorem orderPoset_le_iff {V : Set ZFSet.{u}} [TransitiveModel V] {w x y : ZFSet.{u}} :
    (orderPoset V w).Le x y ↔ OrderAt V w x y := by
  rw [ForcingPoset.Le, orderPoset_le, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, _, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · intro h
    refine ⟨?_, _, _, rfl, h⟩
    rcases h with ⟨-, h⟩ | ⟨-, rfl, rfl⟩
    exacts [h, (treePoset V).le_refl _ one_mem_conds]

/-- Two posets with the same order and largest element are equal. -/
private theorem poset_ext {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ForcingPoset V}
    (hP : A.P = B.P) (hl : A.le = B.le) (ho : A.one = B.one) : A = B := by
  cases A
  cases B
  simp only at hP hl ho
  subst hP hl ho
  rfl

/-- For the correct value of `ω₁`, `orderPoset` is the tree poset. -/
theorem orderPoset_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] :
    orderPoset V (aleph1In V) = treePoset V := by
  refine poset_ext (ZFSet.ext fun x ↦ ?_) (ZFSet.ext fun z ↦ ?_) rfl
  · rw [orderPoset_P, ZFSet.mem_sep]
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, .inl ⟨rfl, (treePoset V).le_refl _ h⟩⟩⟩
  · rw [orderPoset_le, ZFSet.mem_sep]
    refine ⟨fun h ↦ h.1, fun h ↦ ⟨h, ?_⟩⟩
    obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp ((treePoset V).le_subset h)
    exact ⟨a, b, rfl, .inl ⟨rfl, h⟩⟩

/-! ### Names for the iterand -/

section Names

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The names occurring in the statement `σ ≤ τ`. -/
def testEnv (σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | _ => check ∅ (aleph1In M)

/-- The condition `p` forces `σ ≤ τ` in the iterand. -/
def ForcesLe (P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le (Classical.choose uniform_orderAt.{u}) p (testEnv M σ τ)

variable {M} in
/-- Forcing `σ ≤ τ` is definable, with the forcing as a variable. -/
theorem definable_forcesLe (P le p σ τ : ℕ) :
    DefinablePred M (fun ρ ↦ ForcesLe M (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ)) := by
  have h := DefinablePred.uniformForces (M := M) (Classical.choose uniform_orderAt.{u}) (P + 1)
    (le + 1) (p + 1) (fun | 0 => σ + 1 | 1 => τ + 1 | _ => 0)
  refine (h.spec (check_mem (empty_mem M) aleph1In_mem)).of_iff fun ρ _ ↦ ?_
  unfold ForcesLe
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | _ <;> rfl

/-- A name for the conditions of the iterand. -/
def stageQP (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ ForcesLe M P le p τ τ) (pool M P) P

/-- A name for the order of the iterand. -/
def stageQle (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ pool M P, ∃ τ ∈ pool M P,
    z = opairName ∅ σ τ ∧ ForcesLe M P le p σ τ) (pairN (pool M P) (pool M P)) P

variable {M} {P le : ZFSet.{u}}

/-- The name of the conditions is in the model. -/
theorem stageQP_mem (hP : P ∈ M) (hl : le ∈ M) : stageQP M P le ∈ M := by
  refine pairSep_mem ?_ (pool_mem hP) hP
  exact (((definable_forcesLe 0 1 3 2 2).spec hP).spec hl).of_iff fun _ _ ↦ Iff.rfl

/-- The name of the order is in the model. -/
theorem stageQle_mem (hP : P ∈ M) (hl : le ∈ M) : stageQle M P le ∈ M := by
  have hb := pool_mem hP
  refine pairSep_mem ?_ (pairN_mem hb hb) hP
  exact (DefinablePred.bex_const trans hb (DefinablePred.bex_const trans hb
    (((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).and
      (((definable_forcesLe 0 1 5 3 2).spec hP).spec hl)))).of_iff fun _ _ ↦ Iff.rfl

/-- The elements of the name of the order. -/
theorem mem_stageQle {z : ZFSet.{u}} :
    z ∈ stageQle M P le ↔ ∃ σ ∈ pool M P, ∃ τ ∈ pool M P,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ ForcesLe M P le p σ τ := by
  rw [stageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, mem_pairN.mpr ⟨σ, hσ, τ, hτ, rfl⟩, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩

/-- The name of the conditions is definable from the forcing. -/
theorem definable_stageQP : DefinablePred M (fun ρ ↦ ρ 2 = stageQP M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem stageQP_mem
  have hb := (definable_pool (M := M)).reindex (fun | 0 => 2 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 3
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (definable_forcesLe 4 5 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, stageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, pool_mem (hρ 1), rfl, h⟩⟩

/-- The name of the order is definable from the forcing. -/
theorem definable_stageQle : DefinablePred M (fun ρ ↦ ρ 2 = stageQle M (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem stageQle_mem
  have hb := (definable_pool (M := M)).reindex (fun | 0 => 2 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 4 ((DefinablePred.pairOpairName 4 2 1 0).and
      (definable_forcesLe 5 6 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [mem_stageQle]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, pool_mem (hρ 1), rfl, h⟩⟩

end Names

/-! ### Evaluation -/

section Eval

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)

include ho

/-- `stageQP` is a name. -/
theorem isName_stageQP : IsName P.P (stageQP M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_pool P.P_mem (ho ▸ P.one_mem_P) hτ⟩

/-- `stageQle` is a name. -/
theorem isName_stageQle : IsName P.P (stageQle M.carrier P.P P.le) := by
  have h0 := ho ▸ P.one_mem_P
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := mem_stageQle.mp hz
  exact ⟨_, p, rfl, hp, isName_opairName h0 (isName_pool P.P_mem h0 hs)
    (isName_pool P.P_mem h0 ht)⟩

/-- Every name for a condition of the iterand is equivalent to one in the pool. -/
theorem exists_pool {σ : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) :
    ∃ τ ∈ pool M.carrier P.P, ∀ G (hG : IsGeneric P G),
      val G σ ∈ (orderPoset (M.extend P hG).carrier (aleph1In M.carrier)).P →
        val G τ = val G σ := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hfst : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a F, ρ 1 = ZFSet.pair a F ∧ ρ 0 ∈ a) :=
    .bex_pair 1 (PureDelta0.mem 2 1)
  have hsnd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a F, ρ 1 = ZFSet.pair a F ∧ ρ 0 ∈ F) :=
    .bex_pair 1 (PureDelta0.mem 2 0)
  obtain ⟨τ₁, hτ₁, hv₁⟩ := exists_powN M P hfst (nodeN_mem P.P_mem)
    (fun _ ↦ isName_nodeN P.P_mem h0P) hσ hσn
  obtain ⟨τ₂, hτ₂, hv₂⟩ := exists_powN M P hsnd (powN_mem P.P_mem (promN_mem P.P_mem))
    (fun _ ↦ isName_powN P.P_mem (promN_mem P.P_mem) fun _ ↦ isName_promN P.P_mem h0P) hσ hσn
  refine ⟨_, mem_pairN.mpr ⟨τ₁, hτ₁, τ₂, hτ₂, rfl⟩, fun G hG hm ↦ ?_⟩
  rw [orderPoset_P, ZFSet.mem_sep] at hm
  obtain ⟨hc, hor⟩ := hm
  obtain ⟨a, F, he⟩ := exists_of_mem_conds hc
  have hsub : (∀ x ∈ a, ∃ ρ ∈ nodeN M.carrier P.P, val G ρ = x) ∧
      ∀ x ∈ F, ∃ ρ ∈ powN M.carrier P.P (promN M.carrier P.P), val G ρ = x := by
    rcases hor with ⟨h1, -⟩ | ⟨-, h, -⟩
    · obtain ⟨⟨-, ha, -⟩, ⟨-, hF, -⟩, -⟩ := pair_mem_conds.mp (he ▸ hc)
      exact ⟨fun x hx ↦ covers_nodeN M ho hG h1.symm x (ha hx),
        fun x hx ↦ covers_proms M ho hG h1.symm x (hF hx)⟩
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
theorem forcesLe_iff {σ τ : ZFSet.{u}} (hσ : σ ∈ pool M.carrier P.P)
    (hτ : τ ∈ pool M.carrier P.P) : (∃ p ∈ G, ForcesLe M.carrier P.P P.le p σ τ) ↔
      (orderPoset (M.extend P hG).carrier (aleph1In M.carrier)).Le (val G σ) (val G τ) := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hB := pool_mem (M := M.carrier) P.P_mem
  have hρ (i) : testEnv M.carrier σ τ i ∈ M.carrier := by
    rcases i with _ | _ | _
    exacts [trans hB hσ, trans hB hτ, check_mem (empty_mem _) aleph1In_mem]
  have hn (i) : IsName P.P (testEnv M.carrier σ τ i) := by
    rcases i with _ | _ | _
    exacts [isName_pool P.P_mem h0P hσ, isName_pool P.P_mem h0P hτ, isName_check h0P _]
  have ht := truth_lemma hG (Classical.choose uniform_orderAt.{u}) hρ hn
  have hr := (Classical.choose_spec uniform_orderAt.{u}) (M.extend P hG).carrier
    (val G ∘ testEnv M.carrier σ τ) fun i ↦ ⟨_, hρ i, hn i, rfl⟩
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans (hr.trans ?_))
  rw [orderPoset_le_iff]
  change OrderAt _ (val G (check ∅ (aleph1In M.carrier))) _ _ ↔ _
  rw [val_check (ho ▸ hG.one_mem)]
  rfl

/-- Every condition of the evaluated iterand has a name in the pool. -/
theorem exists_name {x : ZFSet.{u}}
    (hx : x ∈ (orderPoset (M.extend P hG).carrier (aleph1In M.carrier)).P) :
    ∃ τ ∈ pool M.carrier P.P, val G τ = x := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := trans (orderPoset _ _).P_mem hx
  obtain ⟨τ, hτ, h⟩ := exists_pool M P ho hσ hσn
  exact ⟨τ, hτ, h G hG hx⟩

/-- The value of the name of the conditions. -/
theorem val_stageQP : val G (stageQP M.carrier P.P P.le) =
    (orderPoset (M.extend P hG).carrier (aleph1In M.carrier)).P := by
  ext x
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨hτ, -, hf⟩ := pair_mem_sep.mp hp
    exact ((forcesLe_iff M P ho hG hτ hτ).mp ⟨p, hg, hf⟩).mem_left
  · intro h
    obtain ⟨τ, hτ, rfl⟩ := exists_name M P ho hG h
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff M P ho hG hτ hτ).mpr (.refl h)
    exact ⟨τ, p, pair_mem_sep.mpr ⟨hτ, hG.subset hg, hf⟩, hg, rfl⟩

/-- The value of the name of the order. -/
theorem val_stageQle : val G (stageQle M.carrier P.P P.le) =
    (orderPoset (M.extend P hG).carrier (aleph1In M.carrier)).le := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := mem_stageQle.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (forcesLe_iff M P ho hG hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((orderPoset _ _).le_subset hz)
    obtain ⟨σ, hs, rfl⟩ := exists_name M P ho hG hx
    obtain ⟨τ, ht, rfl⟩ := exists_name M P ho hG hy
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff M P ho hG hs ht).mpr hz
    exact ⟨_, p, mem_stageQle.mpr ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg,
      val_opairName he⟩

end Eval

/-- A name for the largest condition. -/
def stageOne : ZFSet.{u} := opairName ∅ ∅ ∅

/-- The name of the largest condition is in the model. -/
theorem stageOne_mem {M : Set ZFSet.{u}} [TransitiveModel M] : stageOne.{u} ∈ M :=
  opairName_mem (empty_mem M) (empty_mem M) (empty_mem M)

/-- The name of the largest condition is in the pool. -/
theorem stageOne_mem_pool {M : Set ZFSet.{u}} [TransitiveModel M] {P : ZFSet.{u}} (hP : P ∈ M) :
    stageOne.{u} ∈ pool M P :=
  mem_pairN.mpr ⟨∅, (mem_powN hP (nodeN_mem hP)).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩, ∅,
    (mem_powN hP (powN_mem hP (promN_mem hP))).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩, rfl⟩

/-- The value of the name of the largest condition. -/
theorem val_stageOne {G : Set ZFSet.{u}} (h0 : ∅ ∈ G) :
    val G stageOne.{u} = ZFSet.pair ∅ ∅ := by
  have he : val G (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ by
    obtain ⟨_, _, h, -⟩ := mem_val.mp hx
    exact ZFSet.notMem_empty _ h
  rw [stageOne, val_opairName h0, he]

/-- **The iterand.** The tree poset of the extension by `P`, in the form needed in a countable
support iteration. -/
def treeForced (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅) :
    ForcedPosetData M P where
  B := pool M.carrier P.P
  qP := stageQP M.carrier P.P P.le
  qLe := stageQle M.carrier P.P P.le
  qOne := stageOne
  B_mem := pool_mem P.P_mem
  Q_P_mem := stageQP_mem P.P_mem P.le_mem
  Q_le_mem := stageQle_mem P.P_mem P.le_mem
  Q_one_mem := stageOne_mem
  B_names := fun _ ↦ isName_pool P.P_mem (ho ▸ P.one_mem_P)
  Q_P_name := isName_stageQP M P ho
  Q_le_name := isName_stageQle M P ho
  Q_one_name := isName_pool P.P_mem (ho ▸ P.one_mem_P) (stageOne_mem_pool P.P_mem)
  Q_one_mem_B := stageOne_mem_pool P.P_mem
  evalPoset := fun {_} hG ↦ ⟨orderPoset (M.extend P hG).carrier (aleph1In M.carrier),
    (val_stageQP M P ho hG).symm, (val_stageQle M P ho hG).symm,
    (val_stageOne (ho ▸ hG.one_mem)).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_pool M P ho hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr (trans (pool_mem P.P_mem) ht) hs
      (isName_pool P.P_mem (ho ▸ P.one_mem_P) ht) hsn).mpr fun G hG hg ↦ hval G hG ?_⟩
    have hm := (truth_mem hG hs (stageQP_mem P.P_mem P.le_mem) hsn
      (isName_stageQP M P ho)).mpr ⟨r, hg, hf⟩
    rwa [val_stageQP M P ho hG] at hm

/-- An iterand with the names defined here is the tree poset of the extension, provided that the
extension has the same `ω₁`. -/
theorem eval_eq_treePoset {M : CTM.{u}} {P : ForcingPoset M.carrier} (ho : P.one = ∅)
    (Q : ForcedPosetData M P) (hQP : Q.qP = stageQP M.carrier P.P P.le)
    (hQle : Q.qLe = stageQle M.carrier P.P P.le) (hQo : Q.qOne = stageOne)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    Q.eval hG = treePoset (M.extend P hG).carrier := by
  rw [← orderPoset_aleph1, h1]
  refine poset_ext ?_ ?_ ?_
  · rw [Q.eval_P hG, hQP, val_stageQP M P ho hG]
  · rw [Q.eval_le hG, hQle, val_stageQle M P ho hG]
  · rw [Q.eval_one hG, hQo, val_stageOne (ho ▸ hG.one_mem)]
    rfl

/-- The countable support iteration of the tree poset, of any length in the model. An iteration
which mixes this poset with others can use the same operations at its own stages. -/
def iterSpec (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    CSIterSpec M κ where
  κ_mem := hκ
  κ_ord := ho
  stageB := fun _ P _ ↦ pool M.carrier P
  stageQP := fun _ ↦ stageQP M.carrier
  stageQle := fun _ ↦ stageQle M.carrier
  stageQone := fun _ _ _ ↦ stageOne
  stageB_mem := fun _ _ _ _ hP _ ↦ pool_mem hP
  stageQP_mem := fun _ _ _ _ ↦ stageQP_mem
  stageQle_mem := fun _ _ _ _ ↦ stageQle_mem
  stageQone_mem := fun _ _ _ _ _ _ ↦ stageOne_mem
  stageB_def := (definable_pool (M := M.carrier)).reindex (fun | 0 => 1 | _ => 3)
  stageQP_def := (definable_stageQP (M := M.carrier)).reindex (· + 1)
  stageQle_def := (definable_stageQle (M := M.carrier)).reindex (· + 1)
  stage_forced := fun _ _ P ho ↦ ⟨treeForced M P ho, rfl, rfl, rfl, rfl⟩

end TopologyByExample.Forcing.TreePoset
