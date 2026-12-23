/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.Forcing.Miller.Uniform
public import TopologyByExample.Forcing.TreePoset.Stage
import TopologyByExample.Forcing.Miller.Stage
import all TopologyByExample.Forcing.QSetIteration.Bookkeeping
import all TopologyByExample.Forcing.Examples.LaverModel

/-!
# Iterands with hereditarily countable conditions

Fix the countable set `(ω × ω) ∪ ω`. Suppose that bounded formulas with parameters in a model `M`
define a set of its subsets, the conditions, and an order between them for which `∅` is the largest
condition. The formulas define a poset in every larger model. We show that this family of posets
can be used in a countable support iteration over `M`: there are names for the poset of `M[G]`
which are definable from the forcing which adds `G`.

A subset of `(ω × ω) ∪ ω` can code a finite sequence of natural numbers together with a set of
natural numbers. Since the conditions are hereditarily countable, the poset satisfies the
isomorphism condition if it is proper.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel TreePoset PPointLimit

/-- The set whose subsets are used as conditions. -/
def base : ZFSet.{u} := ZFSet.prod ZFSet.omega ZFSet.omega ∪ ZFSet.omega

/-- The set `base` belongs to every model. -/
theorem base_mem {V : Set ZFSet.{u}} [TransitiveModel V] : base.{u} ∈ V :=
  union_mem (prod_mem omega_mem omega_mem) omega_mem

/-- The subsets of `base` are hereditarily countable. -/
theorem mem_heredCard_of_subset_base {V : Set ZFSet.{u}} [TransitiveModel V] {x : ZFSet.{u}}
    (hx : x ∈ V) (hs : x ⊆ base) : x ∈ heredCardLtIn V (aleph1In V) := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hr : IsRegularCardinalIn V (aleph1In V) := isRegularCardinalIn_aleph1In
  have hw := omega_mem_heredCardLtIn h1 hr.1 omega_mem_aleph1In
  exact subset_mem_heredCardLtIn_of_mem h1 hr.1 hx (union_mem_heredCardLtIn h1 hr
    omega_mem_aleph1In (prod_mem_heredCardLtIn h1 hr omega_mem_aleph1In hw hw) hw) hs

/-- Bounded formulas, with parameters in `M`, for a poset of subsets of `base` with the largest
condition `∅`. -/
structure BoundedPoset (M : CTM.{u}) where
  /-- The parameters. -/
  env : ℕ → ZFSet.{u}
  env_mem : ∀ i, env i ∈ M.carrier
  /-- The formula for the conditions. The first variable is the condition. -/
  C : (ℕ → ZFSet.{u}) → Prop
  C_def : PureDelta0 C
  /-- The formula for the order. The first two variables are the conditions. -/
  L : (ℕ → ZFSet.{u}) → Prop
  L_def : PureDelta0 L
  refl : ∀ x ⊆ base, C (envCons x env) → L (envCons x (envCons x env))
  trans : ∀ x ⊆ base, ∀ y ⊆ base, ∀ z ⊆ base, C (envCons x env) → C (envCons y env) →
    C (envCons z env) → L (envCons x (envCons y env)) → L (envCons y (envCons z env)) →
      L (envCons x (envCons z env))
  empty : C (envCons ∅ env)
  le_empty : ∀ x ⊆ base, C (envCons x env) → L (envCons x (envCons ∅ env))

namespace BoundedPoset

variable {M : CTM.{u}} (D : BoundedPoset M)

/-- The set `x` is a condition. -/
def Cond (x : ZFSet.{u}) : Prop := x ⊆ base ∧ D.C (envCons x D.env)

/-- The condition `x` is stronger than `y`. -/
def Order (x y : ZFSet.{u}) : Prop := D.Cond x ∧ D.Cond y ∧ D.L (envCons x (envCons y D.env))

