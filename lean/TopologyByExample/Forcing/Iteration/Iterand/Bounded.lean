/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.SmallNames
public import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.Definability.Tail

/-!
# Iterands with hereditarily countable conditions

Fix the countable set `(ω × ω) ∪ ω`. Suppose that bounded formulas with parameters in a model `M`
define a set of its subsets, the conditions, and an order between them for which `∅` is the largest
condition. The formulas define a poset in every larger model. So they give the iterand of a
countable support iteration over `M` (`BoundedPoset.described`, `BoundedPoset.spec`).

A subset of `(ω × ω) ∪ ω` can code a finite sequence of natural numbers together with a set of
natural numbers. Since the conditions are hereditarily countable, the poset satisfies the
isomorphism condition if it is proper. The names of the conditions are hereditarily of size at most
`ℵ₁` if the preceding forcing has this property and the `ℵ₂`-chain condition
(`BoundedPoset.spec_small`). So the iterand can be combined with others which are chosen by
bookkeeping.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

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
  have h := DefinablePred.spec_tail (D.test_def.toDefinablePred (M := V)) 2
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

/-! ### The iteration -/

/-- The poset is given by one formula in all models. The variables `9` and `10` of the formula are
not used. -/
def described : Iterand.Described M.carrier where
  form _ ρ := D.Test (ρ ∘ fun i ↦ if i < 9 then i else i + 2)
  par i := if i = 2 then base else D.env (if i < 9 then i - 3 else i - 5)
  X := base
  one := ∅
  pure := (D.test_def.reindex fun i ↦ if i < 9 then i else i + 2).toPureFormula
  par_mem i := by
    split_ifs
    exacts [base_mem, D.env_mem _, D.env_mem _]
  X_mem := base_mem
  one_mem := empty_mem _
  one_subset := ZFSet.empty_subset _
  poset _ _ hN _ _ _ _ := D.poset hN
  poset_one _ _ _ _ _ _ _ := rfl
  poset_subset _ _ hN _ _ _ _ _ hp := ((mem_poset hN).mp hp).2.1
  form_iff _ _ hN c g _ _ σ hσ τ hτ := by
    refine Iff.trans (Iff.of_eq ?_) ((poset_le hN).trans
      ((and_iff_right hσ).trans (and_iff_right hτ))).symm
    have h : (fun i ↦ (Iterand.assign (fun i ↦ if i = 2 then base else
        D.env (if i < 9 then i - 3 else i - 5)) c g σ τ ∘
          fun i ↦ if i < 9 then i else i + 2) (i + 3)) = D.env := by
      funext i
      rcases i with _ | _ | _ | _ | _ | _ | i
      iterate 6 rfl
      rw [Function.comp_apply, ite_eq_right (by omega)]
      change (if i + 11 = 2 then _ else D.env (if i + 11 < 9 then _ else i + 11 - 5)) = _
      rw [ite_eq_right (by omega), ite_eq_right (by omega)]
      rfl
    unfold Test
    rw [h]
    rfl

variable {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- **The iteration of a definable poset** with hereditarily countable conditions. -/
def spec : CSIterSpec M κ := (D.described.iterand (empty_mem _)).spec hκ ho

/-- The iterand is the poset defined by the formulas in the preceding extension. -/
theorem supplies_spec :
    Supplies (D.spec hκ ho) fun N Q ↦ ∃ h : M.carrier ⊆ N.carrier, Q = D.poset h :=
  (D.described.iterand (empty_mem _)).supplies_spec hκ ho fun _ P _ _ hG ↦
    ⟨subset_genericExtension P hG.one_mem, rfl⟩

/-- A property of the poset in all models which contain `M` is supplied by the iterand. -/
theorem supplies {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier), Φ N (D.poset hN)) :
    Supplies (D.spec hκ ho) Φ :=
  (D.supplies_spec hκ ho).mono fun N _ ⟨hN, he⟩ ↦ he ▸ h N hN

/-- The names of the conditions are small. -/
theorem spec_small {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {ho : ZFSet.IsOrdinal κ} :
    Iterand.HasSmallNames (D.spec hκ ho) := by
  intro γ P hcc hs
  have hω := omega_mem (M := M.carrier)
  refine D.described.names_small hcc hs (fun x hx ↦ ?_) (hasInjectionIn_trans base_mem hω
    aleph1In_mem (isCountableIn_union (prod_mem hω hω) hω hasInjectionIn_omega_prod_omega
      (hasInjectionIn_of_subset hω fun _ h ↦ h))
        (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
  rcases ZFSet.mem_union.mp hx with hx | hx
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
    exact PartitionForcing.small_pair (PartitionForcing.small_trans PartitionForcing.omega_small ha)
      (PartitionForcing.small_trans PartitionForcing.omega_small hb)
  · exact PartitionForcing.small_trans PartitionForcing.omega_small hx

end BoundedPoset

end TopologyByExample.Forcing.ProperIteration