/-- The order as a relation between the first two variables, with the other data as parameters. -/
def Test (ρ : ℕ → ZFSet.{u}) : Prop :=
  (ρ 0 ⊆ ρ 2 ∧ D.C (envCons (ρ 0) fun i ↦ ρ (i + 3))) ∧
    (ρ 1 ⊆ ρ 2 ∧ D.C (envCons (ρ 1) fun i ↦ ρ (i + 3))) ∧
      D.L (envCons (ρ 0) (envCons (ρ 1) fun i ↦ ρ (i + 3)))

/-- The test is a bounded formula. -/
theorem test_def : PureDelta0 D.Test := by
  refine ((PureDelta0.subset 0 2).and ((D.C_def.reindex (fun | 0 => 0 | i + 1 => i + 3)).of_iff
    fun ρ ↦ ?_)).and (((PureDelta0.subset 1 2).and
      ((D.C_def.reindex (fun | 0 => 1 | i + 1 => i + 3)).of_iff fun ρ ↦ ?_)).and
        ((D.L_def.reindex (fun | 0 => 0 | 1 => 1 | i + 2 => i + 3)).of_iff fun ρ ↦ ?_)) <;>
  · apply Iff.of_eq
    apply congrArg
    funext i
    rcases i with _ | _ | i <;> rfl

/-- The order is definable in all models which contain `M`. -/
theorem definable_order {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) :
    Definable2 V D.Order := by
  have h := (D.test_def.toDefinablePred (M := V)).spec_tail 2
    (ν := fun | 0 => base | i + 1 => D.env i) fun i ↦ by
      rcases i with _ | i
      exacts [base_mem, hV (D.env_mem i)]
  exact h.of_iff fun _ _ ↦ Iff.rfl

/-- The poset defined by the formulas in a model which contains `M`. -/
def poset {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) : ForcingPoset V where
  P := ZFSet.sep (fun x ↦ D.Order x x) (powersetIn V base)
  le := ZFSet.pairSep D.Order (ZFSet.sep (fun x ↦ D.Order x x) (powersetIn V base))
    (ZFSet.sep (fun x ↦ D.Order x x) (powersetIn V base))
  one := ∅
  P_mem := sep_mem_of_definable (((D.definable_order hV).reindex (fun _ ↦ 0)).of_iff
    fun _ _ ↦ Iff.rfl) (powersetIn_mem base_mem)
  le_mem := by
    have h : ZFSet.sep (fun x ↦ D.Order x x) (powersetIn V base) ∈ V :=
      sep_mem_of_definable (((D.definable_order hV).reindex (fun _ ↦ 0)).of_iff
        fun _ _ ↦ Iff.rfl) (powersetIn_mem base_mem)
    exact pairSep_mem (D.definable_order hV) h h
  one_mem := empty_mem V
  one_mem_P := by
    have h : D.Cond ∅ := ⟨ZFSet.empty_subset _, D.empty⟩
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn base_mem).mpr ⟨empty_mem V, h.1⟩, h, h,
      D.refl _ h.1 h.2⟩
  le_subset := fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  le_refl := fun p hp ↦ ZFSet.mem_pairSep.mpr ⟨p, hp, p, hp, rfl, (ZFSet.mem_sep.mp hp).2⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨_, hp, _, -, he, h₁⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, -, _, hr, he, h₂⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_pairSep.mpr ⟨_, hp, _, hr, rfl, h₁.1, h₂.2.1, D.trans _ h₁.1.1 _ h₂.1.1 _
      h₂.2.1.1 h₁.1.2 h₂.1.2 h₂.2.1.2 h₁.2.2 h₂.2.2⟩
  le_one := fun p hp ↦ by
    have h : D.Cond ∅ := ⟨ZFSet.empty_subset _, D.empty⟩
    have hp' := (ZFSet.mem_sep.mp hp).2.1
    exact ZFSet.mem_pairSep.mpr ⟨p, hp, ∅, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn base_mem).mpr ⟨empty_mem V, h.1⟩, h, h, D.refl _ h.1 h.2⟩, rfl, hp', h,
        D.le_empty _ hp'.1 hp'.2⟩

section Poset

variable {D} {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) {x y : ZFSet.{u}}

/-- The elements of the poset are the conditions in the model. -/
theorem mem_poset : x ∈ (D.poset hV).P ↔ x ∈ V ∧ D.Cond x := by
  change x ∈ ZFSet.sep (fun x ↦ D.Order x x) (powersetIn V base) ↔ _
  rw [ZFSet.mem_sep, mem_powersetIn base_mem]
  exact ⟨fun h ↦ ⟨h.1.1, h.2.1⟩, fun h ↦ ⟨⟨h.1, h.2.1⟩, h.2, h.2, D.refl _ h.2.1 h.2.2⟩⟩

/-- The order of the poset. -/
theorem poset_le : (D.poset hV).Le x y ↔ x ∈ V ∧ y ∈ V ∧ D.Order x y := by
  constructor
  · intro h
    obtain ⟨_, hp, _, hq, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨((mem_poset hV).mp hp).1, ((mem_poset hV).mp hq).1, h⟩
  · rintro ⟨hx, hy, h⟩
    exact ZFSet.mem_pairSep.mpr ⟨x, (mem_poset hV).mpr ⟨hx, h.1⟩, y,
      (mem_poset hV).mpr ⟨hy, h.2.1⟩, rfl, h⟩

/-- If the poset is proper, then it satisfies the isomorphism condition. -/
theorem isPicIn_poset (h : IsProperIn V (D.poset hV)) : IsPicIn V (D.poset hV) :=
  isPicIn_of_countable h fun _ hp ↦
    mem_heredCard_of_subset_base ((mem_poset hV).mp hp).1 ((mem_poset hV).mp hp).2.1

end Poset

/-! ### Names -/

/-- The names occurring in the statement that `σ` is stronger than `τ`. -/
def testEnv (σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | 2 => check ∅ base
  | i + 3 => check ∅ (D.env i)

/-- The condition `p` forces that `σ` is stronger than `τ`. -/
def ForcesOrder (P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M.carrier P le D.test_def.exists_formula.choose p (D.testEnv σ τ)

private theorem definable_forcesOrder (P le p σ τ : ℕ) :
    DefinablePred M.carrier (fun ρ ↦ D.ForcesOrder (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ)) := by
  let k := P + le + p + σ + τ + 1
  have h := DefinablePred.uniformForces (M := M.carrier) D.test_def.exists_formula.choose
    P le p (fun | 0 => σ | 1 => τ | i + 2 => k + i)
  have h0 := empty_mem M.carrier
  refine (h.spec_tail k (ν := fun i ↦ D.testEnv ∅ ∅ (i + 2)) fun i ↦ ?_).of_iff fun ρ _ ↦ ?_
  · rcases i with _ | i
    exacts [check_mem h0 base_mem, check_mem h0 (D.env_mem i)]
  · unfold ForcesOrder
    have hP : P < k := by omega
    have hl : le < k := by omega
    have hp : p < k := by omega
    have hs : σ < k := by omega
    have ht : τ < k := by omega
    simp only [hP, hl, hp, ite_true]
    apply Iff.of_eq
    apply congrArg
    funext i
    rcases i with _ | _ | i
    · simp [hs, testEnv]
    · simp [ht, testEnv]
    · have : ¬ k + i < k := by omega
      simp only [Function.comp_apply, this, ite_false, Nat.add_sub_cancel_left]
      rcases i with _ | i <;> rfl

/-- The names for the subsets of `base`. -/
def names (M : Set ZFSet.{u}) [TransitiveModel M] (P : ZFSet.{u}) : ZFSet.{u} :=
  powN M P (checkN base)

/-- A name for the set of conditions. -/
def stageQP (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ D.ForcesOrder P le p τ τ) (names M.carrier P) P

/-- A name for the order. -/
def stageQle (P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ names M.carrier P, ∃ τ ∈ names M.carrier P,
    z = opairName ∅ σ τ ∧ D.ForcesOrder P le p σ τ)
      (pairN (names M.carrier P) (names M.carrier P)) P

section Names

variable {P le : ZFSet.{u}}

/-- The set of names belongs to the model. -/
theorem names_mem {V : Set ZFSet.{u}} [TransitiveModel V] (hP : P ∈ V) : names V P ∈ V :=
  powN_mem hP (checkN_mem base_mem)

/-- The set of names is definable from the forcing. -/
theorem definable_names : Definable2 M.carrier (fun P y ↦ y = names M.carrier P) := by
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ ρ 1, ∃ c ∈ ρ 0, ∃ p ∈ ρ 2,
      z = ZFSet.pair c p) := .ball 1 (.bex 1 (.bex 4 (PureDelta0.isPair 1 0 2)))
  have hm : DefinablePred M.carrier (fun ρ ↦ ρ 0 ∈ names M.carrier (ρ 1)) := by
    refine ((hR.toDefinablePred (M := M.carrier)).spec (checkN_mem base_mem)).of_iff
      fun ρ hρ ↦ ?_
    rw [names, mem_powN (hρ 1) (checkN_mem base_mem)]
    exact ⟨fun h ↦ ⟨hρ 0, fun z hz ↦ ZFSet.mem_prod.mpr (h z hz)⟩,
      fun h z hz ↦ ZFSet.mem_prod.mp (h.2 hz)⟩
  have h := DefinablePred.eq_value_of_mem (F := fun a _ ↦ names M.carrier a)
    (fun ha _ ↦ names_mem ha) (hm.reindex (fun | 0 => 0 | _ => 1))
  exact (h.reindex (fun | 0 => 0 | 1 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl

/-- The name of the set of conditions belongs to `M`. -/
theorem stageQP_mem (hP : P ∈ M.carrier) (hl : le ∈ M.carrier) : D.stageQP P le ∈ M.carrier := by
  refine pairSep_mem ?_ (names_mem hP) hP
  exact (((D.definable_forcesOrder 0 1 3 2 2).spec hP).spec hl).of_iff fun _ _ ↦ Iff.rfl

/-- The name of the order belongs to `M`. -/
theorem stageQle_mem (hP : P ∈ M.carrier) (hl : le ∈ M.carrier) :
    D.stageQle P le ∈ M.carrier := by
  have hb := names_mem (V := M.carrier) hP
  refine pairSep_mem ?_ (pairN_mem hb hb) hP
  exact (DefinablePred.bex_const TransitiveModel.trans hb (DefinablePred.bex_const
    TransitiveModel.trans hb (((definable3_opairName (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | 1 => 0 | _ => 2)).and
        (((D.definable_forcesOrder 0 1 5 3 2).spec hP).spec hl)))).of_iff fun _ _ ↦ Iff.rfl

/-- The elements of the name of the order. -/
theorem mem_stageQle {z : ZFSet.{u}} :
    z ∈ D.stageQle P le ↔ ∃ σ ∈ names M.carrier P, ∃ τ ∈ names M.carrier P,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ D.ForcesOrder P le p σ τ := by
  rw [stageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, mem_pairN.mpr ⟨σ, hσ, τ, hτ, rfl⟩, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩

/-- The name of the set of conditions is definable from the forcing. -/
theorem definable_stageQP :
    DefinablePred M.carrier (fun ρ ↦ ρ 2 = D.stageQP (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem D.stageQP_mem
  have hb := (definable_names (M := M)).reindex (fun | 0 => 2 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex TransitiveModel.trans 0
    (DefinablePred.bex TransitiveModel.trans 3 ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (D.definable_forcesOrder 4 5 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, stageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, names_mem (hρ 1), rfl, h⟩⟩

/-- The name of the order is definable from the forcing. -/
theorem definable_stageQle :
    DefinablePred M.carrier (fun ρ ↦ ρ 2 = D.stageQle (ρ 0) (ρ 1)) := by
  apply DefinablePred.eq_value_of_mem D.stageQle_mem
  have hb := (definable_names (M := M)).reindex (fun | 0 => 2 | _ => 0)
  refine (DefinablePred.ex (hb.and (DefinablePred.bex TransitiveModel.trans 0
    (DefinablePred.bex TransitiveModel.trans 1 (DefinablePred.bex TransitiveModel.trans 4
      ((DefinablePred.pairOpairName 4 2 1 0).and
        (D.definable_forcesOrder 5 6 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [mem_stageQle]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, names_mem (hρ 1), rfl, h⟩⟩

end Names

/-! ### Evaluation -/

section Eval

variable (P : ForcingPoset M.carrier) (ho : P.one = ∅)

include ho

/-- The elements of `names` are names. -/
theorem isName_names {τ : ZFSet.{u}} (hτ : τ ∈ names M.carrier P.P) : IsName P.P τ :=
  isName_powN P.P_mem (checkN_mem base_mem) (fun _ ↦ isName_checkN (ho ▸ P.one_mem_P)) hτ

/-- The set `stageQP` is a name. -/
theorem isName_stageQP : IsName P.P (D.stageQP P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_names P ho hτ⟩

/-- The set `stageQle` is a name. -/
theorem isName_stageQle : IsName P.P (D.stageQle P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := D.mem_stageQle.mp hz
  exact ⟨_, p, rfl, hp, isName_opairName (ho ▸ P.one_mem_P) (isName_names P ho hs)
    (isName_names P ho ht)⟩

/-- A name for a subset of `base` is equivalent to one in `names`. -/
theorem exists_names {σ : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) :
    ∃ τ ∈ names M.carrier P.P, ∀ G, IsGeneric P G → val G σ ⊆ base → val G τ = val G σ := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  obtain ⟨τ, hτ, hv⟩ := exists_powN M P (PureDelta0.mem 0 1) (checkN_mem base_mem)
    (fun _ ↦ isName_checkN h0P) hσ hσn
  refine ⟨τ, hτ, fun G hG hs ↦ ZFSet.ext fun x ↦ (hv G hG x).trans
    ⟨fun ⟨_, _, _, h⟩ ↦ h, fun hx ↦ ?_⟩⟩
  obtain ⟨ρ, hρ, he⟩ := covers_checkN M ho hG base x (hs hx)
  exact ⟨ρ, hρ, he, hx⟩

variable {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include hG

private theorem forcesOrder_iff {σ τ : ZFSet.{u}} (hσ : σ ∈ names M.carrier P.P)
    (hτ : τ ∈ names M.carrier P.P) :
    (∃ p ∈ G, D.ForcesOrder P.P P.le p σ τ) ↔ D.Order (val G σ) (val G τ) := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hB := names_mem (V := M.carrier) P.P_mem
  have hρ (i) : D.testEnv σ τ i ∈ M.carrier := by
    rcases i with _ | _ | _ | i
    exacts [TransitiveModel.trans hB hσ, TransitiveModel.trans hB hτ,
      check_mem (empty_mem _) base_mem, check_mem (empty_mem _) (D.env_mem i)]
  have hn (i) : IsName P.P (D.testEnv σ τ i) := by
    rcases i with _ | _ | _ | i
    exacts [isName_names P ho hσ, isName_names P ho hτ, isName_check h0P _, isName_check h0P _]
  have ht := truth_lemma hG D.test_def.exists_formula.choose hρ hn
  have hr := D.test_def.exists_formula.choose_spec.2 (M.extend P hG).carrier
    TransitiveModel.trans (val G ∘ D.testEnv σ τ) fun i ↦ ⟨_, hρ i, hn i, rfl⟩
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (TransitiveModel.trans P.P_mem (hG.subset hp)) hρ)
      (ht.symm.trans (hr.trans ?_))
  have he : (fun i ↦ (val G ∘ D.testEnv σ τ) (i + 3)) = D.env := by
    funext i
    exact val_check (ho ▸ hG.one_mem) _
  have hb : (val G ∘ D.testEnv σ τ) 2 = base := val_check (ho ▸ hG.one_mem) _
  rw [Test, he, hb]
  exact Iff.rfl

private theorem exists_name {hV : M.carrier ⊆ (M.extend P hG).carrier} {x : ZFSet.{u}}
    (hx : x ∈ (D.poset hV).P) : ∃ τ ∈ names M.carrier P.P, val G τ = x := by
  obtain ⟨⟨σ, hσ, hσn, rfl⟩, hc⟩ := (mem_poset hV).mp hx
  obtain ⟨τ, hτ, h⟩ := exists_names P ho hσ hσn
  exact ⟨τ, hτ, h G hG hc.1⟩

private theorem val_names_mem {τ : ZFSet.{u}} (hτ : τ ∈ names M.carrier P.P) :
    val G τ ∈ (M.extend P hG).carrier :=
  ⟨τ, TransitiveModel.trans (names_mem P.P_mem) hτ, isName_names P ho hτ, rfl⟩

/-- The value of the name of the set of conditions. -/
theorem val_stageQP (hV : M.carrier ⊆ (M.extend P hG).carrier) :
    val G (D.stageQP P.P P.le) = (D.poset hV).P := by
  ext x
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨hτ, -, hf⟩ := pair_mem_sep.mp hp
    exact (mem_poset hV).mpr ⟨val_names_mem P ho hG hτ,
      ((D.forcesOrder_iff P ho hG hτ hτ).mp ⟨p, hg, hf⟩).1⟩
  · intro h
    obtain ⟨τ, hτ, rfl⟩ := D.exists_name P ho hG h
    have hc := ((mem_poset hV).mp h).2
    obtain ⟨p, hg, hf⟩ := (D.forcesOrder_iff P ho hG hτ hτ).mpr ⟨hc, hc, D.refl _ hc.1 hc.2⟩
    exact ⟨τ, p, pair_mem_sep.mpr ⟨hτ, hG.subset hg, hf⟩, hg, rfl⟩

/-- The value of the name of the order. -/
theorem val_stageQle (hV : M.carrier ⊆ (M.extend P hG).carrier) :
    val G (D.stageQle P.P P.le) = (D.poset hV).le := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := D.mem_stageQle.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (poset_le hV).mpr ⟨val_names_mem P ho hG hs, val_names_mem P ho hG ht,
      (D.forcesOrder_iff P ho hG hs ht).mp ⟨p, hg, hf⟩⟩
  · intro hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((D.poset hV).le_subset hz)
    obtain ⟨σ, hs, rfl⟩ := D.exists_name P ho hG hx
    obtain ⟨τ, ht, rfl⟩ := D.exists_name P ho hG hy
    obtain ⟨p, hg, hf⟩ := (D.forcesOrder_iff P ho hG hs ht).mpr ((poset_le hV).mp hz).2.2
    exact ⟨_, p, D.mem_stageQle.mpr ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg,
      val_opairName he⟩

end Eval

private theorem val_empty (G : Set ZFSet.{u}) : val G (∅ : ZFSet.{u}) = ∅ :=
  (ZFSet.eq_empty _).mpr fun x hx ↦ by
    obtain ⟨_, _, h, -⟩ := mem_val.mp hx
    exact ZFSet.notMem_empty _ h

/-- The empty set is a name for itself. -/
theorem empty_mem_names {P : ZFSet.{u}} (hP : P ∈ M.carrier) :
    ∅ ∈ names M.carrier P :=
  (mem_powN hP (checkN_mem base_mem)).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩

/-- The poset of the extension by `P`, in the form needed in a countable support iteration. -/
def forced (P : ForcingPoset M.carrier) (ho : P.one = ∅) : ForcedPosetData M P where
  B := names M.carrier P.P
  qP := D.stageQP P.P P.le
  qLe := D.stageQle P.P P.le
  qOne := ∅
  B_mem := names_mem P.P_mem
  Q_P_mem := D.stageQP_mem P.P_mem P.le_mem
  Q_le_mem := D.stageQle_mem P.P_mem P.le_mem
  Q_one_mem := empty_mem _
  B_names := fun _ ↦ isName_names P ho
  Q_P_name := D.isName_stageQP P ho
  Q_le_name := D.isName_stageQle P ho
  Q_one_name := isName_names P ho (empty_mem_names P.P_mem)
  Q_one_mem_B := empty_mem_names P.P_mem
  evalPoset := fun {_} hG ↦ ⟨D.poset (subset_genericExtension P hG.one_mem),
    (D.val_stageQP P ho hG _).symm, (D.val_stageQle P ho hG _).symm, (val_empty _).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_names P ho hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr (TransitiveModel.trans
      (names_mem P.P_mem) ht) hs (isName_names P ho ht) hsn).mpr fun G hG hg ↦ hval G hG ?_⟩
    have hm := (truth_mem hG hs (D.stageQP_mem P.P_mem P.le_mem) hsn
      (D.isName_stageQP P ho)).mpr ⟨r, hg, hf⟩
    rw [D.val_stageQP P ho hG (subset_genericExtension P hG.one_mem)] at hm
    exact ((mem_poset _).mp hm).2.1

/-- **The iteration of a definable poset** with hereditarily countable conditions. -/
def spec {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) : CSIterSpec M κ where
  κ_mem := hκ
  κ_ord := ho
  stageB := fun _ P _ ↦ names M.carrier P
  stageQP := fun _ ↦ D.stageQP
  stageQle := fun _ ↦ D.stageQle
  stageQone := fun _ _ _ ↦ ∅
  stageB_mem := fun _ _ _ _ hP _ ↦ names_mem hP
  stageQP_mem := fun _ _ _ _ ↦ D.stageQP_mem
  stageQle_mem := fun _ _ _ _ ↦ D.stageQle_mem
  stageQone_mem := fun _ _ _ _ _ _ ↦ empty_mem _
  stageB_def := (definable_names (M := M)).reindex (fun | 0 => 1 | _ => 3)
  stageQP_def := D.definable_stageQP.reindex (· + 1)
  stageQle_def := D.definable_stageQle.reindex (· + 1)
  stage_forced := fun _ _ P ho ↦ ⟨D.forced P ho, rfl, rfl, rfl, rfl⟩

private theorem poset_ext {V : Set ZFSet.{u}} [TransitiveModel V] {Q Q' : ForcingPoset V}
    (h₁ : Q.P = Q'.P) (h₂ : Q.le = Q'.le) (h₃ : Q.one = Q'.one) : Q = Q' := by
  cases Q; cases Q'
  simp only at h₁ h₂ h₃
  subst h₁ h₂ h₃
  rfl

/-- The iterand is the poset defined by the formulas in the preceding extension. -/
theorem supplies_spec {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (D.spec hκ ho) fun N Q ↦ ∃ h : M.carrier ⊆ N.carrier, Q = D.poset h := by
  intro β _ P ho Q h₁ h₂ h₃ K hK
  refine ⟨subset_genericExtension P hK.one_mem, poset_ext ?_ ?_ ?_⟩
  · exact (Q.eval_P hK).trans (h₁ ▸ D.val_stageQP P ho hK _)
  · exact (Q.eval_le hK).trans (h₂ ▸ D.val_stageQle P ho hK _)
  · exact (Q.eval_one hK).trans (h₃ ▸ val_empty K)

/-- A property of the poset in all models which contain `M` is supplied by the iterand. -/
theorem supplies {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier), Φ N (D.poset hN)) :
    Supplies (D.spec hκ ho) Φ :=
  (D.supplies_spec hκ ho).mono fun N _ ⟨hN, he⟩ ↦ he ▸ h N hN

end BoundedPoset

end TopologyByExample.Forcing.ProperIteration
